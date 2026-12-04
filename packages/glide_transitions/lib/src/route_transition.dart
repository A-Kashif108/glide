import 'dart:math' as math;

import 'package:flutter/widgets.dart';

import 'back_gesture.dart';

/// Builds one half of a [RouteTransition] around [child].
///
/// [animation] runs from 0 to 1. For [RouteTransition.enter] it is the
/// incoming page arriving. For [RouteTransition.exit] it is the outgoing page
/// being covered. Both run backwards on pop.
///
/// Builders run on every animation frame, so they must be cheap and must not
/// create objects that need disposing (such as [CurvedAnimation]). Use
/// [Animation.drive] for derived animations.
typedef PageAnimationBuilder =
    Widget Function(
      BuildContext context,
      Animation<double> animation,
      Widget child,
    );

/// A screen edge, resolved against the ambient [Directionality] so
/// [start] and [end] mirror in right-to-left layouts.
enum TransitionEdge {
  /// Left in LTR, right in RTL.
  start,

  /// Right in LTR, left in RTL.
  end,

  /// The top edge.
  top,

  /// The bottom edge.
  bottom;

  /// The unit offset pointing from the centre towards this edge.
  Offset toOffset(TextDirection direction) {
    final double horizontal = direction == TextDirection.ltr ? 1 : -1;
    return switch (this) {
      TransitionEdge.start => Offset(-horizontal, 0),
      TransitionEdge.end => Offset(horizontal, 0),
      TransitionEdge.top => const Offset(0, -1),
      TransitionEdge.bottom => const Offset(0, 1),
    };
  }

  /// The edge on the other side of the screen.
  TransitionEdge get opposite => switch (this) {
    TransitionEdge.start => TransitionEdge.end,
    TransitionEdge.end => TransitionEdge.start,
    TransitionEdge.top => TransitionEdge.bottom,
    TransitionEdge.bottom => TransitionEdge.top,
  };

  /// Whether this edge is on the horizontal axis.
  bool get isHorizontal =>
      this == TransitionEdge.start || this == TransitionEdge.end;
}

/// How a navigation between two pages looks and moves.
///
/// A transition has two visual halves: [enter] for the incoming page and
/// [exit] for the page it covers. Timing comes from [duration] and [curve],
/// or from [spring]. [gestures] and [predictiveBack] decide how the user can
/// drive it with a finger or the system back gesture.
///
/// Combine transitions with `+`; see [operator +].
@immutable
class RouteTransition {
  /// Creates a transition from raw builders.
  const RouteTransition({
    this.enter,
    this.exit,
    this.duration = defaultDuration,
    this.reverseDuration,
    this.curve = defaultCurve,
    this.reverseCurve,
    this.spring,
    this.gestures,
    this.predictiveBack = true,
    this.reducedMotion,
    this.origin,
    this.reaction,
    this.label,
    this.coversOrigin = false,
  });

  /// The duration used when none is given.
  static const Duration defaultDuration = Duration(milliseconds: 300);

  /// The curve used when none is given.
  static const Curve defaultCurve = Curves.fastEaseInToSlowEaseOut;

  /// Whether a slow first frame is kept out of the animation's clock.
  ///
  /// A push's first frame builds the new page, at progress 0. On a heavy
  /// page it can take several frame periods, and the animation would then
  /// jump ahead by that much on the next frame, so the page appears already
  /// part-way in. With this on (the default), when that first frame took
  /// longer than one and a half frame periods, the animation carries on
  /// from where it
  /// was instead: it starts slightly later, but from the beginning. Only
  /// real slowness counts (the time the frame's work took), so a test's
  /// `pump(duration)` behaves as usual.
  ///
  /// App-wide; turn it off only to compare.
  static bool skipSlowFirstFrame = true;

  /// How the incoming page appears. Null leaves it untouched.
  final PageAnimationBuilder? enter;

  /// How the page underneath leaves. Null leaves it untouched.
  ///
  /// This also applies when the page underneath was pushed with a different
  /// route type, such as a `MaterialPageRoute`.
  final PageAnimationBuilder? exit;

  /// Push duration. Ignored when [spring] is set.
  final Duration duration;

  /// Pop duration. Defaults to [duration]. Ignored when [spring] is set.
  final Duration? reverseDuration;

  /// Push easing. Ignored when [spring] is set.
  final Curve curve;

  /// Pop easing. Defaults to [curve].
  final Curve? reverseCurve;

