import 'dart:ui' show lerpDouble;

import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';

/// Material's container transform: a container shaped and coloured like
/// the tapped widget ([origin], in global coordinates) grows into the new
/// page or presented surface (a sheet, a dialog), and the new content fades
/// in inside it once it has mostly grown (fade through). The content is
/// drawn at its own size, clipped by the container, never stretched.
///
/// It starts outside the surface (over the tapped widget) and ends exactly
/// on it, so a card can turn into a sheet. Paint only: no layout per frame.
class ContainerTransform extends SingleChildRenderObjectWidget {
  /// Creates the transform.
  const ContainerTransform({
    required this.animation,
    required this.origin,
    required this.originRadius,
    required this.radius,
    required this.color,
    super.child,
    super.key,
  });

  /// Progress: 0 is the tapped widget, 1 the surface at rest.
  final Animation<double> animation;

  /// The tapped widget, in global coordinates.
  final Rect origin;

  /// The tapped widget's corner radius.
  final double originRadius;

  /// The surface's corner radius at rest.
  final double radius;

  /// The container's colour: the tapped widget's, fading out as the
  /// content (which brings its own background) fades in.
  final Color color;

  @override
  RenderContainerTransform createRenderObject(BuildContext context) =>
      RenderContainerTransform(
        animation: animation,
        origin: origin,
        originRadius: originRadius,
        radius: radius,
        color: color,
      );

  @override
  void updateRenderObject(
    BuildContext context,
    RenderContainerTransform renderObject,
  ) {
    renderObject
      ..animation = animation
      ..origin = origin
      ..originRadius = originRadius
      ..radius = radius
      ..color = color;
  }
}

/// Paints a [ContainerTransform].
class RenderContainerTransform extends RenderProxyBox {
  /// Creates the render object.
  RenderContainerTransform({
    required Animation<double> animation,
    required Rect origin,
    required double originRadius,
    required double radius,
    required Color color,
  }) : _animation = animation,
       _origin = origin,
       _originRadius = originRadius,
       _radius = radius,
       _color = color;

  Animation<double> _animation;
  set animation(Animation<double> value) {
    if (identical(value, _animation)) return;
    if (attached) _animation.removeListener(markNeedsPaint);
    _animation = value;
    if (attached) _animation.addListener(markNeedsPaint);
    markNeedsPaint();
  }

  Rect _origin;
  set origin(Rect value) {
    if (value == _origin) return;
    _origin = value;
    markNeedsPaint();
  }

  double _originRadius;
  set originRadius(double value) {
    if (value == _originRadius) return;
    _originRadius = value;
    markNeedsPaint();
  }

  double _radius;
  set radius(double value) {
    if (value == _radius) return;
    _radius = value;
    markNeedsPaint();
  }

  Color _color;
  set color(Color value) {
    if (value == _color) return;
    _color = value;
    markNeedsPaint();
  }

  final LayerHandle<ClipRRectLayer> _clip = LayerHandle<ClipRRectLayer>();
  final LayerHandle<OpacityLayer> _fade = LayerHandle<OpacityLayer>();

  @override
  void attach(PipelineOwner owner) {
    super.attach(owner);
    _animation.addListener(markNeedsPaint);
  }

  @override
  void detach() {
    _animation.removeListener(markNeedsPaint);
    super.detach();
  }

  @override
  void dispose() {
    _clip.layer = null;
    _fade.layer = null;
    super.dispose();
  }

  double get _t => _animation.value.clamp(0.0, 1.0);

  /// Where the container is now, in this box's coordinates.
  @visibleForTesting
  RRect get debugContainer => _container(_originLocal);

  /// Where the container is now, in global coordinates.
  @visibleForTesting
  Rect get debugContainerGlobal =>
      _container(_originLocal).outerRect.shift(localToGlobal(Offset.zero));

  Rect get _originLocal => _origin.shift(-localToGlobal(Offset.zero));

  RRect _container(Rect origin) {
    final double t = _t;
    final Rect rect = Rect.lerp(origin, Offset.zero & size, t)!;
    final double r = lerpDouble(_originRadius, _radius, t)!;
    return RRect.fromRectAndRadius(rect, Radius.circular(r));
  }

  // The container stands in for the surface while it grows: it isn't
  // where the surface's content is, so don't let taps through to it.
  @override
  bool hitTest(BoxHitTestResult result, {required Offset position}) =>
      _t >= 1 && super.hitTest(result, position: position);

  @override
  bool get alwaysNeedsCompositing => child != null;

  @override
  void paint(PaintingContext context, Offset offset) {
    final double t = _t;
    if (t >= 1 || child == null) {
      _clip.layer = null;
      _fade.layer = null;
      if (child != null) context.paintChild(child!, offset);
      return;
    }
    // In this box's coordinates; the origin may lie outside it (a card
    // above a sheet), and painting outside one's bounds is allowed.
    final RRect container = _container(_originLocal).shift(offset);
    // Fade through: the container (the tapped widget's colour) carries the
    // shape first; the content fades in once it has mostly grown, and the
    // colour fades away under it.
    final double contentIn = ((t - 0.3) / 0.5).clamp(0.0, 1.0);
    final double colourOut = ((t - 0.6) / 0.4).clamp(0.0, 1.0);
    _clip.layer = context.pushClipRRect(
      needsCompositing,
      offset,
      container.outerRect.shift(-offset),
      container.shift(-offset),
      (PaintingContext context, Offset offset) {
        final Color fill = _color.withValues(alpha: _color.a * (1 - colourOut));
        if (fill.a > 0) {
          context.canvas.drawRRect(container, Paint()..color = fill);
        }
        if (contentIn > 0) {
          _fade.layer = context.pushOpacity(
            offset,
            (contentIn * 255).round(),
            (PaintingContext context, Offset offset) =>
                context.paintChild(child!, offset),
            oldLayer: _fade.layer,
          );
        } else {
          _fade.layer = null;
        }
      },
      oldLayer: _clip.layer,
    );
  }

  @override
  Rect get paintBounds => Offset.zero & size;
}
