/// Typed, multi-module navigation for Flutter, built on
/// `waypoint_transitions`.
///
/// * [NavRoute]: a destination as a typed value, kept in a contract
///   package.
/// * [NavModule]: a feature's routes, registered with [NavRegistry].
/// * [NavController]: the app's navigation; `MaterialApp.router(
///   routerConfig: controller.routerConfig)`.
/// * [Nav]: push and pop. `context.nav` in widgets; the controller
///   elsewhere.
library;

export 'package:waypoint_transitions/waypoint_transitions.dart';

export 'src/core.dart'
    show
        GuardDecided,
        GuardRequest,
        GuardResult,
        LinkArgs,
        LinkOpened,
        ModuleChanged,
        Nav,
        NavContext,
        NavController,
        NavFlow,
        NavFlowState,
        NavGuard,
        NavLevel,
        NavModule,
        NavPresentationBuilder,
        NavRegistry,
        NavRoute,
        NavRouteBuilder,
        NavScope,
        NavStack,
        NavStackView,
        NavTabs,
        NavTabsState,
        TabSelected,
        NavTransitionBuilder,
        RouteLink;
