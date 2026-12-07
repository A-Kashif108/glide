part of '../core.dart';

/// What a guard decides about opening a route.
@immutable
class GuardResult {
  /// Open it.
  const GuardResult.allow() : _allowed = true, redirectTo = null;

  /// Don't open it. The push completes with null.
  const GuardResult.block() : _allowed = false, redirectTo = null;

  /// Open [route] instead. The original push completes with null.
  const GuardResult.redirect(NavRoute<Object?> route)
    : _allowed = false,
      redirectTo = route;

  final bool _allowed;

  /// Where to go instead, for a redirect.
  final NavRoute<Object?>? redirectTo;

  /// Whether the route may open.
  bool get allowed => _allowed;
}

/// What a guard is asked about.
@immutable
class GuardRequest {
  const GuardRequest._(this.route, this.nav, this.fromLink, this.recheck);

  /// The route about to open (or, on a [recheck], already open).
  final NavRoute<Object?> route;

  /// The navigation the route opens on. A guard can push its own routes
  /// here and wait for them, for example a sign-in that returns whether it
  /// succeeded, and then allow.
  final Nav nav;

  /// Whether a deep link is opening the route.
  final bool fromLink;

  /// Whether this is a re-check of a route already open, after the
  /// controller's `refreshGuards` changed (for example on sign-out). A
  /// re-check shouldn't push routes of its own: redirect instead.
  final bool recheck;
}

/// Decides whether a route may open: allow, block, or redirect.
///
/// Guards run before a route opens, at three levels, in order: the app's
/// (`NavController(guards:)`), the route's module's ([NavModule.guards]),
/// and the route's own (`routes.add(guards:)`). The first that doesn't
/// allow decides. They may be async; while one runs, nothing is shown.
///
/// Routes pushed with `Navigator.push` directly don't go through guards.
typedef NavGuard = FutureOr<GuardResult> Function(GuardRequest request);

/// A guard blocked or redirected a route.
class GuardDecided extends NavigationEvent {
  /// Creates the event.
  const GuardDecided({
    required super.time,
    required super.route,
    required this.redirectedTo,
    required this.fromLink,
    required this.recheck,
  });

  /// The route opened instead, if redirected.
  final String? redirectedTo;

  /// Whether a deep link asked for the route.
  final bool fromLink;

  /// Whether it was already open (a re-check after a refresh).
  final bool recheck;

  @override
  String describe() =>
      'guard  ${route.label} '
      '${redirectedTo == null ? 'blocked' : 'redirected to $redirectedTo'}'
      '${fromLink ? ' (link)' : ''}${recheck ? ' (re-check)' : ''}';
}

/// A module was set up (its first route is opening) or torn down (its
/// last screen is gone).
class ModuleChanged extends NavigationEvent {
  /// Creates the event.
  const ModuleChanged({
    required super.time,
    required super.route,
    required this.module,
    required this.entered,
  });

  /// The module's name.
  final String module;

  /// True when set up, false when torn down.
  final bool entered;

  @override
  String describe() => 'module $module ${entered ? 'entered' : 'exited'}';
}

void _reportModule(NavModule module, {required bool entered}) =>
    NavigationMonitor.report(
      (time) => ModuleChanged(
        time: time,
        route: RouteInfo(id: 0, name: module.name, kind: 'module'),
        module: module.name,
        entered: entered,
      ),
    );

const int _maxRedirects = 8;

/// Chains [next] after [value], synchronously when [value] is.
FutureOr<T> _then<S, T>(FutureOr<S> value, FutureOr<T> Function(S) next) =>
    value is Future<S> ? value.then(next) : next(value);

