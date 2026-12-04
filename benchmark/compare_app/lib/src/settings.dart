import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:glide_router/glide_router.dart';
import 'package:go_router/go_router.dart';

import 'bench_page.dart';

/// Whether navigation animates (each router's default transition) or
/// switches pages instantly (to time the router's own work). Read at push
/// time by all three routers.
bool animate = false;

/// glide_router's transition for the bench routes.
RouteTransition glideTransition() =>
    animate ? RouteTransitions.adaptive() : RouteTransitions.none();

/// go_router's page for the bench routes.
Page<void> goPage(GoRouterState state, Widget child) => animate
    ? MaterialPage<void>(key: state.pageKey, child: child)
    : NoTransitionPage<void>(key: state.pageKey, child: child);

/// auto_route's route type for the bench routes.
RouteType get autoRouteType => animate
    ? const RouteType.material()
    : RouteType.custom(
        transitionsBuilder: TransitionsBuilders.noTransition,
        duration: Duration.zero,
        reverseDuration: Duration.zero,
      );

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
