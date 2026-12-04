/// Typed, multi-module navigation for Flutter, built on
/// `glide_transitions`.
///
/// * [NavRoute]: a destination as a typed value, kept in a contract
///   package.
/// * [NavModule]: a feature's routes, registered with [NavRegistry].
/// * [NavController]: the app's navigation; `MaterialApp.router(
///   routerConfig: controller.routerConfig)`.
/// * [Nav]: push and pop. `context.nav` in widgets; the controller
///   elsewhere.
library;

export 'package:glide_transitions/glide_transitions.dart';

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
        NavLink,
        NavModule,
        NavPrefetch,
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
