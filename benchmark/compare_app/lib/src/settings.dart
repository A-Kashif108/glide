import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:glide_router/glide_router.dart';
import 'package:go_router/go_router.dart';

import 'bench_page.dart';

/// How navigation animates. Read at push time by all three routers.
enum Motion {
  /// Pages switch instantly, to time each router's own work.
  none,

  /// Each router's default: glide_router's adaptive preset; Material's
  /// page transition for go_router and auto_route.
  platform,

  /// All three run glide_transitions' adaptive preset, so only the router
  /// differs.
  same,
}

/// The current motion.
Motion motion = Motion.none;

/// glide_router's transition for the bench routes.
RouteTransition glideTransition() => motion == Motion.none
    ? RouteTransitions.none()
    : RouteTransitions.adaptive();

/// go_router's page for the bench routes.
Page<void> goPage(GoRouterState state, Widget child) => switch (motion) {
  Motion.none => NoTransitionPage<void>(key: state.pageKey, child: child),
  Motion.platform => MaterialPage<void>(key: state.pageKey, child: child),
  Motion.same => TransitionPage<void>(
    key: state.pageKey,
    transition: RouteTransitions.adaptive(),
    child: child,
  ),
};

/// auto_route's route type for the bench routes.
RouteType get autoRouteType => switch (motion) {
  Motion.none => RouteType.custom(
    transitionsBuilder: TransitionsBuilders.noTransition,
    duration: Duration.zero,
    reverseDuration: Duration.zero,
  ),
  Motion.platform => const RouteType.material(),
  Motion.same => RouteType.custom(
    customRouteBuilder: <T>(context, child, page) => TransitionPageRoute<T>(
      settings: page,
      transition: RouteTransitions.adaptive(),
      builder: (_) => child,
    ),
  ),
};

/// glide_router's home route.
class HomeR extends NavRoute<void> {
  const HomeR();
}

/// Registers [HomeR].
class HomeModule extends NavModule {
  const HomeModule();

  @override
  void register(NavRegistry routes) => routes.add<HomeR>(
    (context, _) => const BenchHome(),
    link: RouteLink('/', decode: (_) => const HomeR()),
  );
}
