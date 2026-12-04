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

  /// The route types other modules open, for a lazy module. Non-empty
  /// makes the module lazy: [register] waits until one of these is first
  /// pushed (or a link needs it), so startup doesn't grow with the number
  /// of modules. Routes only this module opens (a flow's steps) needn't be
  /// listed.
  Set<Type> get routeTypes => const {};

  /// Guards for every route of this module. See [NavGuard].
  List<NavGuard> get guards => const [];

  /// Runs before the first of this module's routes opens, and again after
  /// [onExit]: set up what its screens need (a DI scope, a database). May
  /// be async: the route opens when it completes.
  FutureOr<void> onEnter() {}

  /// Runs when the last of this module's screens has gone (after its exit
  /// animation): tear down what [onEnter] set up.
  void onExit() {}
}

/// Where modules register their routes. Pushing looks routes up here by
/// type: a map lookup, no path matching.
class NavRegistry {
  NavRegistry._();

  final Map<Type, _Registration> _byType = {};
  final List<_LinkPattern> _links = [];
  NavModule? _registering;

  /// Lazy modules not registered yet, by the route types they declare.
  final Map<Type, NavModule> _pending = {};

  /// Registers how to show routes of type [T].
  ///
  /// - [transition] or [transitionFor] (which can use the push's origin)
  ///   choose the transition; the presentation's own transition otherwise.
  /// - [presentation] or [presentationFor] choose what it is on screen.
  /// - [level] chooses the stack it opens on. By default pages open on the
  ///   nearest stack and every other presentation (sheets, dialogs...) on
  ///   the root one, above tabs.
  /// - [name] names it in logs; the route's type by default.
  /// - [keepBuilt] keeps its page built while deeply covered, when the
  ///   controller releases covered pages ([NavController.releaseCovered]):
  ///   for screens that are costly to build again, such as a map.
  void add<T extends NavRoute<Object?>>(
    NavRouteBuilder<T> builder, {
    RouteTransition? transition,
    NavTransitionBuilder<T>? transitionFor,
    RoutePresentation presentation = const PagePresentation(),
    NavPresentationBuilder<T>? presentationFor,
    NavLevel? level,
    List<NavGuard> guards = const [],
    RouteLink<T>? link,
    String? name,
    List<NavRoute<Object?>> Function(T route)? tabsOf,
    int initialTab = 0,
    bool keepBuilt = false,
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
        '${_registering?.name ?? 'the app'}. Each route type belongs to one '
        'module.',
      );
    }
    final _ErasedLink? erased = link == null
        ? null
        : _ErasedLink(
            pattern: link.pattern,
            decode: link.decode,
            encode: link.encode == null
                ? null
                : (route) => link.encode!(route as T),
            parent: link.parent == null
                ? null
                : (route) => link.parent!(route as T),
          );
    final _Registration registration = _Registration(
      owner: _registering,
      guards: guards,
      link: erased,
      tabsOf: tabsOf == null ? null : (route) => tabsOf(route as T),
      initialTab: initialTab,
      keepBuilt: keepBuilt,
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
    _byType[T] = registration;
    if (erased != null) _links.add(_LinkPattern(registration, erased));
  }

  /// Registers a route whose screen holds tabs: [tabs] gives each tab's root
  /// route, and [builder] builds the shell around the open tab
  /// (`tabs.view`). Declared here rather than only in the widget so links
  /// can open a tab before the screen is built.
  void addTabs<T extends NavRoute<Object?>>({
    required List<NavRoute<Object?>> Function(T route) tabs,
    required Widget Function(BuildContext context, T route, NavTabsState tabs)
    builder,
    RouteTransition? switchTransition,
    int initialIndex = 0,
    bool backToInitial = true,
    RouteTransition? transition,
    RouteLink<T>? link,
    List<NavGuard> guards = const [],
    String? name,
  }) => add<T>(
    (context, route) => NavTabs(
      tabs: tabs(route),
      transition: switchTransition,
      initialIndex: initialIndex,
      backToInitial: backToInitial,
      builder: (context, state) => builder(context, route, state),
    ),
    transition: transition,
    link: link,
    guards: guards,
    name: name,
    tabsOf: tabs,
    initialTab: initialIndex,
  );

