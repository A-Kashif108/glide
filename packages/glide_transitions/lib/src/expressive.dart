import 'dart:math' as math;
import 'dart:ui' show ImageFilter;

import 'package:flutter/widgets.dart';

import 'presentation.dart';
import 'route_transition.dart';

/// Implementation of the expressive presets on `RouteTransitions`: 3D
/// turns, wipes, depth and blur. Internal to the package.
///
/// Material advises a simple style for everyday navigation; these are for
/// moments that should stand out, never defaults.
abstract final class ExpressiveTransitions {
  /// Perspective: how strongly depth foreshortens.
  static const double _perspective = 0.0012;

  /// +1 when [edge] is on the right in this [direction], else -1.
  static double _side(BuildContext context, TransitionEdge edge) =>
      edge.toOffset(Directionality.of(context)).dx >= 0 ? 1 : -1;

  static Matrix4 _rotateY(double radians) => Matrix4.identity()
    ..setEntry(3, 2, _perspective)
    ..rotateY(radians);

  static Matrix4 _rotateX(double radians) => Matrix4.identity()
    ..setEntry(3, 2, _perspective)
    ..rotateX(radians);

  /// Two faces of a cube: the pages turn together about the edge they
  /// share, the new one coming from [from].
  static RouteTransition cube({
    required TransitionEdge from,
  }) => RouteTransition(
    label: 'cube',
    duration: const Duration(milliseconds: 500),
    curve: Curves.easeInOutCubic,
    reaction: ReactionField.fromEdge(from),
    enter: (context, animation, child) => _Animated(
      animation: animation,
      child: child,
      builder: (t, child) {
        final double side = _side(context, from);
        return FractionalTranslation(
          // Its near edge travels with the old face's far edge.
          translation: Offset(side * (1 - t), 0),
          child: Transform(
            alignment: side > 0 ? Alignment.centerLeft : Alignment.centerRight,
            transform: _rotateY(side * -(1 - t) * math.pi / 2),
            child: child,
          ),
        );
      },
    ),
    exit: (context, animation, child) => _Animated(
      animation: animation,
      child: child,
      builder: (t, child) {
        final double side = _side(context, from);
        return FractionalTranslation(
          translation: Offset(-side * t, 0),
          child: Transform(
            alignment: side > 0 ? Alignment.centerRight : Alignment.centerLeft,
            transform: _rotateY(side * t * math.pi / 2),
            child: child,
          ),
        );
      },
    ),
  );

  /// A card flip about the vertical ([horizontal] false: top over bottom)
  /// or vertical axis: the old page turns away to its edge, then the new
  /// one turns in from the other side.
  static RouteTransition flip({required bool horizontal}) {
    Matrix4 turn(double radians) =>
        horizontal ? _rotateY(radians) : _rotateX(radians);
    return RouteTransition(
      label: horizontal ? 'flip' : 'flip.vertical',
      duration: const Duration(milliseconds: 550),
      curve: Curves.easeInOutCubic,
      reaction: const ReactionField.settle(),
      enter: (context, animation, child) => _Animated(
        animation: animation,
        child: child,
        builder: (t, child) => Opacity(
          // Edge-on at half way; the new face only from there.
          opacity: t < 0.5 ? 0 : 1,
          child: Transform(
            alignment: Alignment.center,
            transform: turn((t - 1) * math.pi),
            child: child,
          ),
        ),
      ),
      exit: (context, animation, child) => _Animated(
        animation: animation,
        child: child,
        builder: (t, child) => Opacity(
          opacity: t < 0.5 ? 1 : 0,
          child: Transform(
            alignment: Alignment.center,
            transform: turn(t * math.pi),
            child: child,
          ),
        ),
      ),
    );
  }

  /// A door: the new page swings shut over the old one on hinges at
  /// [from]'s opposite edge, from wide open (edge-on) to closed. The old
  /// page dims as the door closes over it.
  static RouteTransition door({required TransitionEdge from}) =>
      RouteTransition(
        label: 'door',
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeOutCubic,
        reverseCurve: Curves.easeInCubic,
        reaction: ReactionField.fromEdge(from),
        enter: (context, animation, child) => _Animated(
          animation: animation,
          child: child,
          builder: (t, child) {
            final double side = _side(context, from);
            return Transform(
              // Hinged on the edge opposite the one it swings in from.
              alignment: side > 0
                  ? Alignment.centerLeft
                  : Alignment.centerRight,
              transform: _rotateY(side * -(1 - t) * math.pi / 2),
              child: child,
            );
          },
        ),
        exit: (context, animation, child) => _Shade(t: animation, child: child),
      );

