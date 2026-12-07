part of '../core.dart';

/// Navigation, as seen from one place in the app.
///
/// In widgets, `context.nav` gives the [Nav] of the stack the widget is
/// in. Outside widgets (blocs, services), [NavController] is a [Nav] that
/// acts on the stack the user is looking at. In tests, `FakeNav` (from
/// `package:glide_router/testing.dart`) records what is pushed.
abstract interface class Nav {
  /// Opens [route] and completes with what it returns when it closes, or
  /// null if it closes without a value.
  ///
  /// [origin] is the tapped widget's rect (see `TransitionOrigin.of`):
  /// transitions grow out of it and elements on the page underneath react
  /// around it. [transition] overrides the registered transition. [level]
  /// overrides the registered stack.
  Future<R?> push<R>(
    NavRoute<R> route, {
    Rect? origin,
    RouteTransition? transition,
    NavLevel? level,
  });

  /// Closes the top route of this stack, which then returns [result].
  void pop([Object? result]);

  /// Like a back press: closes the top route unless it refuses (for
  /// example with a `PopScope`). Completes with whether anything closed.
  Future<bool> maybePop([Object? result]);

  /// Puts [route] in place of the top route, which returns null.
  Future<R?> replace<R>(
    NavRoute<R> route, {
    Rect? origin,
    RouteTransition? transition,
  });

  /// Closes routes from the top until [keep] holds for the top one. They
  /// return null.
  void popUntil(bool Function(NavRoute<Object?> route) keep);

  /// Whether [pop] would close a route.
  bool get canPop;

  /// The stack's routes, bottom first.
  List<NavRoute<Object?>> get routes;

  /// The routes [link] names, bottom first (its `RouteLink.parent` chain
  /// included; the target is `.last`), without opening anything. Null when
  /// no route takes it or its decode throws. On a miss, lazy modules
  /// register their routes first (their `register` runs, not `onEnter`),
  /// as [openLink] does. Never falls back to `onUnknownLink`.
  List<NavRoute<Object?>>? resolveLink(Uri link);

  /// Pushes the route [link] names, as [push] would: its registered level
  /// picks the stack, and its guards run. Its parents are not pushed. With
  /// [replace], it replaces the top route instead ([replace]).
  ///
  /// Null, having done nothing, when no route takes the link: check for
  /// it (fail-closed). Never falls back to `onUnknownLink`.
  Future<Object?>? pushLink(
    Uri link, {
    bool replace = false,
    Rect? origin,
    RouteTransition? transition,
  });

  /// Opens [link] replacing what is open, with its parents beneath it
  /// (go_router's `go`). A link no route takes opens `onUnknownLink`'s
  /// route, if any.
  Future<void> openLink(Uri link);

  /// Makes [route] the app's only route, from anywhere (a tab, a flow, a
  /// sheet): go_router's `go` with a typed route, for signing out to the
  /// sign-in page or going from a splash screen to the home tabs.
  ///
  /// Acts on the root stack, which ends up as exactly `[route]`:
  /// everything else closes, tabs and flows included, and their pushes
  /// complete with null. PopScope isn't consulted. The route's guards run
  /// first; a redirect becomes the only route instead. A route registered
  /// with tabs becomes the tabs' host. [transition] replaces its
  /// registered transition. Completes once the route is in place (after
  /// any waiting guard or module setup).
  Future<void> resetTo(NavRoute<Object?> route, {RouteTransition? transition});

  /// Starts building [route]'s page now, hidden, so that when it is pushed
  /// (with the returned handle's `push`, or [push] with an equal route) its
  /// transition starts without building the page in its first frame.
  ///
  /// Call it when a push is likely: on pointer down (see [NavLink]). Its
  /// guards run at the push, not here. The page's widgets are built and
  /// their `initState` runs early, so cancel it if the push doesn't come.
  /// One per stack: a new prefetch, or any other change to the stack,
  /// drops the waiting one.
  NavPrefetch<R> prefetch<R>(
    NavRoute<R> route, {
    Rect? origin,
    RouteTransition? transition,
    NavLevel? level,
  });
}

/// Gives the widgets below it their [Nav].
class NavScope extends InheritedWidget {
  /// Provides [nav] below.
  const NavScope({required this.nav, required super.child, super.key});

  /// The navigation for this part of the tree.
  final Nav nav;

  /// The nearest [Nav]. Throws if there is none.
  static Nav of(BuildContext context) {
    final NavScope? scope = context.getInheritedWidgetOfExactType<NavScope>();
    if (scope == null) {
      throw FlutterError(
        'No Nav above this context. Use context.nav inside a screen shown '
        'by NavController, or provide one with NavScope (FakeNav in '
        'tests).',
      );
    }
    return scope.nav;
  }

