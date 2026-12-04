import 'dart:math' as math;
import 'dart:typed_data';

import 'package:flutter/widgets.dart';

import 'route_transition.dart';

/// Where a reveal transition (`RouteTransitions.blob`, `morph`,
/// `circularReveal`, ...) grows from, in global coordinates.
///
/// Usually the rect of the button that was tapped:
///
/// ```dart
/// onPressed: () => Navigator.of(context).push(TransitionPageRoute(
///   transition: RouteTransitions.blob(
///     origin: TransitionOrigin.of(buttonContext),
///     color: Colors.pink,
///   ),
///   builder: (_) => const DetailScreen(),
/// )),
/// ```
abstract final class TransitionOrigin {
  /// The global rect of the widget that owns [context]. Use the context of
  /// the button itself (a `Builder` around it, or a `GlobalKey`).
  static Rect of(BuildContext context) {
    final RenderObject? object = context.findRenderObject();
    if (object is! RenderBox || !object.hasSize) return Rect.zero;
    return object.localToGlobal(Offset.zero) & object.size;
  }
}

/// Builds the visible region of the incoming page.
///
/// [size] is the page size, [origin] the transition's origin in page
/// coordinates (the page centre when none was given), and [progress] runs
/// from 0 (nothing visible) to 1 (whole page visible). Called every frame:
/// keep it allocation-light.
typedef RevealPathBuilder =
    Path Function(Size size, Rect origin, double progress);

/// Implementation of the reveal presets on `RouteTransitions`.
abstract final class RevealTransitions {
  /// The general engine: the incoming page is visible inside [path].
  static RouteTransition shape({
    required RevealPathBuilder path,
    Rect? origin,
    Color? color,
    Interval colorFade = const Interval(0.35, 0.8, curve: Curves.easeOut),
    Interval? contentFadeIn,
    Duration duration = const Duration(milliseconds: 600),
    Duration reverseDuration = const Duration(milliseconds: 480),
    // Symmetric ease-in-out: the visible part of a reveal is the middle of
    // the motion, so this spreads it over most of the duration. Front-loaded
    // curves (like M3 emphasized) finish the visible part in the first third
    // and read as a jump cut.
    Curve curve = Curves.easeInOutCubic,
    SpringDescription? spring,
    ReactionField reaction = const ReactionField.radial(),
  }) => RouteTransition(
    duration: duration,
    reverseDuration: reverseDuration,
    curve: curve,
    spring: spring,
    origin: origin,
    reaction: reaction,
    enter: (context, animation, child) => _RevealClip(
      animation: animation,
      origin: origin,
      path: path,
      color: color,
      colorFade: colorFade,
      contentFadeIn: contentFadeIn,
      child: child,
    ),
    exit: _dimBelow,
  );

  /// A circle that grows from [origin]'s centre until it covers the page.
  static RouteTransition circle({required Rect origin}) => shape(
    origin: origin,
    duration: const Duration(milliseconds: 500),
    reverseDuration: const Duration(milliseconds: 420),
    contentFadeIn: const Interval(0, 0.4),
    path: (size, origin, t) {
      final double start = origin.shortestSide / 2;
      final double radius = start + (_cover(size, origin.center) - start) * t;
      return Path()
        ..addOval(Rect.fromCircle(center: origin.center, radius: radius));
    },
  );

  /// See `RouteTransitions.blob`.
  static RouteTransition blob({
    required Rect origin,
    Color? color,
    double originRadius = 20,
    double wobble = 0.14,
    SpringDescription? spring,
  }) => shape(
    origin: origin,
    color: color,
    contentFadeIn: color == null ? const Interval(0, 0.4) : null,
    duration: const Duration(milliseconds: 650),
    reverseDuration: const Duration(milliseconds: 520),
    spring: spring,
    path: (size, origin, t) => _blobPath(size, origin, t, originRadius, wobble),
  );

  /// See `RouteTransitions.morph`.
  static RouteTransition morph({
    required Rect origin,
    Color? color,
    double originRadius = 16,
    SpringDescription? spring,
  }) => shape(
    origin: origin,
    color: color,
    colorFade: const Interval(0.15, 0.6, curve: Curves.easeOut),
    contentFadeIn: color == null ? const Interval(0, 0.3) : null,
    duration: const Duration(milliseconds: 550),
    reverseDuration: const Duration(milliseconds: 450),
    spring: spring,
    path: (size, origin, t) {
      final Rect rect = Rect.lerp(origin, Offset.zero & size, t)!;
      final double radius = originRadius * (1 - t);
      return Path()
        ..addRRect(RRect.fromRectAndRadius(rect, Radius.circular(radius)));
    },
  );

