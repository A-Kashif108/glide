import 'package:flutter/foundation.dart';
import 'package:flutter/physics.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/widgets.dart';

import 'back_gesture.dart';
import 'predictive_back.dart';
import 'presets.dart';
import 'route_transition.dart';

/// Fling speed, in page fractions per second, above which releasing a back
/// gesture follows the fling direction instead of the 50% threshold.
const double _minFlingVelocity = 1;

/// Turns a [PageRoute] into one driven by a [RouteTransition].
///
/// Handles both halves of the transition, timing (curve or spring),
/// finger gestures, Android predictive back and reduced motion.
mixin RouteTransitionMixin<T> on PageRoute<T> implements PredictiveBackClient {
  /// The transition that drives this route.
  RouteTransition get transition;

  /// Builds the page content.
  Widget buildContent(BuildContext context);

  // ---------------------------------------------------------------- timing

  @override
  Duration get transitionDuration => transition.duration;

  @override
  Duration get reverseTransitionDuration =>
      transition.reverseDuration ?? transition.duration;

  /// Velocity handed over from a released gesture, consumed by the next
  /// [createSimulation]. Positive means towards fully shown.
  double _handoffVelocity = 0;

  @override
  Simulation? createSimulation({required bool forward}) {
    final SpringDescription? spring = transition.spring;
    if (spring == null) return null;
    final double velocity = _handoffVelocity;
    _handoffVelocity = 0;
    return SpringSimulation(
      spring,
      controller!.value,
      forward ? 1 : 0,
      velocity,
    );
  }

  CurvedAnimation? _curved;
  Animation<double>? _progress;

  /// This route's animation with the transition's curve applied, except
  /// while a gesture is driving it, when it tracks the finger linearly.
  ///
  /// Created once per route: transitions rebuild every frame and must not
  /// allocate listeners.
  Animation<double> get progress {
    return _progress ??= () {
      final Animation<double> raw = animation!;
      final bool linear = transition.spring != null;
      final CurvedAnimation curved = _curved = CurvedAnimation(
        parent: raw,
        curve: linear ? Curves.linear : transition.curve,
        reverseCurve: linear ? null : transition.reverseCurve,
      );
      return _GestureAwareAnimation(
        raw,
        curved,
        () => navigator?.userGestureInProgress ?? false,
      );
    }();
  }

  // ----------------------------------------------------------------- visuals

  RouteTransition _visuals(BuildContext context) {
    final bool reduce = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    if (!reduce) return transition;
    return transition.reducedMotion ?? RouteTransitions.reducedMotionFallback;
  }

  /// The next route, when it is one of ours and Flutter will not hand us its
  /// exit itself (for example because the routes' result types differ).
  RouteTransitionMixin<dynamic>? _nextWithOwnExit;

  /// Which of our routes sits on top of a given route, of any kind.
  static final Expando<RouteTransitionMixin<dynamic>> _coverers = Expando();

  /// The route of ours pushed on top of [route] (which can be any kind of
  /// route), while it is still around. Used by `TransitionReaction` widgets
  /// to follow the covering transition.
  static RouteTransitionMixin<dynamic>? coveringRouteOf(Route<dynamic> route) {
    final RouteTransitionMixin<dynamic>? coverer = _coverers[route];
    return coverer != null && coverer.isActive ? coverer : null;
  }

  /// Our routes currently covering another route, and what they cover.
  static final Set<RouteTransitionMixin<dynamic>> _activeCoverers = {};
  Route<dynamic>? _below;

  static final ValueNotifier<int> _coverersChanged = ValueNotifier<int>(0);

  /// Notifies when a route of ours starts or stops covering another route.
  /// May fire during a build: listeners must defer any setState.
  static Listenable get coverersChanged => _coverersChanged;

  /// The nearest route of ours covering a route that encloses [context]:
  /// its own route, or, for content inside a nested navigator (such as a
  /// tab), the route that holds that navigator, and so on outwards.
  ///
  /// Walks [context]'s ancestors once; call it when routes change, not
  /// every frame.
  static RouteTransitionMixin<dynamic>? coveringRouteFor(BuildContext context) {
    if (_activeCoverers.isEmpty) return null;
    final Map<Element, RouteTransitionMixin<dynamic>> bySubtree = {};
    for (final RouteTransitionMixin<dynamic> coverer in _activeCoverers) {
      final Route<dynamic>? below = coverer._below;
      if (!coverer.isActive ||
          below is! ModalRoute<dynamic> ||
          !below.isActive) {
        continue;
      }
      final BuildContext? subtree = below.subtreeContext;
      if (subtree is Element) bySubtree[subtree] = coverer;
    }
    if (bySubtree.isEmpty) return null;
    RouteTransitionMixin<dynamic>? found;
    context.visitAncestorElements((Element element) {
      found = bySubtree[element];
      return found == null;
    });
    return found;
  }

  @override
  void didChangePrevious(Route<dynamic>? previousRoute) {
    if (previousRoute != null) _coverers[previousRoute] = this;
    _below = previousRoute;
    _activeCoverers.add(this);
    _coverersChanged.value++;
    super.didChangePrevious(previousRoute);
  }

  void _trackNext(Route<dynamic>? next) {
    final bool flutterDelegates =
        next is ModalRoute<T> &&
        canTransitionTo(next) &&
        next.delegatedTransition != delegatedTransition;
    _nextWithOwnExit =
        !flutterDelegates &&
            next is RouteTransitionMixin<dynamic> &&
            canTransitionTo(next)
        ? next
        : null;
  }

  @override
  void didChangeNext(Route<dynamic>? nextRoute) {
    _trackNext(nextRoute);
    super.didChangeNext(nextRoute);
  }

  @override
  void didPopNext(Route<dynamic> nextRoute) {
    _trackNext(nextRoute);
    super.didPopNext(nextRoute);
  }

  /// Hands this route's exit half to the route underneath, whatever kind of
  /// route that is. Null when there is no exit half, so Material and
  /// Cupertino routes keep their own behaviour.
  @override
  DelegatedTransitionBuilder? get delegatedTransition =>
      transition.exit == null ? null : _delegatedExit;

  Widget? _delegatedExit(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    bool allowSnapshotting,
    Widget? child,
  ) => child == null ? null : buildExit(context, child);

  /// Wraps the page underneath in this route's exit half.
  Widget buildExit(BuildContext context, Widget child) {
    // On its first frame Flutter builds a new route offstage at full
    // progress, only to measure it. That must not show on the visible page
    // underneath, or it jumps to "fully covered" for one frame.
    if (offstage) return child;
    final PageAnimationBuilder? exit = _visuals(context).exit;
    return exit == null ? child : exit(context, progress, child);
  }

  /// [progress] as the page underneath should see it: 0 while this route is
  /// still offstage being measured.
  double get coveringProgress => offstage ? 0 : progress.value;

  @override
  Widget buildPage(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
  ) {
    return Semantics(
      scopesRoute: true,
      explicitChildNodes: true,
      child: buildContent(context),
    );
  }

  @override
  Widget buildTransitions(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    Widget result = BackGestureDetector(
      gestures: _gestures,
      callbacks: BackGestureCallbacks(
        canStart: _canStartGesture,
        onStart: _startGesture,
        onUpdate: _updateGesture,
        onEnd: _endGesture,
        onAbandon: _abandonGesture,
      ),
      child: child,
    );
    final PageAnimationBuilder? enter = _visuals(context).enter;
    if (enter != null) result = enter(context, progress, result);

    final RouteTransitionMixin<dynamic>? next = _nextWithOwnExit;
    if (next != null && !secondaryAnimation.isDismissed) {
      result = next.buildExit(context, result);
    }
    return result;
  }

  List<BackGesture> get _gestures =>
      transition.gestures ??
      switch (defaultTargetPlatform) {
        TargetPlatform.iOS ||
        TargetPlatform.macOS => const [BackGesture.edge()],
        _ => const [],
      };

  // ---------------------------------------------------------------- gestures

  bool _gestureActive = false;

  /// The navigator a gesture started on, kept so the gesture flag can be
  /// released even after this route has left it.
  NavigatorState? _gestureNavigator;

  bool _canStartGesture() =>
      isCurrent &&
      popGestureEnabled &&
      !(navigator?.userGestureInProgress ?? true);

  void _startGesture() {
    _gestureActive = true;
    _gestureNavigator = navigator!..didStartUserGesture();
  }

  void _updateGesture(double deltaTowardsDismiss) {
    if (!_gestureActive || !isCurrent) return;
    controller!.value -= deltaTowardsDismiss;
  }

  void _endGesture(double velocityTowardsDismiss) {
    if (!_gestureActive) return;
    final bool pop = velocityTowardsDismiss.abs() >= _minFlingVelocity
        ? velocityTowardsDismiss > 0
        : controller!.value < 0.5;
    _finishGesture(pop: pop, velocity: -velocityTowardsDismiss);
  }

  /// Settles the route after a gesture. [velocity] is in page fractions per
  /// second, positive towards fully shown.
  void _finishGesture({required bool pop, double velocity = 0}) {
    _gestureActive = false;
    final NavigatorState? navigator = _gestureNavigator;
    _gestureNavigator = null;
    if (navigator == null) return;
    if (!isActive) {
      _releaseGestureFlag(navigator);
      return;
    }
    final AnimationController controller = this.controller!;

    if (!pop || !isCurrent) {
      // Settle back to fully shown. Also when something else was pushed
      // during the gesture: popping is no longer the user's intent, and
      // leaving the page half-dismissed underneath would show later.
      final SpringDescription? spring = transition.spring;
      if (spring != null) {
        controller.animateWith(
          SpringSimulation(
            spring,
            controller.value,
            1,
            isCurrent ? velocity : 0,
          ),
        );
      } else {
        controller.animateTo(
          1,
          duration: transitionDuration * (1 - controller.value),
          curve: Curves.fastLinearToSlowEaseIn,
        );
      }
    } else {
      _handoffVelocity = velocity;
      // Starts the reverse from the current value: a spring via
      // createSimulation, otherwise reverseTransitionDuration scaled by the
      // remaining distance.
      navigator.pop();
    }

    // Keep the gesture flag up until the animation settles so the
    // transition stays linear and doesn't jump to its curve mid-flight.
    if (controller.isAnimating) {
      late final AnimationStatusListener listener;
      listener = (AnimationStatus status) {
        if (status.isAnimating) return;
        controller.removeStatusListener(listener);
        if (navigator.mounted) navigator.didStopUserGesture();
      };
      controller.addStatusListener(listener);
    } else {
      navigator.didStopUserGesture();
    }
  }

  void _abandonGesture() {
    if (!_gestureActive) return;
    _gestureActive = false;
    final NavigatorState? navigator = _gestureNavigator;
    _gestureNavigator = null;
    if (navigator != null) _releaseGestureFlag(navigator);
  }

  /// Ends the navigator's gesture state after the current frame; doing it
  /// now could notify listeners in the middle of a build.
  static void _releaseGestureFlag(NavigatorState navigator) {
    SchedulerBinding.instance
      ..addPostFrameCallback((_) {
        if (navigator.mounted && navigator.userGestureInProgress) {
          navigator.didStopUserGesture();
        }
      })
      ..ensureVisualUpdate();
  }

  // ---------------------------------------------------------- predictive back

  @override
  bool get acceptsPredictiveBack =>
      transition.predictiveBack && _canStartGesture();

  @override
  int get navigatorDepth {
    final BuildContext? context = navigator?.context;
    return context is Element ? context.depth : 0;
  }

  @override
  void handleStartBackGesture({double progress = 0.0}) {
    _startGesture();
    controller!.value = progress;
  }

  @override
  void handleUpdateBackGestureProgress({required double progress}) {
    if (!_gestureActive || !isCurrent) return;
    controller!.value = progress;
  }

  // Not super: Flutter's version restarts the pop from fully shown, which
  // makes non-Material transitions jump back before leaving.
  @override
  void handleCommitBackGesture() {
    if (_gestureActive) _finishGesture(pop: true);
  }

  @override
  void handleCancelBackGesture() {
    if (_gestureActive) _finishGesture(pop: false);
  }

  // --------------------------------------------------------------- lifecycle

  @override
  void install() {
    super.install();
    PredictiveBackArbiter.instance.register(this);
  }

  @override
  void dispose() {
    if (_activeCoverers.remove(this)) _coverersChanged.value++;
    _abandonGesture();
    PredictiveBackArbiter.instance.unregister(this);
    _curved?.dispose();
    super.dispose();
  }
}