  @override
  bool updateShouldNotify(NavScope oldWidget) => nav != oldWidget.nav;
}

/// `context.nav`.
extension NavContext on BuildContext {
  /// The [Nav] of the stack this widget is in.
  Nav get nav => NavScope.of(this);
}

/// The [Nav] of one stack, used from inside one of its entries.
class _StackNav implements Nav {
  _StackNav(this.stack, this.entry);

  final NavStack stack;
  final _Entry<Object?>? entry;

  NavStack _target(NavRoute<Object?> route, Rect? origin, NavLevel? level) {
    final NavLevel resolved =
        level ??
        stack.controller._registry._lookup(route).levelFor(route, origin);
    return resolved == NavLevel.root ? stack.controller.root : stack;
  }

  @override
  Future<R?> push<R>(
    NavRoute<R> route, {
    Rect? origin,
    RouteTransition? transition,
    NavLevel? level,
  }) {
    final NavStack target = _target(route, origin, level);
    // A prefetch of this route: open it.
    final _NavPrefetch<Object?>? waiting = target._prefetch;
    if (waiting != null && waiting.route == route) {
      return waiting.push().then((value) => value as R?);
    }
    return stack.controller._open(
      target,
      route,
      _PushOptions(origin: origin, transition: transition),
    );
  }

  @override
  List<NavRoute<Object?>>? resolveLink(Uri link) =>
      stack.controller._resolve(link)?.$1;

  @override
  Future<Object?>? pushLink(
    Uri link, {
    bool replace = false,
    Rect? origin,
    RouteTransition? transition,
  }) {
    final NavRoute<Object?>? route = stack.controller._linkTarget(
      link,
      replace: replace,
    );
    if (route == null) return null;
    return replace
        ? this.replace<Object?>(route, origin: origin, transition: transition)
        : push<Object?>(route, origin: origin, transition: transition);
  }

  @override
  Future<void> openLink(Uri link) => stack.controller.openLink(link);

  @override
  Future<void> resetTo(
    NavRoute<Object?> route, {
    RouteTransition? transition,
  }) => stack.controller.resetTo(route, transition: transition);

  @override
  NavPrefetch<R> prefetch<R>(
    NavRoute<R> route, {
    Rect? origin,
    RouteTransition? transition,
    NavLevel? level,
  }) => _NavPrefetch<R>._start(
    _target(route, origin, level),
    route,
    _PushOptions(origin: origin, transition: transition),
  );

  @override
  void pop([Object? result]) => stack._pop(result);

  @override
  Future<bool> maybePop([Object? result]) async {
    final NavigatorState? navigator = stack.navigatorKey.currentState;
    if (navigator == null) return false;
    return navigator.maybePop(result);
  }

  @override
  Future<R?> replace<R>(
    NavRoute<R> route, {
    Rect? origin,
    RouteTransition? transition,
  }) => stack.controller._open(
    stack,
    route,
    _PushOptions(origin: origin, transition: transition),
    replace: true,
  );

  @override
  void popUntil(bool Function(NavRoute<Object?> route) keep) =>
      stack._popUntil(keep);

  @override
  bool get canPop => stack.canPop;

  @override
  List<NavRoute<Object?>> get routes => stack.routes;

  @override
  bool operator ==(Object other) =>
      other is _StackNav && other.stack == stack && other.entry == entry;

  @override
  int get hashCode => Object.hash(stack, entry);
}

/// A route whose page is being built ahead of its push: see [Nav.prefetch].
abstract interface class NavPrefetch<R> {
  /// The route.
  NavRoute<R> get route;

  /// Whether it is still waiting to be opened or dropped.
  bool get isPending;

  /// Opens it. Its guards run now; if they allow it, the page built ahead
  /// starts its transition at once. Pushing an equal route with
  /// [Nav.push] does the same. Once it's no longer pending, this is a
  /// plain push.
  Future<R?> push();

  /// Drops it, unseen.
  void cancel();
}

class _NavPrefetch<R> implements NavPrefetch<R> {
  _NavPrefetch._start(this.stack, this.route, this.options) {
    stack._cancelPrefetch();
    stack._prefetch = this;
    final NavController controller = stack.controller;
    _registration = controller._registry._lookup(route);
    // The page may need what its module sets up: build it once that's
    // done.
    final FutureOr<void> setup = controller._enter(_registration.owner);
    if (setup is Future<void>) {
      setup.then((_) => _build()).ignore();
    } else {
      _build();
    }
  }

  final NavStack stack;
  @override
  final NavRoute<R> route;
  final _PushOptions options;
  late final _Registration _registration;
  _Entry<R>? _entry;
  bool _pending = true;

  @override
  bool get isPending => _pending;