  /// See `RouteTransitions.liquidSwipe`.
  static RouteTransition liquidSwipe({
    TransitionEdge from = TransitionEdge.end,
    Rect? origin,
    Color? color,
    SpringDescription? spring,
  }) => RouteTransition(
    duration: const Duration(milliseconds: 800),
    reverseDuration: const Duration(milliseconds: 650),
    curve: Curves.easeInOutCubic,
    spring: spring,
    origin: origin,
    reaction: ReactionField.fromEdge(from, anchored: true),
    enter: (context, animation, child) {
      final TextDirection direction = Directionality.of(context);
      return _RevealClip(
        animation: animation,
        origin: origin,
        color: color,
        colorFade: const Interval(0.5, 0.9, curve: Curves.easeOut),
        path: (size, origin, t) =>
            _liquidSwipePath(size, origin, t, from, direction),
        child: child,
      );
    },
    exit: _dimBelow,
  );

  /// See `RouteTransitions.drip`.
  static RouteTransition drip({Color? color, int drops = 7}) => shape(
    color: color,
    reaction: const ReactionField.fromEdge(TransitionEdge.top),
    colorFade: const Interval(0.55, 0.95, curve: Curves.easeOut),
    duration: const Duration(milliseconds: 900),
    curve: Curves.easeInOutSine,
    path: (size, origin, t) => _dripPath(size, t, drops),
  );

  /// See `RouteTransitions.liquidFill`.
  static RouteTransition liquidFill({Color? color}) => shape(
    color: color,
    reaction: const ReactionField.fromEdge(TransitionEdge.bottom),
    colorFade: const Interval(0.55, 0.95, curve: Curves.easeOut),
    duration: const Duration(milliseconds: 900),
    curve: Curves.easeInOutSine,
    path: (size, origin, t) => _fillPath(size, t),
  );

