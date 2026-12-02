import 'dart:math' as math;

import 'package:flutter/widgets.dart';

import 'route_transition.dart';

/// Where a reveal transition (`RouteTransitions.blob`,
/// `RouteTransitions.circularReveal`) grows from, in global coordinates.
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

/// Implementation of the reveal presets on `RouteTransitions`.
abstract final class RevealTransitions {
  /// A circle that grows from [origin]'s centre until it covers the page.
  static RouteTransition circle({required Rect origin}) => RouteTransition(
    duration: const Duration(milliseconds: 450),
    curve: Curves.easeInOutCubic,
    enter: (context, animation, child) => _RevealClip(
      animation: animation,
      origin: origin,
      shape: _ShapeKind.circle,
      child: child,
    ),
    exit: _settleBack,
  );

  /// A liquid blob: [origin]'s shape (a rounded rect with [originRadius])
  /// morphs into a wobbling blob filled with [color], swells until it fills
  /// the page, then the page fades in through it. Popping shrinks it back
  /// into the origin.
  ///
  /// Runs on a spring by default; pass [spring] to retune it, or call
  /// `withTiming` afterwards for a duration and curve instead.
  static RouteTransition blob({
    required Rect origin,
    Color? color,
    double originRadius = 20,
    double wobble = 0.14,
    SpringDescription spring = const SpringDescription(
      mass: 1,
      stiffness: 160,
      // Critically damped (2 * sqrt(160) ≈ 25.3): an overshoot past
      // closed would hold the blob over the button.
      damping: 26,
    ),
  }) => RouteTransition(
    duration: const Duration(milliseconds: 700),
    spring: spring,
    enter: (context, animation, child) => _RevealClip(
      animation: animation,
      origin: origin,
      shape: _ShapeKind.blob,
      originRadius: originRadius,
      wobble: wobble,
      color: color,
      child: child,
    ),
    exit: _settleBack,
  );

  /// The page underneath dims. (No scaling: it would expose the black
  /// window background around the edges while the blob grows.)
  static Widget _settleBack(
    BuildContext context,
    Animation<double> animation,
    Widget child,
  ) {
    return Stack(
      fit: StackFit.passthrough,
      children: [
        child,
        Positioned.fill(
          child: IgnorePointer(
            child: FadeTransition(
              opacity: animation.drive(Tween<double>(begin: 0, end: 0.25)),
              child: const ColoredBox(color: Color(0xFF000000)),
            ),
          ),
        ),
      ],
    );
  }
}

enum _ShapeKind { circle, blob }

class _RevealClip extends StatefulWidget {
  const _RevealClip({
    required this.animation,
    required this.origin,
    required this.shape,
    required this.child,
    this.originRadius = 0,
    this.wobble = 0,
    this.color,
  });

  final Animation<double> animation;
  final Rect origin;
  final _ShapeKind shape;
  final double originRadius;
  final double wobble;
  final Color? color;
  final Widget child;

  @override
  State<_RevealClip> createState() => _RevealClipState();
}

class _RevealClipState extends State<_RevealClip> {
  /// The origin in this widget's own coordinates, so the reveal lines up
  /// even inside nested navigators or transformed pages.
  Rect _localOrigin(Size size) {
    final RenderObject? box = context.findRenderObject();
    if (box is! RenderBox || !box.attached || widget.origin.isEmpty) {
      return Rect.fromCenter(
        center: size.center(Offset.zero),
        width: 1,
        height: 1,
      );
    }
    final Offset topLeft = box.globalToLocal(widget.origin.topLeft);
    return topLeft & widget.origin.size;
  }

