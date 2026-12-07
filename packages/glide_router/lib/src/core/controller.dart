part of '../core.dart';

/// The app's navigation: its modules' routes and its stacks.
///
/// ```dart
/// final NavController nav = NavController(
///   modules: [HomeModule(), ProfileModule()],
///   initial: const HomeRoute(),
/// );
///
/// MaterialApp.router(routerConfig: nav.routerConfig);
/// ```
///
/// It is also a [Nav] for code without a BuildContext: it pushes onto the
/// stack the user is looking at (the open tab, the running flow).
class NavController implements Nav {
  /// Registers every module's routes and opens [initial].
  ///
  /// With [releaseCovered], pages deep in a stack let go of their widgets
  /// (see [NavController.releaseCovered]).
  NavController({
    required List<NavModule> modules,
    required NavRoute<Object?> initial,
    List<NavGuard> guards = const [],
    Listenable? refreshGuards,
    NavRoute<Object?>? Function(Uri link)? onUnknownLink,
    this.releaseCovered = false,
  }) : _guards = guards,
       _refresh = refreshGuards,
       _onUnknownLink = onUnknownLink {
    for (final NavModule module in modules) {
      _registry._addModule(module);
    }
    root = NavStack._(this, label: 'root').._add(initial);
    _refresh?.addListener(_recheckGuards);
  }

  /// Whether pages more than one below the top of their stack let go of
  /// their widgets until they are about to show again, as Android does
  /// with fragments' views. It saves the memory and the frame work of
  /// keeping every page of a deep stack built.
  ///
  /// The top page and the one below it always stay built, so a back
  /// gesture can show the page underneath at once. So do pages that host
  /// tabs or flows, and routes registered with `keepBuilt: true`.
  ///
  /// A released page's scroll positions are kept (in its route's page
  /// storage); the rest of its widgets' state is not, so keep what matters
  /// in your models. It is built again once the pages above it have
  /// settled, or when it becomes visible.
  final bool releaseCovered;

  final List<NavGuard> _guards;
  final Listenable? _refresh;
  final NavRoute<Object?>? Function(Uri link)? _onUnknownLink;
  int _linkRun = 0;

  /// Opens a deep link: the routes it names, with their parents beneath
  /// (see [RouteLink.parent]), replacing what is open, like go_router's
  /// `go`. Each route passes the guards. A link no route takes (or one
  /// whose decode throws) opens `onUnknownLink`'s route, if any.
  ///
  /// Links from the platform (Android intents, iOS URL opens) arrive here
  /// through [routerConfig].
  @override
  Future<void> openLink(Uri link) => _openLink(link);

  @override
  List<NavRoute<Object?>>? resolveLink(Uri link) => _visible.resolveLink(link);

  @override
  Future<void> resetTo(NavRoute<Object?> route, {RouteTransition? transition}) {
    _cancelPrefetches();
    return _open<Object?>(
      root,
      route,
      _PushOptions(transition: transition),
      reset: true,
    ).then((_) {});
  }

  @override
  Future<Object?>? pushLink(
    Uri link, {
    bool replace = false,
    Rect? origin,
    RouteTransition? transition,
  }) => _visible.pushLink(
    link,
    replace: replace,
    origin: origin,
    transition: transition,
  );

  /// A link to [route] (for sharing), from its [RouteLink].
  String linkTo(NavRoute<Object?> route) => _linkTo(route);

  /// Pending admissions (waiting on setup or guards), by stack and route.
  final Map<Object, Future<Object?>> _admitting = {};

  final Set<NavModule> _entered = {};
  final Map<NavModule, Future<void>> _entering = {};
  final Map<NavModule, int> _shown = {};

  void _screenShown(_Entry<Object?> entry) {
    final NavModule? module = entry.registration.owner;
    if (module == null) return;
    _shown[module] = (_shown[module] ?? 0) + 1;
  }

  void _screenGone(_Entry<Object?> entry) {
    final NavModule? module = entry.registration.owner;
    if (module == null) return;
    final int count = (_shown[module] ?? 1) - 1;
    if (count > 0) {
      _shown[module] = count;
      return;
    }
    _shown.remove(module);
    if (_entered.remove(module)) {
      module.onExit();
      _reportModule(module, entered: false);
    }
  }