  /// Physics-based timing. When set, the transition runs as a spring
  /// simulation and inherits the finger's velocity when a gesture is released.
  final SpringDescription? spring;

  /// Gestures that drive this transition interactively.
  ///
  /// Null uses the platform default: an edge swipe on iOS and macOS, nothing
  /// elsewhere (Android uses [predictiveBack]). An empty list disables them.
  final List<BackGesture>? gestures;

  /// Whether Android's predictive back gesture drives this transition.
  final bool predictiveBack;

  /// The visuals to use when the platform asks for reduced motion.
  ///
  /// Defaults to a plain cross-fade. Only [enter] and [exit] are taken from
  /// it; timing and gestures stay the same.
  final RouteTransition? reducedMotion;

  /// Where the transition comes from, in global coordinates: usually the
  /// tapped widget (see `TransitionOrigin.of`).
  ///
  /// Reveal presets grow out of it, and `TransitionReaction` widgets on the
  /// page underneath ripple away from it.
  final Rect? origin;

  /// How `TransitionReaction` elements on the page underneath move while
  /// this transition covers it. Null leaves them still.
  final ReactionField? reaction;

  /// Whether [enter] draws over [origin] even when the route is a sheet,
  /// dialog or other surface (a container transform grows out of the
  /// tapped widget). Then that widget hides while covered, though nothing
  /// else on the page underneath reacts.
  final bool coversOrigin;

  /// A short name for navigation events and logs, such as `blob`. Presets
  /// set it; `+` joins both sides' names.
  final String? label;

  /// Runs both transitions at once. The left side wraps the right side, so
  /// `a + b` applies `b` to the page first, then `a`.
  ///
  /// Timing, gestures and fallbacks come from the left side.
  RouteTransition operator +(RouteTransition other) => copyWith(
    enter: _chain(enter, other.enter),
    exit: _chain(exit, other.exit),
    label: label == null || other.label == null
        ? label ?? other.label
        : '$label + ${other.label}',
  );

  /// A copy with different timing.
  RouteTransition withTiming({
    Duration? duration,
    Duration? reverseDuration,
    Curve? curve,
    Curve? reverseCurve,
  }) => copyWith(
    duration: duration,
    reverseDuration: reverseDuration,
    curve: curve,
    reverseCurve: reverseCurve,
  );

  /// A copy that runs on a spring instead of a duration and curve.
  RouteTransition withSpring([SpringDescription spring = defaultSpring]) =>
      copyWith(spring: spring);

  /// A critically damped spring that settles in roughly 300ms.
  static const SpringDescription defaultSpring = SpringDescription(
    mass: 1,
    stiffness: 400,
    damping: 40,
  );

  /// A copy driven by [gestures] instead of the platform default.
  RouteTransition withGestures(List<BackGesture> gestures) =>
      copyWith(gestures: gestures);

  /// A copy that plays only between [begin] and [end] of the overall
  /// progress, holding still outside that window.
  RouteTransition interval(double begin, double end, {Curve? curve}) {
    final Animatable<double> tween = CurveTween(
      curve: Interval(begin, end, curve: curve ?? Curves.linear),
    );
    PageAnimationBuilder? wrap(PageAnimationBuilder? builder) => builder == null
        ? null
        : (context, animation, child) =>
              builder(context, animation.drive(tween), child);
    return copyWith(enter: wrap(enter), exit: wrap(exit));
  }

  /// A copy with the given fields replaced.
  RouteTransition copyWith({
    PageAnimationBuilder? enter,
    PageAnimationBuilder? exit,
    Duration? duration,
    Duration? reverseDuration,
    Curve? curve,
    Curve? reverseCurve,
    SpringDescription? spring,
    List<BackGesture>? gestures,
    bool? predictiveBack,
    RouteTransition? reducedMotion,
    Rect? origin,
    ReactionField? reaction,
    String? label,
    bool? coversOrigin,
  }) => RouteTransition(
    enter: enter ?? this.enter,
    exit: exit ?? this.exit,
    duration: duration ?? this.duration,
    reverseDuration: reverseDuration ?? this.reverseDuration,
    curve: curve ?? this.curve,
    reverseCurve: reverseCurve ?? this.reverseCurve,
    spring: spring ?? this.spring,
    gestures: gestures ?? this.gestures,
    predictiveBack: predictiveBack ?? this.predictiveBack,
    reducedMotion: reducedMotion ?? this.reducedMotion,
    origin: origin ?? this.origin,
    reaction: reaction ?? this.reaction,
    label: label ?? this.label,
    coversOrigin: coversOrigin ?? this.coversOrigin,
  );