  @override
  Widget build(BuildContext context) {
    final double t = widget.animation.value;
    // Same tree shape at every progress, so the page keeps its state when
    // the transition finishes; clipping just switches off.
    final bool settled = t >= 1;

    Widget content = widget.child;
    final Color? color = widget.color;
    if (color != null) {
      // The blob is the button's colour at first, and the page fades in
      // through it.
      final double colorOpacity =
          1 - const Interval(0.35, 0.8, curve: Curves.easeOut).transform(t);
      content = Stack(
        fit: StackFit.passthrough,
        children: [
          content,
          if (colorOpacity > 0)
            Positioned.fill(
              child: IgnorePointer(
                child: ColoredBox(color: color.withValues(alpha: colorOpacity)),
              ),
            ),
        ],
      );
    } else {
      content = Opacity(
        opacity: const Interval(0, 0.4).transform(t),
        child: content,
      );
    }

    // Fade in over the first few percent, so a collapsed blob never covers
    // the real button (whose label and icon it can't draw).
    content = Opacity(
      opacity: const Interval(0, 0.06).transform(t.clamp(0.0, 1.0)),
      child: content,
    );

    return ClipPath(
      clipBehavior: settled ? Clip.none : Clip.antiAlias,
      clipper: _RevealClipper(
        progress: t,
        shape: widget.shape,
        localOrigin: _localOrigin,
        originRadius: widget.originRadius,
        wobble: widget.wobble,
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
    required this.shape,
    required this.localOrigin,
    required this.originRadius,
    required this.wobble,
  });

  final double progress;
  final _ShapeKind shape;
  final Rect Function(Size size) localOrigin;
  final double originRadius;
  final double wobble;

  static const int _samples = 72;

  @override
  Path getClip(Size size) {
    final Rect origin = localOrigin(size);
    final Offset center = origin.center;
    // Far enough to cover the furthest corner, with room for the wobble.
    final double cover =
        [
          Offset.zero,
          Offset(size.width, 0),
          Offset(0, size.height),
          Offset(size.width, size.height),
        ].map((c) => (c - center).distance).reduce(math.max) *
        1.08;

    if (shape == _ShapeKind.circle) {
      final double start = origin.shortestSide / 2;
      return Path()..addOval(
        Rect.fromCircle(
          center: center,
          radius: start + (cover - start) * progress,
        ),
      );
    }
    return _blob(origin, center, cover);
  }

  Path _blob(Rect origin, Offset center, double cover) {
    final double t = progress.clamp(0.0, 1.0);
    // Base radius: from the origin's size to covering the page.
    final double startRadius = origin.longestSide / 2;
    final double radius = startRadius + (cover - startRadius) * t;
    // Wobble swells in the middle of the motion and settles at both ends,
    // so it starts as the button and ends as a clean full page.
    final double amplitude = wobble * math.sin(math.pi * t);
    // How far the outline has morphed from the button shape to the blob.
    final double morph = Curves.easeOut.transform((t / 0.3).clamp(0.0, 1.0));
    final double phase = t * math.pi * 2;

    final List<Offset> points = List<Offset>.generate(_samples, (i) {
      final double theta = 2 * math.pi * i / _samples;
      final Offset direction = Offset(math.cos(theta), math.sin(theta));
      final Offset onButton =
          center + direction * _roundedRectRadius(origin, theta);
      final double wave =
          0.6 * math.sin(3 * theta + phase) +
          0.4 * math.sin(5 * theta - 1.5 * phase);
      final Offset onBlob =
          center + direction * radius * (1 + amplitude * wave);
      return Offset.lerp(onButton, onBlob, morph)!;
    });

    // A smooth closed curve through the samples: quadratic segments
    // between midpoints, using each sample as the control point.
    final Path path = Path();
    Offset mid(int i) =>
        (points[i % _samples] + points[(i + 1) % _samples]) / 2;
    path.moveTo(mid(0).dx, mid(0).dy);
    for (int i = 1; i <= _samples; i++) {
      final Offset control = points[i % _samples];
      final Offset end = mid(i);
      path.quadraticBezierTo(control.dx, control.dy, end.dx, end.dy);
    }
    return path..close();
  }

  /// Distance from the centre of [rect] to its rounded-rect outline at
  /// [theta], approximated with a superellipse.
  double _roundedRectRadius(Rect rect, double theta) {
    final double a = math.max(rect.width / 2, 0.5);
    final double b = math.max(rect.height / 2, 0.5);
    // Higher exponent = squarer corners; derive it from the corner radius.
    final double roundness = (originRadius / math.min(a, b)).clamp(0.0, 1.0);
    final double n = 2 + (1 - roundness) * 8;
    final double c = math.cos(theta).abs() / a;
    final double s = math.sin(theta).abs() / b;
    return math.pow(math.pow(c, n) + math.pow(s, n), -1 / n).toDouble();
  }

  @override
  bool shouldReclip(_RevealClipper oldClipper) =>
      oldClipper.progress != progress ||
      oldClipper.shape != shape ||
      oldClipper.wobble != wobble;
}
