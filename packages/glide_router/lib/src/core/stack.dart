part of '../core.dart';

/// An ordered stack of routes shown by one Navigator: the app's root
/// stack, a tab's, or a flow's.
///
/// Every way a route can leave completes its push's Future exactly once:
/// popped with a value (by code, back button, swipe, predictive back or a
/// barrier tap), replaced, removed, or torn down with its stack.
class NavStack extends ChangeNotifier {
  NavStack._(
    this.controller, {
    required this.label,
    _Entry<Object?>? host,
    this.bubblesPop = false,
  }) : _host = host,
       navigatorKey = GlobalKey<NavigatorState>(debugLabel: label);

  /// The controller this stack belongs to.
  final NavController controller;

  /// Its name in logs and navigation events.
  final String label;

  /// The entry whose screen hosts this stack (a tab shell, a flow), or null
  /// for the root stack.
  final _Entry<Object?>? _host;

  /// Whether popping its only route pops the [host] instead (flows: back
  /// on the first step leaves the flow).
  final bool bubblesPop;

  /// The key of the Navigator showing this stack.
  final GlobalKey<NavigatorState> navigatorKey;

  final List<_Entry<Object?>> _entries = [];
  bool _disposed = false;

  /// Whether the stack is gone (its tab or flow closed).
  bool get isDisposed => _disposed;

  /// The stack this one is nested in.
  NavStack? get parent => _host?.stack;

  /// The routes, bottom first (a prefetch not opened yet isn't one).
  List<NavRoute<Object?>> get routes => [
    for (final _Entry<Object?> e in _entries)
      if (!e.isHeld) e.route,
  ];

  _Entry<Object?>? get _top => _entries.isEmpty ? null : _entries.last;

  /// Whether a pop would close a route of this stack.
  bool get canPop => _entries.where((e) => !e.isHeld).length > 1;

  // ------------------------------------------------------------ prefetch

  /// The prefetch waiting on this stack, if any: at most one, on top.
  _NavPrefetch<Object?>? _prefetch;

  /// Adds [route] built but held hidden, for [prefetch] to open or drop.
  _Entry<R> _addHeld<R>(
    NavRoute<R> route,
    _Registration registration,
    _PushOptions options,
  ) {
    final _Entry<R> entry = route._createEntry(this, registration, options)
      ..hold = ValueNotifier<bool>(true);
    _entries.add(entry);
    _changed();
    return entry;
  }

  /// Drops the waiting prefetch, unseen. Anything else that changes the
  /// stack does this first.
  void _cancelPrefetch() => _prefetch?.cancel();

  Future<R?> _push<R>(
    NavRoute<R> route,
    _Registration registration,
    _PushOptions options,
  ) {
    _cancelPrefetch();
    final _Entry<R> entry = route._createEntry(this, registration, options);
    _entries.add(entry);
    _changed();
    return entry.result;
  }

  /// Adds a route that is shown from the start (the initial route, a tab's
  /// root). Its module's setup starts but can't be waited for, and guards
  /// don't apply: there is nothing to show instead.
  void _add<R>(NavRoute<R> route) {
    final _Registration registration = controller._registry._lookup(route);
    controller._enter(registration.owner);
    _entries.add(route._createEntry(this, registration, const _PushOptions()));
  }

  /// Pops the top route with [result], animated like a back press. With
  /// one route left, pops the host instead if [bubblesPop], and otherwise
  /// does nothing.
  void _pop(Object? result) {
    _cancelPrefetch();
    if (_entries.length <= 1) {
      final _Entry<Object?>? host = _host;
      if (bubblesPop && host != null) host.stack._popEntry(host, result);
      return;
    }
    _popEntry(_top!, result);
  }

  void _popEntry(_Entry<Object?> entry, Object? result) {
    if (!_entries.contains(entry)) return;
    entry.checkResult(result);
    final NavigatorState? navigator = navigatorKey.currentState;
    final ModalRoute<Object?>? flutterRoute = entry.flutterRoute;
    if (identical(entry, _top) &&
        navigator != null &&
        navigator.mounted &&
        flutterRoute != null &&
        flutterRoute.isCurrent) {
      // The Navigator's own pop: the same path as a back press, so the
      // result arrives through the page's onPopInvoked, and the page then
      // leaves through onDidRemovePage.
      navigator.pop(result);
      return;
    }
    // Not on top, or not on screen: drop it without an animation.
    entry.complete(result);
    _remove(entry);
  }

  Future<R?> _replace<R>(
    NavRoute<R> route,
    _Registration registration,
    _PushOptions options,
  ) {
    _cancelPrefetch();
    final _Entry<Object?>? old = _top;
    final _Entry<R> entry = route._createEntry(this, registration, options);
    if (old != null) {
      _entries.removeLast();
      old.dispose();
    }
    _entries.add(entry);
    _changed();
    return entry.result;
  }

  /// Makes [route] this stack's only route: everything else closes (its
  /// pushes complete with null, its tabs and flows go with it), without
  /// consulting PopScope, like a link.
  void _resetTo<R>(
    NavRoute<R> route,
    _Registration registration,
    _PushOptions options,
  ) {
    _cancelPrefetch();
    final List<_Entry<Object?>> old = [..._entries];
    _entries
      ..clear()
      ..add(route._createEntry(this, registration, options));
    for (final _Entry<Object?> entry in old) {
      entry.dispose();
    }
    _changed();
  }

  void _popUntil(bool Function(NavRoute<Object?> route) keep) {
    _cancelPrefetch();
    int index = _entries.length - 1;
    while (index > 0 && !keep(_entries[index].route)) {
      index--;
    }
    if (index == _entries.length - 1) return;
    final List<_Entry<Object?>> removed = _entries.sublist(index + 1);
    _entries.removeRange(index + 1, _entries.length);
    for (final _Entry<Object?> entry in removed) {
      entry.dispose();
    }
    _changed();
  }