extension _Admission on NavController {
  /// Opens [route] on [stack] after lazy registration, module setup and
  /// guards. Synchronous when none of them waits, so a plain push shows in
  /// the same frame.
  Future<R?> _open<R>(
    NavStack stack,
    NavRoute<R> route,
    _PushOptions options, {
    bool replace = false,
    bool reset = false,
    bool fromLink = false,
    List<String> redirects = const [],
  }) {
    final _Registration registration = _registry._lookup(route);
    final FutureOr<GuardResult> decision = _decide(
      stack,
      route,
      registration,
      fromLink: fromLink,
    );

    Future<R?> apply(GuardResult result) {
      if (_disposed || stack._disposed) return SynchronousFuture<R?>(null);
      if (result.allowed) {
        if (reset) {
          // The root's one route from now on: its result isn't waited for.
          stack._resetTo(route, registration, options);
          return SynchronousFuture<R?>(null);
        }
        return replace
            ? stack._replace(route, registration, options)
            : stack._push(route, registration, options);
      }
      _reportGuard(route, registration, stack, result, fromLink, false);
      final NavRoute<Object?>? target = result.redirectTo;
      if (target != null) {
        final List<String> chain = [...redirects, registration.name];
        if (chain.length >= _maxRedirects) {
          throw StateError(
            'Guards keep redirecting: ${chain.join(' → ')} → '
            '${target.runtimeType}. Check that the redirect target is '
            'allowed by its own guards.',
          );
        }
        final NavStack targetStack = reset
            ? root
            : _stackFor(stack, target, options.origin);
        // The original push returns null; the redirect stands alone (and a
        // reset's redirect resets the root to it instead).
        unawaited(
          _open<Object?>(
            targetStack,
            target,
            const _PushOptions(),
            reset: reset,
            fromLink: fromLink,
            redirects: chain,
          ),
        );
      }
      return SynchronousFuture<R?>(null);
    }

    if (decision is GuardResult) return apply(decision);

    // Waiting: one pending push per equal route on a stack, so a double tap
    // during module setup or a slow guard opens it once.
    final Object key = (stack, route);
    final Future<Object?>? waiting = _admitting[key];
    if (waiting != null) return waiting.then((value) => value as R?);
    final Future<R?> result = decision.then(apply);
    _admitting[key] = result;
    result.whenComplete(() => _admitting.remove(key)).ignore();
    return result;
  }

  /// Module setup, then guards: whether [route] may open on [stack].
  FutureOr<GuardResult> _decide(
    NavStack stack,
    NavRoute<Object?> route,
    _Registration registration, {
    required bool fromLink,
  }) => _then<void, GuardResult>(
    _enter(registration.owner),
    (_) => _check(
      registration,
      GuardRequest._(route, _StackNav(stack, null), fromLink, false),
    ),
  );

  /// The stack a route opens on, pushed from [from].
  NavStack _stackFor(NavStack from, NavRoute<Object?> route, Rect? origin) =>
      _registry._lookup(route).levelFor(route, origin) == NavLevel.root
      ? root
      : from;

  FutureOr<GuardResult> _check(
    _Registration registration,
    GuardRequest request,
  ) {
    final List<NavGuard> guards = [
      ..._guards,
      ...?registration.owner?.guards,
      ...registration.guards,
    ];
    FutureOr<GuardResult> run(int i) {
      if (i == guards.length) return const GuardResult.allow();
      return _then<GuardResult, GuardResult>(
        guards[i](request),
        (result) => result.allowed ? run(i + 1) : result,
      );
    }

    return run(0);
  }

  /// Runs a module's [NavModule.onEnter] before its first route opens,
  /// once until its last screen is gone.
  FutureOr<void> _enter(NavModule? module) {
    if (module == null || _entered.contains(module)) return null;
    final Future<void>? running = _entering[module];
    if (running != null) return running;
    _reportModule(module, entered: true);
    final FutureOr<void> setup = module.onEnter();
    if (setup is Future<void>) {
      final Future<void> done = setup.then((_) {
        _entering.remove(module);
        _entered.add(module);
      });
      _entering[module] = done;
      return done;
    }
    _entered.add(module);
    return null;
  }

  void _reportGuard(
    NavRoute<Object?> route,
    _Registration registration,
    NavStack stack,
    GuardResult result,
    bool fromLink,
    bool recheck,
  ) {
    final NavRoute<Object?>? target = result.redirectTo;
    NavigationMonitor.report(
      (time) => GuardDecided(
        time: time,
        route: RouteInfo(
          id: 0,
          name: registration.name,
          kind: 'route',
          navigator: NavigatorInfo(name: stack.label, depth: 0),
        ),
        redirectedTo: target == null ? null : _registry._lookup(target).name,
        fromLink: fromLink,
        recheck: recheck,
      ),
    );
  }
}