  /// Runs the guards again for every route open, bottom of each stack
  /// excepted. A route that is no longer allowed closes, with everything
  /// above it on its stack (their pushes complete with null), and a
  /// redirect opens on that stack.
  void _recheckGuards() {
    _cancelPrefetches();
    void recheck(NavStack stack) {
      for (int i = 1; i < stack._entries.length; i++) {
        final _Entry<Object?> entry = stack._entries[i];
        final FutureOr<GuardResult> decision = _check(
          entry.registration,
          GuardRequest._(entry.route, _StackNav(stack, entry), false, true),
        );
        void apply(GuardResult result) {
          if (result.allowed || stack._disposed) return;
          final int index = stack._entries.indexOf(entry);
          if (index < 1) return;
          _reportGuard(
            entry.route,
            entry.registration,
            stack,
            result,
            false,
            true,
          );
          final List<_Entry<Object?>> removed = stack._entries.sublist(index);
          stack._entries.removeRange(index, stack._entries.length);
          for (final _Entry<Object?> e in removed) {
            e.dispose();
          }
          stack._changed();
          final NavRoute<Object?>? target = result.redirectTo;
          if (target != null) {
            unawaited(_open<Object?>(stack, target, const _PushOptions()));
          }
        }

        if (decision is GuardResult) {
          apply(decision);
          if (!decision.allowed) break;
        } else {
          decision.then(apply).ignore();
        }
      }
      for (final _Entry<Object?> entry in [...stack._entries]) {
        for (final NavStack child in [...entry.children.values]) {
          if (!child._disposed) recheck(child);
        }
      }
    }

    if (!_disposed) recheck(root);
  }

  final NavRegistry _registry = NavRegistry._();

  /// Every registered route, for checks such as "is every contract route
  /// registered".
  NavRegistry get registry => _registry;

  /// The app's bottom stack.
  late final NavStack root;

  late final _NavRouterDelegate _delegate = _NavRouterDelegate(this);

  /// Pass to `MaterialApp.router` (or any `WidgetsApp.router`).
  late final RouterConfig<Object> routerConfig = RouterConfig<Object>(
    routeInformationProvider: PlatformRouteInformationProvider(
      initialRouteInformation: RouteInformation(
        uri: Uri.parse(
          WidgetsBinding.instance.platformDispatcher.defaultRouteName,
        ),
      ),
    ),
    routeInformationParser: const _LinkParser(),
    routerDelegate: _delegate,
    backButtonDispatcher: RootBackButtonDispatcher(),
  );

  /// The stack the user is looking at: the root, or the stack nested in
  /// its top route (an open tab, a running flow), and so on inwards.
  NavStack get visibleStack {
    NavStack stack = root;
    while (true) {
      final _Entry<Object?>? top = stack._top;
      final NavStack? child = top?.activeChild;
      // Something pushed straight onto the Navigator (showDialog) covers
      // the nested stacks.
      final bool covered =
          top?.flutterRoute != null && !top!.flutterRoute!.isCurrent;
      if (child == null || child._entries.isEmpty || covered) return stack;
      stack = child;
    }
  }

  Nav get _visible => _StackNav(visibleStack, null);

  @override
  Future<R?> push<R>(
    NavRoute<R> route, {
    Rect? origin,
    RouteTransition? transition,
    NavLevel? level,
  }) => _visible.push(
    route,
    origin: origin,
    transition: transition,
    level: level,
  );

  @override
  void pop([Object? result]) => _visible.pop(result);

  @override
  NavPrefetch<R> prefetch<R>(
    NavRoute<R> route, {
    Rect? origin,
    RouteTransition? transition,
    NavLevel? level,
  }) => _visible.prefetch(
    route,
    origin: origin,
    transition: transition,
    level: level,
  );

  @override
  Future<bool> maybePop([Object? result]) => _handleBack(result);

  @override
  Future<R?> replace<R>(
    NavRoute<R> route, {
    Rect? origin,
    RouteTransition? transition,
  }) => _visible.replace(route, origin: origin, transition: transition);

  @override
  void popUntil(bool Function(NavRoute<Object?> route) keep) =>
      _visible.popUntil(keep);

  @override
  bool get canPop {
    for (NavStack? s = visibleStack; s != null; s = s.parent) {
      if (s.canPop) return true;
    }
    return false;
  }

  @override
  List<NavRoute<Object?>> get routes => visibleStack.routes;

