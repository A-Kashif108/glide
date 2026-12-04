import 'dart:math' as math;

import 'package:flutter/widgets.dart';

import 'route_transition.dart';
import 'transition_route.dart';

/// Progress by which a reveal's shape fully covers its origin (reveal
/// presets fade their shape in over the first 6%).
const double _sourceCovered = 0.08;

/// M3 standard easing, for elements moving out of the way.
const Curve _standard = Cubic(0.2, 0, 0, 1);

/// How one element moves while its page transitions.
///
/// Describes the element's *displaced* state: how it looks when its page is
/// fully covered (as an exit motion) or before its page has arrived (as an
/// enter motion). The element animates between that state and its resting
/// state, following the route transition's progress, so it also plays
/// backwards on pop, swipe-back and predictive back.
@immutable
class ElementMotion {
  /// Creates a motion. See the named presets for typical values.
  const ElementMotion({
    this.offset = Offset.zero,
    this.push = 0,
    this.scale = 1,
    this.opacity = 1,
    this.start = 0,
    this.stagger = 0,
    this.span = 0.6,
    this.curve = _standard,
    this.hideSource = true,
  });

  /// Outgoing default: elements ripple away from the transition's origin,
  /// nearest first, shrinking a little. The element the transition grows
  /// from hides, since the new page takes its place.
  ///
  /// Follows the transition's own easing (linear [curve]) so it moves as one
  /// with it. Keeps full opacity by default: the covering transition already
  /// dims the page, and a translucent element costs an offscreen layer per
  /// frame.
  const ElementMotion.recede({
    this.push = 24,
    this.scale = 0.94,
    this.opacity = 1,
    this.stagger = 0.25,
    this.span = 0.75,
  }) : offset = Offset.zero,
       start = 0,
       curve = Curves.linear,
       hideSource = true;

  /// A stronger outgoing motion: elements are blown away from the origin
  /// and fade out.
  const ElementMotion.scatter({
    this.push = 110,
    this.scale = 0.8,
    this.opacity = 0,
    this.stagger = 0.25,
    this.span = 0.75,
  }) : offset = Offset.zero,
       start = 0,
       curve = Curves.linear,
       hideSource = true;

  /// Incoming default: elements rise into place and fade in, top to bottom,
  /// after the page's container has mostly opened.
  const ElementMotion.rise({
    this.offset = const Offset(0, 20),
    this.opacity = 0,
    this.start = 0.3,
    this.stagger = 0.2,
    this.span = 0.5,
  }) : push = 0,
       scale = 1,
       curve = Curves.easeOutCubic,
       hideSource = false;

  /// Only fades. As an exit motion, fades out; as an enter motion, fades in.
  const ElementMotion.fade({this.start = 0, this.stagger = 0, this.span = 0.4})
    : offset = Offset.zero,
      push = 0,
      scale = 1,
      opacity = 0,
      curve = _standard,
      hideSource = false;

  /// Fixed displacement, in logical pixels.
  final Offset offset;

  /// Displacement away from the transition's origin, in logical pixels.
  /// With no origin, away from the page centre.
  final double push;

  /// Scale in the displaced state, around the element's centre.
  final double scale;

  /// Opacity in the displaced state.
  final double opacity;

  /// Progress (0 to 1) before any element starts moving.
  final double start;

  /// Extra delay spread across elements, as a fraction of the progress.
  /// Exit motions delay by distance from the origin, enter motions by
  /// vertical position, so the motion travels across the page as a wave.
  final double stagger;

  /// How much of the progress each element's own motion takes.
  final double span;

  /// Easing of each element's motion.
  final Curve curve;

  /// As an exit motion: whether the element the transition grows from
  /// hides while it is covered.
  final bool hideSource;
}

/// Makes [child] react when its page transitions, so the screen moves as a
/// whole instead of cutting abruptly.
///
/// When a new page covers this one, [exit] plays, following the covering
/// transition. When this page arrives, [enter] plays. Both run backwards
/// when the navigation reverses.
///
/// ```dart
/// TransitionReaction(child: SendButton())
/// // or
/// SendButton().reactToTransitions()
/// ```
class TransitionReaction extends StatefulWidget {
  /// Wraps [child].
  const TransitionReaction({
    required this.child,
    this.exit = const ElementMotion.recede(),
    this.enter = const ElementMotion.rise(),
    super.key,
  });

  /// The element.
  final Widget child;

  /// Played while the page is being covered. Null leaves it still.
  final ElementMotion? exit;

  /// Played while the page arrives. Null leaves it still.
  final ElementMotion? enter;

  @override
  State<TransitionReaction> createState() => _TransitionReactionState();
}

class _TransitionReactionState extends State<TransitionReaction> {
  ModalRoute<Object?>? _route;

  /// The route of ours covering this element's route, or a route enclosing
  /// it (for elements inside nested navigators such as tabs).
  RouteTransitionMixin<dynamic>? _covering;
  Listenable? _ticks;

  @override
  void initState() {
    super.initState();
    RouteTransitionMixin.coverersChanged.addListener(_coverersChanged);
  }

  @override
  void dispose() {
    RouteTransitionMixin.coverersChanged.removeListener(_coverersChanged);
    super.dispose();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _route = ModalRoute.of(context);
    _refresh();
  }

  bool _refreshPending = false;

  /// A route started or stopped covering something. This can fire in the
  /// middle of a navigator update, so look again after the frame. The first
  /// frame of a push is an offstage measuring frame, so nothing is missed.
  void _coverersChanged() {
    if (_refreshPending) return;
    _refreshPending = true;
    WidgetsBinding.instance
      ..addPostFrameCallback((_) {
        _refreshPending = false;
        if (mounted) setState(_refresh);
      })
      ..ensureVisualUpdate();
  }

