/// Navigation transitions and presentations that work with any Navigator,
/// including go_router.
///
/// * [RouteTransition] describes how both pages look and move.
/// * [RouteTransitions] holds ready-made presets.
/// * [RoutePresentation] decides what a route is on screen: a page, a
///   sheet, a dialog, a side panel, a popover or a full-screen cover.
/// * [TransitionPageRoute] runs one with `Navigator.push`; [TransitionPage]
///   runs one with the Pages API or go_router's `pageBuilder`.
/// * [BackGesture] makes any transition interactive. Android predictive back
///   works out of the box.
/// * [NavigationMonitor] reports where navigation goes, for logs,
///   analytics and performance checks.
library;

export 'src/back_gesture.dart' show BackGesture;
export 'src/container_transform.dart' show ContainerTransform;
export 'src/monitor.dart'
    show
        MonitorDescribed,
        NavigationAction,
        NavigationEvent,
        NavigationListener,
        NavigationMonitor,
        NavigatorInfo,
        PopCause,
        RouteChanged,
        RouteInfo,
        TransitionDriver,
        TransitionEnded,
        TransitionFrames,
        TransitionStarted;
export 'src/presentation.dart'
    show
        CoverPresentation,
        DialogPresentation,
        PagePresentation,
        PopoverPresentation,
        PresentationTheme,
        RoutePresentation,
        SheetPresentation,
        SidePanelPresentation;
export 'src/presets.dart' show RouteTransitions, SharedAxis;
export 'src/reaction.dart'
    show ElementMotion, TransitionReaction, TransitionReactionX;
export 'src/reveal.dart' show RevealPathBuilder, TransitionOrigin;
export 'src/route_activity.dart' show RouteActivity, RouteCovered;
export 'src/route_transition.dart'
    show PageAnimationBuilder, ReactionField, RouteTransition, TransitionEdge;
export 'src/shared_element.dart' show SharedElement;
export 'src/transition_route.dart'
    show RouteTransitionMixin, TransitionPage, TransitionPageRoute;
