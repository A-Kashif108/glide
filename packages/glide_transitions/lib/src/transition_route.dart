import 'dart:async';
import 'dart:ui' show ImageFilter;

import 'package:flutter/foundation.dart';
import 'package:flutter/physics.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/widgets.dart';

import 'back_gesture.dart';
import 'first_frame.dart';
import 'monitor.dart';
import 'predictive_back.dart';
import 'presentation.dart';
import 'presets.dart';
import 'route_activity.dart';
import 'route_transition.dart';
import 'shared_element.dart';

/// Fling speed, in page fractions per second, above which releasing a back
/// gesture follows the fling direction instead of the 50% threshold.
const double _minFlingVelocity = 1;

/// Turns a [PageRoute] into one driven by a [RouteTransition] and shown
/// with a [RoutePresentation].
///
/// Handles both halves of the transition, timing (curve or spring),
/// finger gestures, Android predictive back, reduced motion, and reporting
/// to [NavigationMonitor].
mixin RouteTransitionMixin<T> on PageRoute<T>
    implements PredictiveBackClient, MonitoredRoute {
  /// The transition that drives this route.
  RouteTransition get transition;

  /// How the route is shown: a page, a sheet, a dialog... Defaults to a
  /// full page.
  RoutePresentation get presentation => const PagePresentation();

  /// Builds the page content.
  Widget buildContent(BuildContext context);

  // ---------------------------------------------------------------- timing

  @override
  Duration get transitionDuration => transition.duration;

  // A slow start (building and first painting the page) doesn't eat into
  // the motion; see RouteTransition.skipSlowFirstFrame.
  @override
  AnimationController createAnimationController() => CatchUpAnimationController(
    duration: transitionDuration,
    reverseDuration: reverseTransitionDuration,
    debugLabel: debugLabel,
    vsync: navigator!,
  );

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
    // Snap: a spring stops within a tolerance of its target, which would
    // leave the page a fraction of a pixel off its resting place.
    return SpringSimulation(
      spring,
      controller!.value,
      forward ? 1 : 0,
      velocity,
      snapToEnd: true,
    );
  }

  CurvedAnimation? _curved;
  Animation<double>? _progress;

  /// This route's animation with the transition's curve applied, except
  /// while a gesture is driving it (and while it settles after the finger
  /// lets go), when it tracks the finger linearly.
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
        () => _gestureActive || _settlingFromGesture,
      );
    }();
  }

  // ----------------------------------------------------------------- visuals

  RouteTransition _visuals(BuildContext context, [RouteTransition? of]) {
    final RouteTransition source = of ?? transition;
    final bool reduce = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    if (!reduce) return source;
    return source.reducedMotion ?? RouteTransitions.reducedMotionFallback;
  }

  /// What decides how the page underneath moves: this route's transition
  /// when it covers the whole page, otherwise its presentation. On a sheet,
  /// dialog, side panel or popover, the transition shapes the surface, but
  /// the page stays visible around it: it should stay still (or shrink back
  /// for a stacked sheet), not be dimmed a second time over the barrier or
  /// have its elements pushed away for as long as the surface is open.
  RouteTransition get _underneath =>
      presentation.opaque ? transition : presentation.transition;

  /// How `TransitionReaction` elements on the page underneath move while
  /// this route covers it. See [_underneath].
  ReactionField? get coveringReaction {
    final ReactionField? reaction = _underneath.reaction;
    if (reaction != null) return reaction;
    // A sheet or dialog growing out of a widget (a container transform):
    // the page stays still, but that widget hides while it is covered, or
    // it would show twice.
    if (!presentation.opaque && transition.coversOrigin) {
      return const ReactionField.hideOrigin();
    }
    return null;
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

  RouteTransitionMixin<dynamic>? _next;

  void _trackNext(Route<dynamic>? next) {
    _next = next is RouteTransitionMixin<dynamic> ? next : null;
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
    _updateActivity();
  }

  @override
  void didPopNext(Route<dynamic> nextRoute) {
    _trackNext(nextRoute);
    super.didPopNext(nextRoute);
    _updateActivity();
  }

  /// Hands this route's exit half to the route underneath, whatever kind of
  /// route that is. Null when there is no exit half, so Material and
  /// Cupertino routes keep their own behaviour.
  @override
  DelegatedTransitionBuilder? get delegatedTransition =>
      _underneath.exit == null ? null : _delegatedExit;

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
    final PageAnimationBuilder? exit = _visuals(context, _underneath).exit;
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
    final Widget content = buildContent(context);
    _content ??= content;
    return RouteActivityHost(
      activity: _activity,
      child: Semantics(
        scopesRoute: true,
        explicitChildNodes: true,
        child: content,
      ),
    );
  }

  @override
  Widget buildTransitions(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    final RoutePresentation presentation = this.presentation;
    // The transition and gestures act on the presented surface (the whole
    // page, or a sheet, dialog...), which the layout then places.
    Widget result = BackGestureDetector(
      gestures: _gestures,
      callbacks: BackGestureCallbacks(
        canStart: _canStartGesture,
        onStart: () => _startGesture(TransitionDriver.gesture),
        onUpdate: _updateGesture,
        onEnd: _endGesture,
        onAbandon: _abandonGesture,
      ),
      child: presentation.buildSurface(context, child),
    );
    final PageAnimationBuilder? enter = _visuals(context).enter;
    if (enter != null) result = enter(context, progress, result);
    result = presentation.buildLayout(context, result);

    final RouteTransitionMixin<dynamic>? next = _nextWithOwnExit;
    if (next != null && !secondaryAnimation.isDismissed) {
      result = next.buildExit(context, result);
    }
    return result;
  }

  List<BackGesture> get _gestures =>
      transition.gestures ??
      presentation.gestures ??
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
      !_popped &&
      !offstage &&
      _popAllowed &&
      !(navigator?.userGestureInProgress ?? true);

  /// Flutter's [popGestureEnabled] without its "not while animating" rule:
  /// a finger may catch the page mid-push (or while it settles back), as
  /// on iOS, and carries on from where the page is.
  bool get _popAllowed =>
      !isFirst &&
      !willHandlePopInternally &&
      popDisposition != RoutePopDisposition.doNotPop;

  /// Whether a finger (or the system back gesture) is holding this page.
  ValueListenable<bool> get gestureHeld => _held;
  final ValueNotifier<bool> _held = ValueNotifier<bool>(false);

  /// True after a gesture is released while the page settles: it keeps
  /// following the clock linearly, without jumping to its curve.
  bool _settlingFromGesture = false;

  /// The page's position when the gesture caught it (1 when at rest), which
  /// the system back gesture's progress scales.
  double _gestureBase = 1;

  void _startGesture(TransitionDriver driver) {
    final AnimationController controller = this.controller!;
    // Caught mid-flight: continue from what is on screen (the curved
    // value), now tracking the finger linearly.
    final double shown = progress.value;
    if (controller.isAnimating) controller.stop();
    _settlingFromGesture = false;
    _gestureActive = true;
    _held.value = true;
    controller.value = shown;
    _gestureBase = shown;
    _updateActivity();
    _gestureNavigator = navigator!..didStartUserGesture();
    _startRun(forward: false, driver: driver);
    SharedFlights.start(this, arriving: false);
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
    _updateActivity();
    _held.value = false;
    final NavigatorState? navigator = _gestureNavigator;
    _gestureNavigator = null;
    if (navigator == null) return;
    if (!isActive) {
      _endRun(completed: false);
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
            snapToEnd: true,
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
      _popCause = _run?.driver == TransitionDriver.predictiveBack
          ? PopCause.predictiveBack
          : PopCause.swipe;
      // Starts the reverse from the current value: a spring via
      // createSimulation, otherwise reverseTransitionDuration scaled by the
      // remaining distance.
      navigator.pop();
    }

    // Let the rest of the app take input at once: the navigator's gesture
    // flag makes every page in it ignore pointers. The page keeps
    // following the clock linearly until it settles.
    if (controller.isAnimating) {
      _settlingFromGesture = true;
      late final AnimationStatusListener listener;
      listener = (AnimationStatus status) {
        if (status.isAnimating) return;
        controller.removeStatusListener(listener);
        _settlingFromGesture = false;
      };
      controller.addStatusListener(listener);
    } else {
      // Already at rest, so no status change will end the run.
      _monitorStatus(controller.status);
    }
    navigator.didStopUserGesture();
  }

  void _abandonGesture() {
    if (!_gestureActive) return;
    _gestureActive = false;
    _held.value = false;
    _updateActivity();
    _endRun(completed: false);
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
      transition.predictiveBack &&
      _canStartGesture() &&
      _onScreen &&
      !_coveredOutside;

  /// True when a route in an outer navigator covers this route's navigator:
  /// a sheet or dialog opened above the tabs while this page is on top of
  /// its tab. Back belongs to that sheet or dialog then, not to this page,
  /// even though this page is the top of its own (deeper) navigator.
  bool get _coveredOutside {
    NavigatorState? nav = navigator;
    while (nav != null && nav.mounted) {
      final ModalRoute<Object?>? host = ModalRoute.of(nav.context);
      if (host == null) return false;
      if (!host.isCurrent) return true;
      nav = host.navigator;
    }
    return false;
  }

  /// False inside a hidden tab: tab shells keep hidden tabs' navigators
  /// alive but switch their tickers off. Without this, the system back
  /// gesture could close a page in a tab the user can't see.
  bool get _onScreen {
    final BuildContext? context = subtreeContext;
    if (context == null || !context.mounted) return false;
    // Deprecated after Flutter 3.35 (see RouteActivityHost).
    // ignore: deprecated_member_use
    return TickerMode.getNotifier(context).value && !RouteCovered.peek(context);
  }

  @override
  int get navigatorDepth {
    final BuildContext? context = navigator?.context;
    return context is Element ? context.depth : 0;
  }

  @override
  void handleStartBackGesture({double progress = 0.0}) {
    _startGesture(TransitionDriver.predictiveBack);
    // [progress] runs from 1 (shown) towards 0: scaled from where the
    // gesture caught the page, so a page caught mid-push doesn't jump.
    controller!.value = _gestureBase * progress;
  }

  @override
  void handleUpdateBackGestureProgress({required double progress}) {
    if (!_gestureActive || !isCurrent) return;
    controller!.value = _gestureBase * progress;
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

  // ---------------------------------------------------------------- activity

  final ValueNotifier<RouteActivity> _activity = ValueNotifier<RouteActivity>(
    RouteActivity.entering,
  );

  /// Where this route's page is in its life on screen; its page reads it
  /// with `RouteActivity.of` / `RouteActivity.listenableOf`.
  ValueListenable<RouteActivity> get activity => _activity;

  void _activityStatus(AnimationStatus _) => _updateActivity();

  void _updateActivity() {
    if (_disposed) return;
    _activity.value = _computeActivity();
  }

  RouteActivity _computeActivity() {
    if (_popped || !isActive) return RouteActivity.leaving;
    final RouteTransitionMixin<dynamic>? next = _next;
    // A held route on top is invisible: this page is still the one in use.
    final bool underHeld = next != null && next._holding && next.isActive;
    if (underHeld) {
      // Flutter shows a hidden route's animation as complete, so the
      // secondary animation can't tell us anything here.
      return controller!.isCompleted
          ? RouteActivity.active
          : RouteActivity.entering;
    }
    if (!isCurrent) return RouteActivity.covered;
    // A finger holding the page: still the one in use until it lets go.
    if (_gestureActive) return RouteActivity.active;
    // The controller, not `animation`: that proxy reads as completed while
    // the route is offstage for its measuring frame.
    if (!controller!.isCompleted) return RouteActivity.entering;
    // Being uncovered as the route above leaves.
    if (!(secondaryAnimation?.isDismissed ?? true)) {
      return RouteActivity.entering;
    }
    return RouteActivity.active;
  }

  bool _disposed = false;

  // ----------------------------------------------------------------- holding

  /// See [TransitionPage.hold]. Null: never held.
  ValueListenable<bool>? get hold => null;

  bool _holding = false;
  bool _shownOnce = false;

  /// Whether the route is built but held hidden, waiting to start.
  bool get isHeld => _holding;

  // A held route is offstage: built and laid out, not painted or hit
  // tested. Others (a HeroController) setting offstage false wait for the
  // hold to end.
  @override
  set offstage(bool value) => super.offstage = value || _holding;

  // A held route mustn't take focus from the page still in use.
  @override
  bool get requestFocus => !_holding && super.requestFocus;

  void _startHold() {
    _holding = true;
    offstage = true;
    hold!.addListener(_holdChanged);
  }

  void _holdChanged() {
    if (hold?.value ?? false) return;
    hold?.removeListener(_holdChanged);
    if (!_holding || _disposed || !isActive) return;
    _holding = false;
    // Offstage, it was already built and laid out: the transition starts
    // from the next frame without building the page.
    offstage = false;
    _shownOnce = true;
    _report(NavigationAction.push);
    _startRun(forward: true, driver: _timedDriver);
    if (SharedFlights.anyElements) SharedFlights.start(this, arriving: true);
    controller!.forward();
    _updateActivity();
    final Route<dynamic>? below = _below;
    if (below is RouteTransitionMixin<dynamic>) below._updateActivity();
  }

  // --------------------------------------------------------- staying built

  bool? _keepBuilt;

  /// Whether this route's page stays built while something covers it,
  /// overriding [maintainState]; null (the default) uses the route's own
  /// setting.
  ///
  /// A router sets it to false to release pages deep in a stack (their
  /// widgets go, their scroll positions stay in the route's page storage)
  /// and back to null before they are about to show again. A released
  /// page is built again when it becomes visible.
  bool? get keepBuilt => _keepBuilt;
  set keepBuilt(bool? value) {
    if (value == _keepBuilt) return;
    _keepBuilt = value;
    if (!_disposed && isActive) changedInternalState();
  }

  @override
  void changedInternalState() {
    super.changedInternalState();
    _updateActivity();
  }

  // --------------------------------------------------------------- lifecycle

  @override
  void install() {
    super.install();
    PredictiveBackArbiter.instance.register(this);
    // The controller, not `animation`: that is a proxy which reads as
    // completed while the route is offstage for its measuring frame.
    controller!.addStatusListener(_monitorStatus);
    controller!.addStatusListener(_activityStatus);
    secondaryAnimation!.addStatusListener(_activityStatus);
    // Now, while the navigator is surely active: a route removed later may
    // go with its navigator, when looking it up is no longer allowed. One
    // cached lookup per navigator.
    _monitorNavigator = MonitorHooks.navigatorInfo(navigator);
  }

  /// The route this one covers (the page underneath), once known.
  Route<dynamic>? get coveredRoute => _below;

  @override
  TickerFuture didPush() {
    if (hold?.value ?? false) {
      _startHold();
      final TickerFuture pushed = super.didPush();
      // Still at the start until the hold ends.
      controller!.stop();
      _updateActivity();
      return pushed;
    }
    _shownOnce = true;
    if (SharedFlights.anyElements) {
      // Lay the new page out once, unseen, at full progress, so shared
      // elements know where they land; fly from the next frame. A
      // navigator with a HeroController already does this for every push
      // (and would undo ours: it decides from whether the animation reads
      // 0, and going offstage makes it read 1), so only do it without one.
      final NavigatorState? navigator = this.navigator;
      final bool heroes =
          navigator != null &&
          HeroControllerScope.maybeOf(navigator.context) != null;
      if (!heroes && animation!.value == 0) offstage = true;
      SchedulerBinding.instance.addPostFrameCallback((_) {
        if (!isActive) return;
        offstage = false;
        SharedFlights.start(this, arriving: true);
      });
    }
    _report(NavigationAction.push);
    _startRun(forward: true, driver: _timedDriver);
    final TickerFuture pushed = super.didPush();
    _updateActivity();
    return pushed;
  }

  @override
  void didAdd() {
    _shownOnce = true;
    _report(NavigationAction.add);
    super.didAdd();
    _updateActivity();
  }

  @override
  void didReplace(Route<dynamic>? oldRoute) {
    _report(NavigationAction.replace, other: oldRoute);
    super.didReplace(oldRoute);
  }

  @override
  bool didPop(T? result) {
    // A drawer or persistent sheet inside the page closes first; the route
    // itself stays.
    if (willHandlePopInternally) return super.didPop(result);
    if (_holding) {
      // A prefetch dropped before it was ever shown: nothing to report or
      // animate.
      _popped = true;
      final bool popped = super.didPop(result);
      _updateActivity();
      return popped;
    }
    final PopCause cause =
        _popCause ?? (_barrierTouched ? PopCause.barrier : PopCause.code);
    _popCause = null;
    _popped = true;
    _report(NavigationAction.pop, cause: cause);
    // A released gesture carries on with its own run.
    final TransitionRun? run = _run;
    if (run == null || run.forward) {
      _startRun(forward: false, driver: _timedDriver);
    }
    SharedFlights.start(this, arriving: false);
    final bool popped = super.didPop(result);
    _updateActivity();
    return popped;
  }

  /// Tells barrier taps apart from other pops.
  @override
  Widget buildModalBarrier() => Listener(
    behavior: HitTestBehavior.translucent,
    onPointerDown: (_) => _barrierTouched = true,
    // The barrier asks the navigator to maybe pop, which pops a few
    // microtasks later (after `willPop`): forget the tap only after that.
    onPointerUp: (_) => Timer.run(() => _barrierTouched = false),
    onPointerCancel: (_) => _barrierTouched = false,
    child: _blurBarrier(super.buildModalBarrier()),
  );

  /// The presentation's [RoutePresentation.barrierBlur], growing with the
  /// route's progress (Flutter's barrier filter would snap on at once).
  Widget _blurBarrier(Widget barrier) {
    final double sigma = presentation.barrierBlur;
    if (sigma <= 0) return barrier;
    return AnimatedBuilder(
      animation: progress,
      child: barrier,
      builder: (context, barrier) {
        final double t = progress.value.clamp(0.0, 1.0);
        if (t <= 0.001) return barrier!;
        return BackdropFilter(
          filter: ImageFilter.blur(sigmaX: sigma * t, sigmaY: sigma * t),
          child: barrier,
        );
      },
    );
  }

  @override
  void dispose() {
    _disposed = true;
    _activity.dispose();
    SharedFlights.routeGone(this);
    hold?.removeListener(_holdChanged);
    if (!_popped && _shownOnce) _report(NavigationAction.remove);
    _endRun(completed: false);
    if (_activeCoverers.remove(this)) _coverersChanged.value++;
    _abandonGesture();
    PredictiveBackArbiter.instance.unregister(this);
    _curved?.dispose();
    _held.dispose();
    super.dispose();
  }

  // ------------------------------------------------------------ monitoring

  NavigatorInfo? _monitorNavigator;
  Widget? _content;

  /// The page's widget type for navigation events: what the content says
  /// it shows, when it is a wrapper ([MonitorDescribed]).
  String? get _widgetType => switch (_content) {
    null => null,
    final MonitorDescribed described => described.monitorWidget,
    final Widget content => content.runtimeType.toString(),
  };
  TransitionRun? _run;
  PopCause? _popCause;
  bool _barrierTouched = false;
  bool _popped = false;

  TransitionDriver get _timedDriver => transition.spring != null
      ? TransitionDriver.spring
      : TransitionDriver.curve;

  @override
  RouteInfo describeForMonitor() => RouteInfo(
    id: MonitorHooks.idOf(this),
    name: settings.name,
    widget: _widgetType,
    kind: presentation.kind,
    transition: transition.label,
    navigator: _monitorNavigator ??= MonitorHooks.navigatorInfo(navigator),
  );

  void _report(
    NavigationAction action, {
    Route<dynamic>? other,
    PopCause? cause,
  }) {
    if (!MonitorHooks.enabled) return;
    // Captured now: the route may have left its navigator by the time the
    // event is built.
    _monitorNavigator ??= MonitorHooks.navigatorInfo(navigator);
    MonitorHooks.emit(
      (time) => RouteChanged(
        time: time,
        route: describeForMonitor(),
        action: action,
        other: MonitorHooks.infoOf(
          other ?? (action == NavigationAction.remove ? null : _below),
        ),
        cause: cause,
      ),
    );
  }

  void _startRun({required bool forward, required TransitionDriver driver}) {
    if (!MonitorHooks.enabled) return;
    _endRun(completed: false); // interrupted
    _monitorNavigator ??= MonitorHooks.navigatorInfo(navigator);
    final TransitionRun run = _run = MonitorHooks.startRun(
      forward: forward,
      driver: driver,
      label: settings.name ?? _widgetType ?? presentation.kind,
    );
    MonitorHooks.emit(
      (time) => TransitionStarted(
        time: time,
        route: describeForMonitor(),
        forward: run.forward,
        driver: run.driver,
      ),
    );
  }

  void _endRun({required bool completed}) {
    final TransitionRun? run = _run;
    if (run == null) return;
    _run = null;
    run.end(completed: completed, info: describeForMonitor);
  }

  void _monitorStatus(AnimationStatus status) {
    final TransitionRun? run = _run;
    // While a finger holds the page, reaching either end isn't the end.
    if (run == null || _gestureActive) return;
    if (status == AnimationStatus.completed) {
      _endRun(completed: run.forward);
    } else if (status == AnimationStatus.dismissed) {
      _endRun(completed: !run.forward);
    }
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

/// A [PageRoute] for `Navigator.push` that runs a [RouteTransition] and
/// shows its content with a [RoutePresentation]: as a page by default, or
/// as a sheet, dialog, side panel, popover or full-screen cover.
///
/// ```dart
/// Navigator.of(context).push(
///   TransitionPageRoute(
///     transition: RouteTransitions.parallax(),
///     builder: (context) => const DetailScreen(),
///   ),
/// );
///
/// final String? choice = await Navigator.of(context).push(
///   TransitionPageRoute<String>(
///     presentation: const SheetPresentation(),
///     builder: (context) => const SortOptions(),
///   ),
/// );
/// ```
class TransitionPageRoute<T> extends PageRoute<T> with RouteTransitionMixin<T> {
  /// Creates a route. [transition], [opaque] and the barrier settings
  /// default to [presentation]'s.
  TransitionPageRoute({
    required this.builder,
    RouteTransition? transition,
    this.presentation = const PagePresentation(),
    super.settings,
    super.requestFocus,
    bool maintainState = true,
    super.fullscreenDialog,
    super.allowSnapshotting,
    bool? barrierDismissible,
    bool? opaque,
    Color? barrierColor,
    String? barrierLabel,
  }) : _maintainState = maintainState,
       _transition = transition,
       _barrierDismissible = barrierDismissible,
       _opaque = opaque,
       _barrierColor = barrierColor,
       _barrierLabel = barrierLabel;

  /// Builds the content.
  final WidgetBuilder builder;

  final RouteTransition? _transition;
  final bool? _barrierDismissible;
  final bool? _opaque;
  final Color? _barrierColor;
  final String? _barrierLabel;

  // Read on every frame: build the presentation's default once.
  @override
  late final RouteTransition transition =
      _transition ?? presentation.transition;

  @override
  final RoutePresentation presentation;

  final bool _maintainState;

  /// Whether the page stays built while covered: [keepBuilt] if a router
  /// set it, otherwise as constructed.
  @override
  bool get maintainState => keepBuilt ?? _maintainState;

  @override
  bool get opaque => _opaque ?? presentation.opaque;

  @override
  bool get barrierDismissible =>
      _barrierDismissible ?? presentation.barrierDismissible;

  @override
  Color? get barrierColor => _barrierColor ?? presentation.barrierColor;

  @override
  String? get barrierLabel => _barrierLabel ?? presentation.barrierLabel;

  @override
  Widget buildContent(BuildContext context) => builder(context);

  @override
  String get debugLabel => '${super.debugLabel}(${settings.name})';
}

/// A [Page] that runs a [RouteTransition] and shows its content with a
/// [RoutePresentation], for the Pages API and routers built on it, such as
/// go_router's `pageBuilder`. Sheets and dialogs declared this way are part
/// of the route stack: deep links can open them and the back button closes
/// them.
///
/// ```dart
/// GoRoute(
///   path: '/detail',
///   pageBuilder: (context, state) => TransitionPage(
///     key: state.pageKey,
///     name: state.uri.path,
///     transition: RouteTransitions.sharedAxis(SharedAxis.horizontal),
///     child: const DetailScreen(),
///   ),
/// )
/// ```
class TransitionPage<T> extends Page<T> {
  /// Creates a page. [transition], [opaque] and the barrier settings
  /// default to [presentation]'s.
  const TransitionPage({
    required this.child,
    this.transition,
    this.presentation = const PagePresentation(),
    this.maintainState = true,
    this.fullscreenDialog = false,
    this.allowSnapshotting = true,
    this.opaque,
    this.barrierDismissible,
    this.barrierColor,
    this.barrierLabel,
    this.hold,
    super.key,
    super.name,
    super.arguments,
    super.restorationId,
    super.canPop,
    super.onPopInvoked,
  });

  /// The content.
  final Widget child;

  /// While true at its push, the route is built and laid out but stays
  /// hidden and still at the start of its transition; it starts when this
  /// turns false. Routers use it to build a page while the finger is still
  /// down, so the push's first frame doesn't have to.
  final ValueListenable<bool>? hold;

  /// The transition that drives the page. Defaults to [presentation]'s.
  final RouteTransition? transition;

  /// How the page is shown.
  final RoutePresentation presentation;

  /// See [ModalRoute.maintainState].
  final bool maintainState;

  /// See [PageRoute.fullscreenDialog].
  final bool fullscreenDialog;

  /// See [TransitionRoute.allowSnapshotting].
  final bool allowSnapshotting;

  /// See [TransitionRoute.opaque]. Defaults to [presentation]'s.
  final bool? opaque;

  /// See [ModalRoute.barrierDismissible]. Defaults to [presentation]'s.
  final bool? barrierDismissible;

  /// See [ModalRoute.barrierColor]. Defaults to [presentation]'s.
  final Color? barrierColor;

  /// See [ModalRoute.barrierLabel]. Defaults to [presentation]'s.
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

  RoutePresentation? _defaultFor;
  RouteTransition? _default;

  // Read on every frame: build the presentation's default once per
  // presentation (a router can update the page).
  @override
  RouteTransition get transition {
    final TransitionPage<T> page = _page;
    final RouteTransition? own = page.transition;
    if (own != null) return own;
    if (!identical(_defaultFor, page.presentation)) {
      _defaultFor = page.presentation;
      _default = page.presentation.transition;
    }
    return _default!;
  }

  @override
  RoutePresentation get presentation => _page.presentation;

  @override
  Widget buildContent(BuildContext context) => _page.child;

  @override
  bool get maintainState => keepBuilt ?? _page.maintainState;

  @override
  ValueListenable<bool>? get hold => _page.hold;

  @override
  bool get fullscreenDialog => _page.fullscreenDialog;

  @override
  bool get opaque => _page.opaque ?? _page.presentation.opaque;

  @override
  bool get barrierDismissible =>
      _page.barrierDismissible ?? _page.presentation.barrierDismissible;

  @override
  Color? get barrierColor =>
      _page.barrierColor ?? _page.presentation.barrierColor;

  @override
  String? get barrierLabel =>
      _page.barrierLabel ?? _page.presentation.barrierLabel;

  @override
  String get debugLabel => '${super.debugLabel}(${_page.name})';
}