  /// A back press: offered to the visible stack first, then outwards. Each
  /// Navigator's `maybePop` respects `PopScope`.
  Future<bool> _handleBack([Object? result]) async {
    // A page being built ahead isn't what back is for: drop it, and let the
    // navigator catch up before going back as usual.
    if (_cancelPrefetches()) await SchedulerBinding.instance.endOfFrame;
    for (NavStack? stack = visibleStack; stack != null; stack = stack.parent) {
      final NavigatorState? navigator = stack.navigatorKey.currentState;
      if (navigator != null && await navigator.maybePop(result)) return true;
    }
    return false;
  }

  /// Tells the Router the navigation changed, so it saves the new state
  /// for restoration (and reports the location). After the frame if a
  /// Navigator reported the change while building.
  void _stacksChanged() {
    if (_disposed || _reportScheduled) return;
    _reportScheduled = true;
    void report() {
      _reportScheduled = false;
      if (!_disposed) _delegate.changed();
    }

    if (SchedulerBinding.instance.schedulerPhase ==
        SchedulerPhase.persistentCallbacks) {
      SchedulerBinding.instance.addPostFrameCallback((_) => report());
    } else {
      scheduleMicrotask(report);
    }
  }

  bool _reportScheduled = false;

  /// Drops every waiting prefetch (before back, a link, a guard re-check).
  /// Whether there was one.
  bool _cancelPrefetches() {
    bool any = false;
    void cancel(NavStack stack) {
      if (stack._prefetch != null) any = true;
      stack._cancelPrefetch();
      for (final _Entry<Object?> entry in [...stack._entries]) {
        for (final NavStack child in [...entry.children.values]) {
          cancel(child);
        }
      }
    }

    cancel(root);
    return any;
  }

  bool _disposed = false;

  /// Closes every stack; pending pushes complete with null.
  void dispose() {
    if (_disposed) return;
    _disposed = true;
    _refresh?.removeListener(_recheckGuards);
    root.dispose();
    _delegate.dispose();
  }
}

class _NavRouterDelegate extends RouterDelegate<Object> with ChangeNotifier {
  _NavRouterDelegate(this.controller);

  final NavController controller;

  @override
  Widget build(BuildContext context) => NavStackView(stack: controller.root);

  void changed() => notifyListeners();

  /// The navigation state, for restoration and the platform's location.
  @override
  Object? get currentConfiguration => controller._snapshot();

  /// Restoring after the app was killed in the background.
  @override
  Future<void> setRestoredRoutePath(Object configuration) {
    if (configuration is _Snapshot) {
      controller._restore(configuration.state).ignore();
      return SynchronousFuture<void>(null);
    }
    return setNewRoutePath(configuration);
  }

  @override
  Future<bool> popRoute() => controller._handleBack();

  /// The link the app was launched with. Plain `/` (no link) leaves the
  /// initial route alone.
  @override
  Future<void> setInitialRoutePath(Object configuration) {
    final Uri uri = configuration as Uri;
    if (uri.pathSegments.every((s) => s.isEmpty) && !uri.hasQuery) {
      return SynchronousFuture<void>(null);
    }
    return setNewRoutePath(configuration);
  }

  /// A link while running.
  @override
  Future<void> setNewRoutePath(Object configuration) {
    controller.openLink(configuration as Uri).ignore();
    return SynchronousFuture<void>(null);
  }
}

/// Route information to a link. Platforms differ in what they send (a
/// path, or the whole custom-scheme URI); only the path and query matter.
class _LinkParser extends RouteInformationParser<Object> {
  const _LinkParser();

  @override
  Future<Object> parseRouteInformation(RouteInformation routeInformation) {
    final Object? state = routeInformation.state;
    if (state is Map && state[_snapshotKey] == 1) {
      return SynchronousFuture<Object>(
        _Snapshot(Map<String, Object?>.from(state), routeInformation.uri.path),
      );
    }
    final Uri uri = routeInformation.uri;
    return SynchronousFuture<Object>(
      Uri(
        path: uri.path.isEmpty ? '/' : uri.path,
        query: uri.hasQuery ? uri.query : null,
      ),
    );
  }

  @override
  RouteInformation? restoreRouteInformation(Object configuration) =>
      configuration is _Snapshot
      ? RouteInformation(
          uri: Uri.parse(configuration.location),
          state: configuration.state,
        )
      : null;
}
