part of '../core.dart';

/// Builds a route's screen.
typedef NavRouteBuilder<T> = Widget Function(BuildContext context, T route);

/// Chooses a route's transition when it is pushed. [origin] is the tapped
/// widget's rect, when the push gave one.
typedef NavTransitionBuilder<T> =
    RouteTransition Function(BuildContext context, T route, Rect? origin);

/// Chooses a route's presentation when it is pushed, for example a popover
/// attached to [origin].
typedef NavPresentationBuilder<T> =
    RoutePresentation Function(T route, Rect? origin);

/// A feature's navigation: the routes it builds.
///
/// ```dart
/// class ProfileModule extends NavModule {
///   @override
///   void register(NavRegistry routes) {
///     routes.add<ProfileRoute>(
///       (context, route) => ProfileScreen(userId: route.userId),
///       transition: RouteTransitions.sharedAxis(SharedAxis.horizontal),
///     );
///   }
/// }
/// ```
abstract class NavModule {
  /// Const constructor for subclasses.
  const NavModule();

  /// Its name in errors and logs.
  String get name => runtimeType.toString();

  /// Registers every route this module builds.
  void register(NavRegistry routes);
}

/// Where modules register their routes. Pushing looks routes up here by
/// type: a map lookup, no path matching.
class NavRegistry {
  NavRegistry._();

  final Map<Type, _Registration> _byType = {};
  String? _registering;

  /// Registers how to show routes of type [T].
  ///
  /// - [transition] or [transitionFor] (which can use the push's origin)
  ///   choose the transition; the presentation's own transition otherwise.
  /// - [presentation] or [presentationFor] choose what it is on screen.
  /// - [level] chooses the stack it opens on. By default pages open on the
  ///   nearest stack and every other presentation (sheets, dialogs...) on
  ///   the root one, above tabs.
  /// - [name] names it in logs; the route's type by default.
  void add<T extends NavRoute<Object?>>(
    NavRouteBuilder<T> builder, {
    RouteTransition? transition,
    NavTransitionBuilder<T>? transitionFor,
    RoutePresentation presentation = const PagePresentation(),
    NavPresentationBuilder<T>? presentationFor,
    NavLevel? level,
    String? name,
  }) {
    assert(
      transition == null || transitionFor == null,
      'Give transition or transitionFor, not both.',
    );
    assert(
      T != NavRoute<Object?>,
      'add needs the route type: routes.add<ProfileRoute>(...)',
    );
    final _Registration? existing = _byType[T];
    if (existing != null) {
      throw StateError(
        '$T is registered twice: by ${existing.module} and by '
        '${_registering ?? 'the app'}. Each route type belongs to one '
        'module.',
      );
    }
    _byType[T] = _Registration(
      module: _registering ?? 'the app',
      name: name ?? '$T',
      level: level,
      build: (context, route) => builder(context, route as T),
      transitionFor: (context, route, origin) {
        if (transitionFor != null) {
          return transitionFor(context, route as T, origin);
        }
        final RouteTransition? fixed = transition;
        if (fixed == null) {
          final RoutePresentation shown = presentationFor == null
              ? presentation
              : presentationFor(route as T, origin);
          return shown.transition;
        }
        // A fixed transition still learns the origin, so elements on the
        // page underneath react around the tapped widget.
        return origin == null ? fixed : fixed.copyWith(origin: origin);
      },
      presentationFor: (route, origin) => presentationFor == null
          ? presentation
          : presentationFor(route as T, origin),
    );
  }

  /// Registers a flow: routes of type [T] open a [NavFlow] that starts at
  /// [initial] and closes with the flow's result.
  void addFlow<T extends NavRoute<Object?>>(
    NavRoute<Object?> Function(T route) initial, {
    RouteTransition? transition,
    NavTransitionBuilder<T>? transitionFor,
    RoutePresentation presentation = const PagePresentation(),
    NavLevel? level,
    String? name,
  }) => add<T>(
    (context, route) => NavFlow(initial: initial(route)),
    transition: transition,
    transitionFor: transitionFor,
    presentation: presentation,
    level: level,
    name: name,
  );

  /// Whether routes of [type] are registered.
  bool isRegistered(Type type) => _byType.containsKey(type);

  /// Every registered route type.
  Iterable<Type> get types => _byType.keys;

  _Registration _lookup(NavRoute<Object?> route) {
    final _Registration? found = _byType[route.runtimeType];
    if (found != null) return found;
    throw StateError(
      'No screen is registered for ${route.runtimeType}. The module that '
      'owns it must call routes.add<${route.runtimeType}>(...) in its '
      'register method, and that module must be in NavController(modules: '
      '[...]). Registered: ${_byType.length} route types.',
    );
  }

  void _registerModule(NavModule module) {
    _registering = module.name;
    try {
      module.register(this);
    } finally {
      _registering = null;
    }
  }
}

class _Registration {
  _Registration({
    required this.module,
    required this.name,
    required this.level,
    required this.build,
    required this.transitionFor,
    required this.presentationFor,
  });

  final String module;
  final String name;
  final NavLevel? level;
  final Widget Function(BuildContext context, NavRoute<Object?> route) build;
  final RouteTransition Function(
    BuildContext context,
    NavRoute<Object?> route,
    Rect? origin,
  )
  transitionFor;
  final RoutePresentation Function(NavRoute<Object?> route, Rect? origin)
  presentationFor;

  NavLevel levelFor(NavRoute<Object?> route, Rect? origin) =>
      level ??
      (presentationFor(route, origin) is PagePresentation
          ? NavLevel.nearest
          : NavLevel.root);
}