  void _build() {
    if (!_pending || stack._disposed) return;
    _entry = stack._addHeld(route, _registration, options);
  }

  @override
  Future<R?> push() {
    final NavController controller = stack.controller;
    final _Entry<R>? entry = _entry;
    if (!_pending || entry == null) {
      // Not built (yet): an ordinary push.
      _drop();
      return controller._open(stack, route, options);
    }
    _pending = false;
    if (identical(stack._prefetch, this)) stack._prefetch = null;
    final FutureOr<GuardResult> decision = controller._check(
      _registration,
      GuardRequest._(route, _StackNav(stack, null), false, false),
    );
    Future<R?> apply(GuardResult result) {
      if (stack._disposed || entry._disposed) return SynchronousFuture(null);
      if (result.allowed) {
        entry.hold?.value = false;
        controller._stacksChanged();
        return entry.result;
      }
      // Not allowed: drop the built page; the push takes its usual path,
      // which reports the guard and follows a redirect.
      stack._remove(entry);
      return controller._open(stack, route, options);
    }

    return decision is GuardResult ? apply(decision) : decision.then(apply);
  }

  @override
  void cancel() => _drop();

  /// Drops it without a push.
  void _drop() {
    if (!_pending) return;
    _pending = false;
    if (identical(stack._prefetch, this)) stack._prefetch = null;
    final _Entry<R>? entry = _entry;
    if (entry != null && !stack._disposed) stack._remove(entry);
  }
}

/// A tappable area that opens [route], building its page as soon as the
/// finger goes down so the transition starts without building it in its
/// first frame.
///
/// A tap takes some time from touch-down to touch-up: the page is built
/// in that time. If the touch becomes a scroll or is cancelled, the page
/// is dropped. Its guards run on the tap, as for any push.
///
/// ```dart
/// NavLink(
///   route: ProfileRoute(userId: user.id),
///   child: ListTile(title: Text(user.name)),
/// )
/// ```
class NavLink<R> extends StatefulWidget {
  /// Opens [route] when [child] is tapped.
  const NavLink({
    required this.route,
    required this.child,
    this.onResult,
    this.useOrigin = true,
    this.transition,
    this.level,
    this.prefetch = true,
    super.key,
  });

  /// What to open.
  final NavRoute<R> route;

  /// The tappable content; give it its own ink or feedback.
  final Widget child;

  /// Called with what the route returns when it closes.
  final void Function(R? result)? onResult;

  /// Whether the transition grows out of [child] (its `origin`).
  final bool useOrigin;

  /// The transition, instead of the route's registered one.
  final RouteTransition? transition;

  /// The stack to open it on, instead of the route's registered level.
  final NavLevel? level;

  /// Whether to build the page on pointer down. Off, it is a plain push on
  /// tap.
  final bool prefetch;

  @override
  State<NavLink<R>> createState() => _NavLinkState<R>();
}

class _NavLinkState<R> extends State<NavLink<R>> {
  NavPrefetch<R>? _waiting;
  Offset? _downAt;

  Rect? get _origin => widget.useOrigin ? TransitionOrigin.of(context) : null;

  void _down(PointerDownEvent event) {
    if (!widget.prefetch || _waiting != null) return;
    _downAt = event.position;
    _waiting = context.nav.prefetch(
      widget.route,
      origin: _origin,
      transition: widget.transition,
      level: widget.level,
    );
  }

  void _cancel() {
    _waiting?.cancel();
    _waiting = null;
  }

  // A touch that moves is becoming a scroll or drag: drop the page now
  // rather than when the tap is finally refused.
  void _move(PointerMoveEvent event) {
    final Offset? down = _downAt;
    if (_waiting == null || down == null) return;
    if ((event.position - down).distance > kTouchSlop) _cancel();
  }

  // The tap (if any) fires while this pointer-up is dispatched; if it
  // didn't, nothing will open the page.
  void _up(PointerUpEvent _) => scheduleMicrotask(() {
    if (mounted) _cancel();
  });

  void _tap() {
    final NavPrefetch<R>? waiting = _waiting;
    _waiting = null;
    final Future<R?> result = waiting != null && waiting.isPending
        ? waiting.push()
        : context.nav.push(
            widget.route,
            origin: _origin,
            transition: widget.transition,
            level: widget.level,
          );
    final void Function(R?)? onResult = widget.onResult;
    if (onResult != null) result.then(onResult).ignore();
  }

  @override
  void dispose() {
    _cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Listener(
    onPointerDown: _down,
    onPointerMove: _move,
    onPointerUp: _up,
    onPointerCancel: (_) => _cancel(),
    child: GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: _tap,
      onTapCancel: _cancel,
      child: widget.child,
    ),
  );
}