  /// The page underneath dims. (No scaling: it would expose the black
  /// window background around the edges while the shape grows.)
  static Widget _dimBelow(
    BuildContext context,
    Animation<double> animation,
    Widget child,
  ) {
    // A translucent colour, not a FadeTransition: fading a full-screen box
    // costs an offscreen layer every frame.
    return Stack(
      fit: StackFit.passthrough,
      children: [
        child,
        Positioned.fill(
          child: IgnorePointer(
            child: AnimatedBuilder(
              animation: animation,
              builder: (context, _) => ColoredBox(
                color: Color.fromRGBO(0, 0, 0, 0.25 * animation.value),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

// ------------------------------------------------------------------ shapes

/// Radius from [center] that covers every corner of [size].
double _cover(Size size, Offset center) =>
    [
      Offset.zero,
      Offset(size.width, 0),
      Offset(0, size.height),
      Offset(size.width, size.height),
    ].map((c) => (c - center).distance).reduce(math.max) *
    1.08;

/// Enough points that straight segments are indistinguishable from a curve
/// at full-screen size (under half a pixel of deviation), and far cheaper
/// for the GPU to tessellate every frame than curve segments.
const int _blobSamples = 96;

Path _blobPath(
  Size size,
  Rect origin,
  double progress,
  double originRadius,
  double wobble,
) {
  final double t = progress.clamp(0.0, 1.0);
  final Offset center = origin.center;
  final double startRadius = origin.longestSide / 2;
  final double radius = startRadius + (_cover(size, center) - startRadius) * t;
  // Wobble swells mid-motion and settles at both ends, so the shape starts
  // as the button and ends as a clean full page.
  final double amplitude = wobble * math.sin(math.pi * t);
  final double morph = Curves.easeOut.transform((t / 0.3).clamp(0.0, 1.0));
  final double phase = t * math.pi * 2;

  final List<Offset> points = List<Offset>.generate(_blobSamples, (i) {
    final double theta = 2 * math.pi * i / _blobSamples;
    final Offset direction = Offset(math.cos(theta), math.sin(theta));
    final Offset onButton =
        center + direction * _roundedRectRadius(origin, theta, originRadius);
    final double wave =
        0.6 * math.sin(3 * theta + phase) +
        0.4 * math.sin(5 * theta - 1.5 * phase);
    final Offset onBlob = center + direction * radius * (1 + amplitude * wave);
    return Offset.lerp(onButton, onBlob, morph)!;
  });
  return _polygon(points);
}

/// A closed polygon through [points].
Path _polygon(List<Offset> points) => Path()..addPolygon(points, true);

/// Distance from the centre of [rect] to its rounded-rect outline at
/// [theta], approximated with a superellipse.
double _roundedRectRadius(Rect rect, double theta, double cornerRadius) {
  final double a = math.max(rect.width / 2, 0.5);
  final double b = math.max(rect.height / 2, 0.5);
  final double roundness = (cornerRadius / math.min(a, b)).clamp(0.0, 1.0);
  final double n = 2 + (1 - roundness) * 8;
  final double c = math.cos(theta).abs() / a;
  final double s = math.sin(theta).abs() / b;
  return math.pow(math.pow(c, n) + math.pow(s, n), -1 / n).toDouble();
}

const int _edgeSamples = 64;

/// A liquid bulge pushing in from [from], centred across the edge on
/// [origin]'s centre. Built in a frame where the liquid enters from the
/// right, then mapped onto the real edge.
Path _liquidSwipePath(
  Size size,
  Rect origin,
  double progress,
  TransitionEdge from,
  TextDirection direction,
) {
  final double t = progress.clamp(0.0, 1.0);
  final bool vertical = !from.isHorizontal;
  // Canonical frame: main axis = depth into the page, cross axis = along
  // the edge.
  final double main = vertical ? size.height : size.width;
  final double cross = vertical ? size.width : size.height;
  final double anchor = vertical ? origin.center.dx : origin.center.dy;

  // [t] is already eased by the transition, so the front moves with only a
  // gentle extra ease-in; a strong one here made the final flood rush.
  final double base = main * (1 - Curves.easeInSine.transform(t));
  final double depth = main * 0.3 * math.sin(math.pi * t);
  final double spread = cross * (0.12 + 0.35 * t);

  final Path path = Path()..moveTo(main, 0);
  for (int i = 0; i <= _edgeSamples; i++) {
    final double v = cross * i / _edgeSamples;
    final double d = (v - anchor) / spread;
    path.lineTo(base - depth * math.exp(-d * d), v);
  }
  path
    ..lineTo(main, cross)
    ..close();

  // Map the canonical frame (liquid from the right) onto the real edge.
  final bool fromRight = switch (from) {
    TransitionEdge.end => direction == TextDirection.ltr,
    TransitionEdge.start => direction == TextDirection.rtl,
    _ => false,
  };
  final Float64List m = switch (from) {
    _ when fromRight => Matrix4.identity().storage,
    TransitionEdge.start || TransitionEdge.end =>
      (Matrix4.identity()
            ..translateByDouble(size.width, 0, 0, 1)
            ..scaleByDouble(-1, 1, 1, 1))
          .storage,
    // From the bottom: canonical x (depth) becomes screen y.
    TransitionEdge.bottom => _transpose,
    TransitionEdge.top =>
      (Matrix4.identity()
            ..translateByDouble(0, size.height, 0, 1)
            ..scaleByDouble(1, -1, 1, 1)
            ..multiply(Matrix4.fromFloat64List(_transpose)))
          .storage,
  };
  return path.transform(m);
}

/// Swaps x and y.
final Float64List _transpose = Float64List.fromList([
  0, 1, 0, 0, //
  1, 0, 0, 0, //
  0, 0, 1, 0, //
  0, 0, 0, 1, //
]);

/// The page pours down from the top with drips hanging off its edge.
Path _dripPath(Size size, double progress, int drops) {
  final double t = progress.clamp(0.0, 1.0);
  final double w = size.width;
  final double h = size.height;
  final double level = h * t;
  final double stretch = math.sin(math.pi * t);

  double drip(double x) {
    double y = 0;
    for (int i = 0; i < drops; i++) {
      final double r1 = _hash(i * 3 + 1);
      final double r2 = _hash(i * 3 + 2);
      final double r3 = _hash(i * 3 + 3);
      final double cx = w * (i + 0.3 + 0.4 * r1) / drops;
      final double width = w / drops * (0.18 + 0.2 * r2);
      final double length = h * (0.06 + 0.16 * r3);
      final double d = (x - cx) / width;
      // A flatter-than-Gaussian profile: round-ended drips.
      y += length * math.exp(-d * d * d * d);
    }
    return y;
  }

  final Path path = Path()
    ..moveTo(0, 0)
    ..lineTo(w, 0);
  for (int i = _edgeSamples; i >= 0; i--) {
    final double x = w * i / _edgeSamples;
    final double ripple = 6 * math.sin(x / w * math.pi * 4 + t * 6);
    path.lineTo(x, level + stretch * (drip(x) + ripple));
  }
  return path..close();
}

/// The page fills from the bottom like rising water, with a travelling wave.
Path _fillPath(Size size, double progress) {
  final double t = progress.clamp(0.0, 1.0);
  final double w = size.width;
  final double h = size.height;
  final double level = h * (1 - t);
  final double amplitude = 22 * math.sin(math.pi * t);
  final Path path = Path()
    ..moveTo(0, h)
    ..lineTo(w, h);
  for (int i = _edgeSamples; i >= 0; i--) {
    final double x = w * i / _edgeSamples;
    final double wave =
        math.sin(x / w * math.pi * 3 + t * 9) * 0.7 +
        math.sin(x / w * math.pi * 7 - t * 5) * 0.3;
    path.lineTo(x, level - amplitude * wave);
  }
  return path..close();
}

/// A fixed pseudo-random number in [0, 1) for [i].
double _hash(int i) {
  final double x = math.sin(i * 12.9898) * 43758.5453;
  return x - x.floorToDouble();
}

// ------------------------------------------------------------------ widget

class _RevealClip extends StatefulWidget {
  const _RevealClip({
    required this.animation,
    required this.origin,
    required this.path,
    required this.child,
    this.color,
    this.colorFade = const Interval(0.35, 0.8),
    this.contentFadeIn,
  });

  final Animation<double> animation;
  final Rect? origin;
  final RevealPathBuilder path;
  final Color? color;
  final Interval colorFade;
  final Interval? contentFadeIn;
  final Widget child;

  @override
  State<_RevealClip> createState() => _RevealClipState();
}

class _RevealClipState extends State<_RevealClip> {
  /// The origin in this widget's own coordinates, so the reveal lines up
  /// even inside nested navigators or transformed pages.
  Rect _localOrigin(Size size) {
    final Rect? origin = widget.origin;
    final RenderObject? box = context.findRenderObject();
    if (origin == null ||
        origin.isEmpty ||
        box is! RenderBox ||
        !box.attached) {
      return Rect.fromCenter(
        center: size.center(Offset.zero),
        width: 0,
        height: 0,
      );
    }
    return box.globalToLocal(origin.topLeft) & origin.size;
  }

  @override
  Widget build(BuildContext context) {
    final double t = widget.animation.value.clamp(0.0, 1.0);
    // Same tree shape at every progress, so the page keeps its state when
    // the transition finishes; clipping just switches off.
    final bool settled = t >= 1;

    // How far the shape has emerged from its origin. While a collapsed shape
    // sits over the real button (whose label it can't draw), it must fade.
    final double emerge = (widget.contentFadeIn ?? const Interval(0, 0.06))
        .transform(t);

    Widget content = widget.child;
    final Color? color = widget.color;
    if (color != null) {
      // The shape is the origin's colour, and the page shows through it as
      // the colour fades. Until the colour is solid, the page stays hidden;
      // the colour fades in instead. Translucent colour is cheap, whereas a
      // translucent full-page Opacity costs an offscreen layer every frame.
      final double colorOpacity = emerge < 1
          ? emerge
          : 1 - widget.colorFade.transform(t);
      content = Stack(
        fit: StackFit.passthrough,
        children: [
          Opacity(opacity: emerge < 1 ? 0 : 1, child: content),
          Positioned.fill(
            child: IgnorePointer(
              child: ColoredBox(
                color: color.withValues(alpha: colorOpacity.clamp(0.0, 1.0)),
              ),
            ),
          ),
        ],
      );
    } else {
      content = Opacity(opacity: emerge, child: content);
    }

    return ClipPath(
      clipBehavior: settled ? Clip.none : Clip.antiAlias,
      clipper: _RevealClipper(
        progress: t,
        path: widget.path,
        localOrigin: _localOrigin,
      ),
      child: content,
    );
  }

  @override
  void initState() {
    super.initState();
    widget.animation.addListener(_tick);
  }

  @override
  void didUpdateWidget(_RevealClip oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.animation != widget.animation) {
      oldWidget.animation.removeListener(_tick);
      widget.animation.addListener(_tick);
    }
  }

  @override
  void dispose() {
    widget.animation.removeListener(_tick);
    super.dispose();
  }

  void _tick() => setState(() {});
}

class _RevealClipper extends CustomClipper<Path> {
  _RevealClipper({
    required this.progress,
    required this.path,
    required this.localOrigin,
  });

  final double progress;
  final RevealPathBuilder path;
  final Rect Function(Size size) localOrigin;

  @override
  Path getClip(Size size) => path(size, localOrigin(size), progress);

  @override
  bool shouldReclip(_RevealClipper oldClipper) =>
      oldClipper.progress != progress || oldClipper.path != path;
}
