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
  NavController({
    required List<NavModule> modules,
    required NavRoute<Object?> initial,
  }) {
    for (final NavModule module in modules) {
      _registry._registerModule(module);
    }
    root = NavStack._(this, label: 'root').._add(initial);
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
    for (NavStack? stack = visibleStack; stack != null; stack = stack.parent) {
      final NavigatorState? navigator = stack.navigatorKey.currentState;
      if (navigator != null && await navigator.maybePop(result)) return true;
    }
    return false;
  }

  void _stacksChanged() {}

  bool _disposed = false;

  /// Closes every stack; pending pushes complete with null.
  void dispose() {
    if (_disposed) return;
    _disposed = true;
    root.dispose();
    _delegate.dispose();
  }
}

class _NavRouterDelegate extends RouterDelegate<Object> with ChangeNotifier {
  _NavRouterDelegate(this.controller);

  final NavController controller;

  @override
  Widget build(BuildContext context) => NavStackView(stack: controller.root);

  @override
  Future<bool> popRoute() => controller._handleBack();

  // Deep links arrive in milestone 3.
  @override
  Future<void> setNewRoutePath(Object configuration) =>
      SynchronousFuture<void>(null);
}
