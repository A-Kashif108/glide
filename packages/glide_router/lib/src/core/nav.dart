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
  }) => stack.controller._open(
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