  /// Registers a flow: routes of type [T] open a [NavFlow] that starts at
  /// [initial] and closes with the flow's result.
  void addFlow<T extends NavRoute<Object?>>(
    NavRoute<Object?> Function(T route) initial, {
    RouteTransition? transition,
    NavTransitionBuilder<T>? transitionFor,
    RoutePresentation presentation = const PagePresentation(),
    NavLevel? level,
    RouteLink<T>? link,
    List<NavGuard> guards = const [],
    String? name,
  }) => add<T>(
    (context, route) => NavFlow(initial: initial(route)),
    link: link,
    guards: guards,
    transition: transition,
    transitionFor: transitionFor,
    presentation: presentation,
    level: level,
    name: name,
  );

  /// Registers every lazy module still waiting (to match a deep link
  /// against all routes).
  void _registerAll() {
    for (final NavModule module in {..._pending.values}) {
      _registerModule(module);
    }
  }

  /// Whether routes of [type] are registered, or declared by a lazy module
  /// that will register them on first use.
  bool isRegistered(Type type) =>
      _byType.containsKey(type) || _pending.containsKey(type);

  /// How many modules have run [NavModule.register] so far.
  int get registeredModules => _registeredModules;
  int _registeredModules = 0;

  /// Every registered route type.
  Iterable<Type> get types => _byType.keys;

  _Registration _lookup(NavRoute<Object?> route) {
    final _Registration? found = _byType[route.runtimeType];
    if (found != null) return found;
    final NavModule? lazy = _pending[route.runtimeType];
    if (lazy != null) {
      _registerModule(lazy);
      return _lookup(route);
    }
    throw StateError(
      'No screen is registered for ${route.runtimeType}. The module that '
      'owns it must call routes.add<${route.runtimeType}>(...) in its '
      'register method, and that module must be in NavController(modules: '
      '[...]). Registered: ${_byType.length} route types.',
    );
  }

  void _addModule(NavModule module) {
    final Set<Type> declared = module.routeTypes;
    if (declared.isEmpty) {
      _registerModule(module);
      return;
    }
    for (final Type type in declared) {
      final NavModule? other = _pending[type];
      if (other != null || _byType.containsKey(type)) {
        throw StateError(
          '$type is declared twice: by ${other?.name ?? 'an eager module'} '
          'and by ${module.name}. Each route type belongs to one module.',
        );
      }
      _pending[type] = module;
    }
  }

  void _registerModule(NavModule module) {
    _pending.removeWhere((_, pending) => identical(pending, module));
    _registering = module;
    _registeredModules++;
    try {
      module.register(this);
    } finally {
      _registering = null;
    }
    final List<Type> missing = [
      for (final Type type in module.routeTypes)
        if (!_byType.containsKey(type)) type,
    ];
    if (missing.isNotEmpty) {
      throw StateError(
        '${module.name} declares ${missing.join(', ')} in routeTypes but '
        "doesn't register ${missing.length == 1 ? 'it' : 'them'}.",
      );
    }
  }
}

class _Registration {
  _Registration({
    required this.owner,
    required this.guards,
    required this.link,
    required this.tabsOf,
    required this.initialTab,
    required this.keepBuilt,
    required this.name,
    required this.level,
    required this.build,
    required this.transitionFor,
    required this.presentationFor,
  });

  final NavModule? owner;
  final List<NavGuard> guards;
  final _ErasedLink? link;
  final List<NavRoute<Object?>> Function(NavRoute<Object?> route)? tabsOf;
  final int initialTab;
  final bool keepBuilt;
  final String name;

  String get module => owner?.name ?? 'the app';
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