/// Follows [curved] normally, and [raw] while [linear] says a gesture is in
/// control.
class _GestureAwareAnimation extends Animation<double>
    with AnimationWithParentMixin<double> {
  _GestureAwareAnimation(this.parent, this._curved, this._linear);

  @override
  final Animation<double> parent;
  final Animation<double> _curved;
  final bool Function() _linear;

  @override
  double get value => _linear() ? parent.value : _curved.value;
}

/// A [PageRoute] for `Navigator.push` that runs a [RouteTransition].
///
/// ```dart
/// Navigator.of(context).push(
///   TransitionPageRoute(
///     transition: RouteTransitions.parallax(),
///     builder: (context) => const DetailScreen(),
///   ),
/// );
/// ```
class TransitionPageRoute<T> extends PageRoute<T> with RouteTransitionMixin<T> {
  /// Creates a route.
  TransitionPageRoute({
    required this.builder,
    this.transition = const RouteTransition(),
    super.settings,
    super.requestFocus,
    this.maintainState = true,
    super.fullscreenDialog,
    super.allowSnapshotting,
    super.barrierDismissible,
    this.opaque = true,
    this.barrierColor,
    this.barrierLabel,
  });

  /// Builds the page.
  final WidgetBuilder builder;

  @override
  final RouteTransition transition;