  void _refresh() {
    final ModalRoute<Object?>? route = _route;
    _covering = route == null
        ? null
        : RouteTransitionMixin.coveringRouteFor(context);
    _ticks = route == null
        ? null
        : Listenable.merge([
            route.animation,
            route.secondaryAnimation,
            _covering?.animation,
          ]);
  }

  @override
  Widget build(BuildContext context) {
    _scheduleMeasure();
    final Listenable? ticks = _ticks;
    if (ticks == null ||
        (MediaQuery.maybeDisableAnimationsOf(context) ?? false)) {
      return widget.child;
    }
    return ListenableBuilder(
      listenable: ticks,
      builder: _buildMotion,
      child: widget.child,
    );
  }

  Widget _buildMotion(BuildContext context, Widget? child) {
    final ModalRoute<Object?> route = _route!;
    final Size page = MediaQuery.sizeOf(context);
    _scheduleMeasure();
    final Rect? rect = _rect;

    double opacity = 1;
    double scale = 1;
    Offset offset = Offset.zero;

    // ---- exit: this page is being covered.
    final ElementMotion? exit = widget.exit;
    // Between a covering route's disposal and the deferred refresh, ignore
    // it rather than read a dead route.
    final RouteTransitionMixin<dynamic>? covering =
        _covering != null && _covering!.isActive ? _covering : null;
    final Animation<double> secondary = route.secondaryAnimation!;
    // Follow the covering transition's own eased progress when it's ours,
    // so elements stay in step with it (and track a finger linearly).
    final double exitT =
        covering?.coveringProgress ??
        (secondary.isDismissed ? 0 : _standard.transform(secondary.value));
    if (exit != null && exitT > 0) {
      final double t = exitT;
      // The covering transition decides how this page's elements move. A
      // route that isn't ours gives no such information: settle in place.
      final ReactionField? field = covering == null
          ? const ReactionField.settle()
          : covering.coveringReaction;
      if (field != null) {
        final Rect? origin = covering?.transition.origin;
        final Offset center = rect?.center ?? page.center(Offset.zero);
        final ({Offset direction, double order}) at = field.resolve(
          center,
          page,
          Directionality.maybeOf(context) ?? TextDirection.ltr,
          origin,
        );
        if (!field.isStill) {
          final double e = _local(exit, t, at.order);
          offset += exit.offset * e + at.direction * exit.push * e;
          scale *= _lerp(1, exit.scale, e);
          opacity *= _lerp(1, exit.opacity, e);
        }
        if (exit.hideSource &&
            field.hidesSource &&
            origin != null &&
            rect != null &&
            rect.contains(origin.center)) {
          // The new page grows out of this element. Keep it fully visible
          // until the growing shape (drawn in its colour, right on top of
          // it) has fully appeared, then hide it underneath: a crossfade
          // here would blink the element for a frame or two. On the way
          // back it reappears just before the shape fades off it.
          if (t >= _sourceCovered) opacity = 0;
        }
      }
    }

    // ---- enter: this page is arriving (or, reversed, leaving on pop).
    final ElementMotion? enter = widget.enter;
    final Animation<double> primary = route.animation!;
    if (enter != null && !primary.isCompleted) {
      final double t = route is RouteTransitionMixin<Object?>
          ? route.progress.value
          : primary.value;
      final double row = rect == null
          ? 0
          : (rect.center.dy / math.max(page.height, 1)).clamp(0.0, 1.0);
      // Displaced at e = 0, resting at e = 1.
      final double e = _local(enter, t, row);
      final double d = 1 - e;
      offset += enter.offset * d;
      scale *= _lerp(1, enter.scale, d);
      opacity *= _lerp(1, enter.opacity, d);
    }

    return Opacity(
      opacity: opacity.clamp(0.0, 1.0),
      child: Transform(
        alignment: Alignment.center,
        transform: Matrix4.translationValues(offset.dx, offset.dy, 0)
          ..scaleByDouble(scale, scale, 1, 1),
        child: child,
      ),
    );
  }

  /// This element's own eased progress, given the overall [t] and its
  /// position (0 to 1) in the stagger order.
  static double _local(ElementMotion motion, double t, double order) {
    final double delay = (motion.start + motion.stagger * order).clamp(
      0.0,
      1.0,
    );
    final double span = math.min(motion.span, 1 - delay);
    if (span <= 0.001) return t >= delay ? 1 : 0;
    final double local = ((t - delay) / span).clamp(0.0, 1.0);
    return motion.curve.transform(local);
  }

  static double _lerp(double a, double b, double t) => a + (b - a) * t;

  /// Where this element sits, untransformed by its own motion. Measured
  /// after each frame: reading layout during build is unsafe (ancestors
  /// may not be laid out yet), and the element's own layout doesn't change
  /// during a transition.
  Rect? _rect;
  bool _measurePending = false;

  void _scheduleMeasure() {
    if (_measurePending) return;
    _measurePending = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _measurePending = false;
      if (!mounted) return;
      final RenderObject? box = context.findRenderObject();
      if (box is RenderBox && box.attached && box.hasSize) {
        _rect = box.localToGlobal(Offset.zero) & box.size;
      }
    });
  }
}

/// Shorthand for wrapping a widget in a [TransitionReaction].
extension TransitionReactionX on Widget {
  /// Makes this widget react when its page transitions.
  Widget reactToTransitions({
    ElementMotion? exit = const ElementMotion.recede(),
    ElementMotion? enter = const ElementMotion.rise(),
  }) => TransitionReaction(exit: exit, enter: enter, child: this);
}