  void _remove(_Entry<Object?> entry) {
    if (!_entries.remove(entry)) return;
    entry.dispose();
    _changed();
  }

  /// The Navigator removed a page: popped by anyone, or dropped after we
  /// took it out of the list (then there is nothing left to do).
  void _didRemovePage(Page<Object?> page) {
    final Object? key = page.key;
    for (final _Entry<Object?> entry in _entries) {
      if (key == ValueKey<int>(entry.id)) {
        _remove(entry);
        return;
      }
    }
  }

  void _changed() {
    if (_disposed) return;
    _scheduleRelease();
    // A Navigator can report a removal while it builds; rebuild after.
    if (SchedulerBinding.instance.schedulerPhase ==
        SchedulerPhase.persistentCallbacks) {
      SchedulerBinding.instance.addPostFrameCallback((_) {
        if (!_disposed) notifyListeners();
      });
    } else {
      notifyListeners();
    }
    controller._stacksChanged();
  }

  // ------------------------------------------------------- releasing pages

  Timer? _releaseTimer;

  /// Releases (or brings back) pages deep in the stack once its routes have
  /// settled: changing it mid-transition would build a page in the middle
  /// of an animation. Waits on the routes, not on idle scheduling, which a
  /// spinner on screen would hold off forever.
  void _scheduleRelease() {
    if (!controller.releaseCovered || _releaseTimer != null) return;
    _releaseTimer = Timer(const Duration(milliseconds: 100), _applyRelease);
  }

  void _applyRelease() {
    _releaseTimer = null;
    if (_disposed) return;
    final bool settled =
        !(navigatorKey.currentState?.userGestureInProgress ?? false) &&
        _entries.every(
          (e) => !(e.flutterRoute?.animation?.isAnimating ?? false),
        );
    if (!settled) {
      _scheduleRelease();
      return;
    }
    final List<_Entry<Object?>> shown = [
      for (final _Entry<Object?> e in _entries)
        if (!e.isHeld) e,
    ];
    for (int i = 0; i < shown.length; i++) {
      final _Entry<Object?> entry = shown[i];
      final ModalRoute<Object?>? route = entry.flutterRoute;
      if (route is! RouteTransitionMixin<Object?>) continue;
      final bool keep =
          i >= shown.length - 2 ||
          entry.registration.keepBuilt ||
          entry.children.isNotEmpty;
      route.keepBuilt = keep ? null : false;
    }
  }

  /// How many of its pages are built right now (released ones aren't).
  @visibleForTesting
  int get debugBuiltPages => _entries.where((e) => e._mounted).length;

  @override
  void dispose() {
    if (_disposed) return;
    _disposed = true;
    _releaseTimer?.cancel();
    _prefetch?._drop();
    for (final _Entry<Object?> entry in _entries) {
      entry.dispose();
    }
    // The entries stay: the stack's screen may rebuild once more while it
    // leaves, and an empty Navigator would pop its last route.
    super.dispose();
  }

  @override
  String toString() => 'NavStack($label: ${_entries.join(', ')})';
}

/// Shows a [NavStack] with a Navigator.
class NavStackView extends StatefulWidget {
  /// Shows [stack].
  const NavStackView({required this.stack, super.key});

  /// The stack to show.
  final NavStack stack;

  @override
  State<NavStackView> createState() => _NavStackViewState();
}

class _NavStackViewState extends State<NavStackView> {
  // Each Navigator needs its own; one can't be shared between Navigators.
  final HeroController _heroes = HeroController();
  late final NavigatorObserver _monitor = NavigationMonitor.observer();

  @override
  void dispose() {
    _heroes.dispose();
    super.dispose();
  }

  Widget? _last;

  @override
  Widget build(BuildContext context) {
    final NavStack stack = widget.stack;
    // A closed stack (its tab or flow is leaving) shows what it showed.
    if (stack.isDisposed && _last != null) return _last!;
    return _last = ListenableBuilder(
      listenable: stack,
      builder: (context, _) => HeroControllerScope(
        controller: _heroes,
        child: Navigator(
          key: stack.navigatorKey,
          pages: [
            for (final _Entry<Object?> entry in stack._entries)
              entry.page(context),
          ],
          onDidRemovePage: stack._didRemovePage,
          observers: [_monitor],
        ),
      ),
    );
  }
}

/// Puts an entry's screen under its [Nav], and remembers the Flutter route
/// showing it.
class _EntryScope extends StatefulWidget implements MonitorDescribed {
  const _EntryScope({required this.entry});

  @override
  String? get monitorWidget => entry.screenType;

  final _Entry<Object?> entry;

  @override
  State<_EntryScope> createState() => _EntryScopeState();
}

class _EntryScopeState extends State<_EntryScope> {
  // Built once: looking up the route makes this widget rebuild whenever the
  // route's state changes (another route pushed or popped), and the screen
  // must not rebuild with it.
  late final Widget _child = NavScope(
    nav: _StackNav(widget.entry.stack, widget.entry),
    child: Builder(
      builder: (context) {
        final Widget screen = widget.entry.registration.build(
          context,
          widget.entry.route,
        );
        widget.entry.screenType ??= screen.runtimeType.toString();
        return screen;
      },
    ),
  );

  @override
  void initState() {
    super.initState();
    widget.entry._screenMounted();
  }

  @override
  void dispose() {
    // After the exit animation the screen is really gone; or the page was
    // released while its route stays (it'll be built again).
    widget.entry._screenUnmounted();
    super.dispose();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    widget.entry.flutterRoute = ModalRoute.of(context);
  }

  @override
  Widget build(BuildContext context) => _child;
}