  @override
  final bool maintainState;

  @override
  final bool opaque;

  @override
  final Color? barrierColor;

  @override
  final String? barrierLabel;

  @override
  Widget buildContent(BuildContext context) => builder(context);

  @override
  String get debugLabel => '${super.debugLabel}(${settings.name})';
}

/// A [Page] that runs a [RouteTransition], for the Pages API and routers
/// built on it, such as go_router's `pageBuilder`.
///
/// ```dart
/// GoRoute(
///   path: '/detail',
///   pageBuilder: (context, state) => TransitionPage(
///     key: state.pageKey,
///     transition: RouteTransitions.sharedAxis(SharedAxis.x),
///     child: const DetailScreen(),
///   ),
/// )
/// ```
class TransitionPage<T> extends Page<T> {
  /// Creates a page.
  const TransitionPage({
    required this.child,
    this.transition = const RouteTransition(),
    this.maintainState = true,
    this.fullscreenDialog = false,
    this.allowSnapshotting = true,
    this.opaque = true,
    this.barrierDismissible = false,
    this.barrierColor,
    this.barrierLabel,
    super.key,
    super.name,
    super.arguments,
    super.restorationId,
    super.canPop,
    super.onPopInvoked,
  });

  /// The page content.
  final Widget child;

  /// The transition that drives the page.
  final RouteTransition transition;