  static PageAnimationBuilder? _chain(
    PageAnimationBuilder? outer,
    PageAnimationBuilder? inner,
  ) {
    if (outer == null) return inner;
    if (inner == null) return outer;
    return (context, animation, child) =>
        outer(context, animation, inner(context, animation, child));
  }
}

/// How a transition moves the elements of the page it covers, so they react
/// in step with it: which way each element is pushed, and when (its place
/// in the wave).
@immutable
class ReactionField {
  /// Elements recede in a wave from the transition's origin (the tapped
  /// widget), nearest first, all in place, as one group: Material's
  /// "unified direction" (no elements flying off in different directions).
  /// The origin widget itself hides once the new page's shape covers it.
  /// With no origin, the wave starts at the page centre.
  ///
  /// [spread] also pushes each element away from the origin, in its own
  /// direction: more dramatic, but Material advises against many elements
  /// moving independently.
  const ReactionField.radial({this.hidesSource = true, this.spread = false})
    : _kind = _FieldKind.radial,
      edge = null,
      anchored = false;

  /// Elements are pushed away from [edge], the side the new page comes in
  /// from, nearest that edge first. When [anchored], the wave starts at the
  /// point on the edge level with the transition's origin (as with a
  /// liquid swipe launched from a button) and spreads from there.
  const ReactionField.fromEdge(
    TransitionEdge this.edge, {
    this.anchored = false,
  }) : _kind = _FieldKind.edge,
       hidesSource = false,
       spread = false;

  /// Elements settle back in place, all together, without being pushed.
  /// Nothing moves; only the element the transition grows out of hides
  /// while covered. Used under a container transform onto a sheet or
  /// dialog, where the page stays in view and shouldn't react.
  const ReactionField.hideOrigin()
    : _kind = _FieldKind.still,
      edge = null,
      anchored = false,
      hidesSource = true,
      spread = false;

  const ReactionField.settle()
    : _kind = _FieldKind.settle,
      edge = null,
      anchored = false,
      hidesSource = false,
      spread = false;

  final _FieldKind _kind;

  /// Whether elements stay where they are (only the origin may hide).
  bool get isStill => _kind == _FieldKind.still;

  /// For [ReactionField.fromEdge]: the side the new page enters from.
  final TransitionEdge? edge;

  /// For [ReactionField.fromEdge]: whether the wave starts level with the
  /// origin.
  final bool anchored;

  /// Whether the element at the origin hides while it is covered.
  final bool hidesSource;

  /// For [ReactionField.radial]: whether elements are pushed away from the
  /// origin, each in its own direction, rather than receding in place.
  final bool spread;

  /// For an element centred at [center] on a page of [page] size: the unit
  /// direction to push it, and its place in the wave (0 = first, 1 = last).
  ({Offset direction, double order}) resolve(
    Offset center,
    Size page,
    TextDirection direction,
    Rect? origin,
  ) {
    final double reach = page.longestSide <= 0 ? 1 : page.longestSide;
    switch (_kind) {
      case _FieldKind.settle || _FieldKind.still:
        return (direction: Offset.zero, order: 0);
      case _FieldKind.radial:
        final Offset from = origin?.center ?? page.center(Offset.zero);
        final Offset away = center - from;
        final double distance = away.distance;
        return (
          direction: !spread || distance == 0 ? Offset.zero : away / distance,
          order: (distance / reach).clamp(0.0, 1.0),
        );
      case _FieldKind.edge:
        // Unit vector pointing at the entering edge; push the other way.
        final Offset toEdge = edge!.toOffset(direction);
        final double depth = switch (toEdge) {
          Offset(dx: > 0) => page.width - center.dx,
          Offset(dx: < 0) => center.dx,
          Offset(dy: > 0) => page.height - center.dy,
          _ => center.dy,
        };
        double distance = depth;
        if (anchored && origin != null) {
          // Distance from the point on the edge level with the origin.
          final double along = edge!.isHorizontal
              ? center.dy - origin.center.dy
              : center.dx - origin.center.dx;
          distance = math.sqrt(depth * depth + along * along);
        }
        return (direction: -toEdge, order: (distance / reach).clamp(0.0, 1.0));
    }
  }
}

enum _FieldKind { radial, edge, settle, still }