  /// Pages on a turning carousel: the old one swings away and back, the
  /// new one swings in and forward, both turning slightly toward the
  /// centre.
  static RouteTransition carousel({required TransitionEdge from}) {
    const double depth = 0.82;
    const double angle = math.pi / 7;
    return RouteTransition(
      label: 'carousel',
      duration: const Duration(milliseconds: 550),
      curve: Curves.easeInOutCubic,
      reaction: ReactionField.fromEdge(from),
      enter: (context, animation, child) => _Animated(
        animation: animation,
        child: child,
        builder: (t, child) {
          final double side = _side(context, from);
          final double away = 1 - t;
          return FractionalTranslation(
            translation: Offset(side * away * 0.92, 0),
            child: Transform(
              alignment: Alignment.center,
              transform: _rotateY(side * -away * angle)
                ..scaleByDouble(
                  1 - away * (1 - depth),
                  1 - away * (1 - depth),
                  1,
                  1,
                ),
              child: child,
            ),
          );
        },
      ),
      exit: (context, animation, child) => _Animated(
        animation: animation,
        child: child,
        builder: (t, child) {
          final double side = _side(context, from);
          return FractionalTranslation(
            translation: Offset(-side * t * 0.92, 0),
            child: Transform(
              alignment: Alignment.center,
              transform: _rotateY(side * t * angle)
                ..scaleByDouble(1 - t * (1 - depth), 1 - t * (1 - depth), 1, 1),
              child: child,
            ),
          );
        },
      ),
    );
  }

  /// A straight wipe: the new page is revealed by an edge sweeping across
  /// from [from]; the old one stays still underneath.
  static RouteTransition wipe({required TransitionEdge from}) =>
      RouteTransition(
        label: 'wipe',
        duration: const Duration(milliseconds: 450),
        curve: Curves.easeInOutCubic,
        reaction: ReactionField.fromEdge(from),
        enter: (context, animation, child) => ClipRect(
          clipper: _WipeClipper(
            animation,
            from.toOffset(Directionality.of(context)),
          ),
          child: child,
        ),
      );

  /// Depth: the new page settles in from slightly in front (larger) while
  /// the old one sinks back (smaller); the old one fades out before the
  /// new one fades in (clean fades).
  static RouteTransition depth() => RouteTransition(
    label: 'depth',
    duration: const Duration(milliseconds: 450),
    curve: Curves.easeInOutCubic,
    reaction: const ReactionField.radial(),
    enter: (context, animation, child) => _Animated(
      animation: animation,
      child: child,
      builder: (t, child) => Opacity(
        opacity: ((t - 0.3) / 0.5).clamp(0.0, 1.0),
        child: Transform.scale(scale: 1.12 - 0.12 * t, child: child),
      ),
    ),
    // Between the two fades the page background shows, not whatever lies
    // further down the stack.
    exit: (context, animation, child) => ColoredBox(
      color: PresentationTheme.pageFillOf(context),
      child: _Animated(
        animation: animation,
        child: child,
        builder: (t, child) => Opacity(
          opacity: 1 - (t / 0.3).clamp(0.0, 1.0),
          child: Transform.scale(scale: 1 - 0.08 * t, child: child),
        ),
      ),
    ),
  );

  /// Blurs the page underneath by up to [sigma] as it is covered. An exit
  /// half, to add to another transition with `+`. Expensive: a blur runs
  /// over the whole page every frame.
  static RouteTransition blurScrim({required double sigma}) => RouteTransition(
    label: 'blurScrim',
    exit: (context, animation, child) => _Animated(
      animation: animation,
      child: child,
      builder: (t, child) => t <= 0.001
          ? child
          : ImageFiltered(
              imageFilter: ImageFilter.blur(
                sigmaX: sigma * t,
                sigmaY: sigma * t,
              ),
              child: child,
            ),
    ),
  );
}

/// Rebuilds [builder] with the animation's value, keeping [child] built
/// once.
class _Animated extends AnimatedWidget {
  const _Animated({
    required Animation<double> animation,
    required this.builder,
    required this.child,
  }) : super(listenable: animation);

  final Widget Function(double t, Widget child) builder;
  final Widget child;

  @override
  Widget build(BuildContext context) =>
      builder((listenable as Animation<double>).value, child);
}

/// Darkens [child] as [t] runs to 1, with a translucent colour (no layer).
class _Shade extends AnimatedWidget {
  const _Shade({required Animation<double> t, required this.child})
    : super(listenable: t);

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final double t = (listenable as Animation<double>).value;
    return Stack(
      fit: StackFit.passthrough,
      children: [
        child,
        Positioned.fill(
          child: IgnorePointer(
            child: ColoredBox(color: Color.fromRGBO(0, 0, 0, 0.3 * t)),
          ),
        ),
      ],
    );
  }
}

class _WipeClipper extends CustomClipper<Rect> {
  _WipeClipper(this.animation, this.from) : super(reclip: animation);

  final Animation<double> animation;

  /// Unit offset towards the edge the wipe starts from.
  final Offset from;

  @override
  Rect getClip(Size size) {
    final double t = animation.value.clamp(0.0, 1.0);
    if (from.dx > 0) {
      return Rect.fromLTRB(size.width * (1 - t), 0, size.width, size.height);
    }
    if (from.dx < 0) return Rect.fromLTRB(0, 0, size.width * t, size.height);
    if (from.dy > 0) {
      return Rect.fromLTRB(0, size.height * (1 - t), size.width, size.height);
    }
    return Rect.fromLTRB(0, 0, size.width, size.height * t);
  }

  @override
  bool shouldReclip(_WipeClipper old) => old.from != from;
}