  /// See [ModalRoute.maintainState].
  final bool maintainState;

  /// See [PageRoute.fullscreenDialog].
  final bool fullscreenDialog;

  /// See [TransitionRoute.allowSnapshotting].
  final bool allowSnapshotting;

  /// See [TransitionRoute.opaque].
  final bool opaque;

  /// See [ModalRoute.barrierDismissible].
  final bool barrierDismissible;

  /// See [ModalRoute.barrierColor].
  final Color? barrierColor;

  /// See [ModalRoute.barrierLabel].
  final String? barrierLabel;

  @override
  Route<T> createRoute(BuildContext context) => _PageBasedTransitionRoute<T>(
    page: this,
    allowSnapshotting: allowSnapshotting,
  );
}

class _PageBasedTransitionRoute<T> extends PageRoute<T>
    with RouteTransitionMixin<T> {
  _PageBasedTransitionRoute({
    required TransitionPage<T> page,
    super.allowSnapshotting,
  }) : super(settings: page);

  TransitionPage<T> get _page => settings as TransitionPage<T>;

  @override
  RouteTransition get transition => _page.transition;

  @override
  Widget buildContent(BuildContext context) => _page.child;

  @override
  bool get maintainState => _page.maintainState;

  @override
  bool get fullscreenDialog => _page.fullscreenDialog;

  @override
  bool get opaque => _page.opaque;

  @override
  bool get barrierDismissible => _page.barrierDismissible;

  @override
  Color? get barrierColor => _page.barrierColor;

  @override
  String? get barrierLabel => _page.barrierLabel;

  @override
  String get debugLabel => '${super.debugLabel}(${_page.name})';
}
