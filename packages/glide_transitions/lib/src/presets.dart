import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

import 'back_gesture.dart';
import 'container_transform.dart';
import 'expressive.dart';
import 'presentation.dart';
import 'reveal.dart';
import 'route_transition.dart';

/// The axis a [RouteTransitions.sharedAxis] transition moves along.
enum SharedAxis {
  /// Horizontal: pages slide sideways while cross-fading.
  horizontal,

  /// Vertical: pages slide up and down while cross-fading.
  vertical,

  /// Depth: pages scale in and out while cross-fading.
  scaled,
}

/// Ready-made transitions. Every preset can be combined with `+`, retimed,
/// put on a spring, and driven by any gesture.
abstract final class RouteTransitions {
  /// Used when the platform asks for reduced motion and the transition has
  /// no fallback of its own.
  static final RouteTransition reducedMotionFallback = fade();

  /// The incoming page fades in. The page underneath stays still.
  static RouteTransition fade() => RouteTransition(
    label: 'fade',
    reaction: const ReactionField.settle(),
    enter: (context, animation, child) =>
        FadeTransition(opacity: animation, child: child),
  );

  /// The incoming page slides in from [from].
  ///
  /// The page underneath can drift the other way by [exitShift] (a fraction
  /// of its size) and darken by up to [exitDim] (0 to 1).
  static RouteTransition slide({
    TransitionEdge from = TransitionEdge.end,
    double exitShift = 0,
    double exitDim = 0,
  }) {
    return RouteTransition(
      label: 'slide',
      reaction: ReactionField.fromEdge(from),
      enter: (context, animation, child) => SlideTransition(
        position: animation.drive(
          Tween<Offset>(
            begin: from.toOffset(Directionality.of(context)),
            end: Offset.zero,
          ),
        ),
        child: child,
      ),
      exit: exitShift == 0 && exitDim == 0
          ? null
          : (context, animation, child) {
              Widget result = child;
              if (exitDim > 0) result = _Dim(animation, exitDim, result);
              if (exitShift > 0) {
                result = SlideTransition(
                  position: animation.drive(
                    Tween<Offset>(
                      begin: Offset.zero,
                      end:
                          from.opposite.toOffset(Directionality.of(context)) *
                          exitShift,
                    ),
                  ),
                  child: result,
                );
              }
              return result;
            },
    );
  }

  /// iOS-style push: the new page slides in over the old one, which drifts a
  /// third of the way back and darkens slightly.
  static RouteTransition parallax({TransitionEdge from = TransitionEdge.end}) =>
      (slide(from: from, exitShift: 1 / 3, exitDim: 0.1).withTiming(
        duration: const Duration(milliseconds: 400),
      )).copyWith(label: 'parallax');

  /// The incoming page grows from [begin] to full size around [alignment].
  static RouteTransition scale({
    double begin = 0.85,
    Alignment alignment = Alignment.center,
  }) => RouteTransition(
    label: 'scale',
    reaction: const ReactionField.radial(hidesSource: false),
    enter: (context, animation, child) => ScaleTransition(
      scale: animation.drive(Tween<double>(begin: begin, end: 1)),
      alignment: alignment,
      child: child,
    ),
  );

  /// Android-style zoom: the new page grows and fades in while the old one
  /// grows slightly past full size.
  static RouteTransition zoom() => RouteTransition(
    label: 'zoom',
    reaction: const ReactionField.radial(hidesSource: false),
    enter: (context, animation, child) => FadeTransition(
      opacity: animation.drive(CurveTween(curve: const Interval(0, 0.6))),
      child: ScaleTransition(
        scale: animation.drive(Tween<double>(begin: 0.85, end: 1)),
        child: child,
      ),
    ),
    exit: (context, animation, child) => ScaleTransition(
      scale: animation.drive(Tween<double>(begin: 1, end: 1.05)),
      child: child,
    ),
  );

  /// Material fade-through: the old page fades out, then the new one fades
  /// and scales in. For switching between unrelated pages.
  ///
  /// [fillColor] shows between the two fades; by default the app's page
  /// colour from `PresentationTheme` (else white or near-black by the
  /// phone's brightness). Pass your theme's surface
  /// colour.
  static RouteTransition fadeThrough({Color? fillColor}) => RouteTransition(
    label: 'fadeThrough',
    reaction: const ReactionField.settle(),
    enter: (context, animation, child) {
      final Animation<double> late = animation.drive(
        CurveTween(curve: const Interval(0.35, 1)),
      );
      return FadeTransition(
        opacity: late,
        child: ScaleTransition(
          scale: late.drive(Tween<double>(begin: 0.92, end: 1)),
          child: child,
        ),
      );
    },
    exit: (context, animation, child) => ColoredBox(
      color: fillColor ?? PresentationTheme.pageFillOf(context),
      child: FadeTransition(
        opacity: animation.drive(
          Tween<double>(
            begin: 1,
            end: 0,
          ).chain(CurveTween(curve: const Interval(0, 0.35))),
        ),
        child: child,
      ),
    ),
  );

  /// Material shared axis: both pages move along [axis] while the old one
  /// fades out and the new one fades in. For pages with a spatial or
  /// navigational relationship.
  ///
  /// [fillColor] shows between the two fades; by default the app's page
  /// colour from `PresentationTheme` (else white or near-black by the
  /// phone's brightness). Pass your theme's surface
  /// colour.
  static RouteTransition sharedAxis(SharedAxis axis, {Color? fillColor}) {
    const double travel = 30;
    const Interval fadeIn = Interval(0.3, 1);
    const Interval fadeOut = Interval(0, 0.3);

    Offset shift(BuildContext context) => switch (axis) {
      SharedAxis.horizontal =>
        TransitionEdge.end.toOffset(Directionality.of(context)) * travel,
      SharedAxis.vertical => const Offset(0, travel),
      SharedAxis.scaled => Offset.zero,
    };

    return RouteTransition(
      label: 'sharedAxis.${axis.name}',
      reaction: switch (axis) {
        SharedAxis.horizontal => const ReactionField.fromEdge(
          TransitionEdge.end,
        ),
        SharedAxis.vertical => const ReactionField.fromEdge(
          TransitionEdge.bottom,
        ),
        SharedAxis.scaled => const ReactionField.radial(hidesSource: false),
      },
      enter: (context, animation, child) {
        Widget result = child;
        result = switch (axis) {
          SharedAxis.scaled => ScaleTransition(
            scale: animation.drive(Tween<double>(begin: 0.8, end: 1)),
            child: result,
          ),
          _ => _Translate(animation, shift(context), Offset.zero, result),
        };
        return FadeTransition(
          opacity: animation.drive(CurveTween(curve: fadeIn)),
          child: result,
        );
      },
      exit: (context, animation, child) {
        Widget result = child;
        result = switch (axis) {
          SharedAxis.scaled => ScaleTransition(
            scale: animation.drive(Tween<double>(begin: 1, end: 1.1)),
            child: result,
          ),
          _ => _Translate(animation, Offset.zero, -shift(context), result),
        };
        return ColoredBox(
          color: fillColor ?? PresentationTheme.pageFillOf(context),
          child: FadeTransition(
            opacity: animation.drive(
              Tween<double>(begin: 1, end: 0).chain(CurveTween(curve: fadeOut)),
            ),
            child: result,
          ),
        );
      },
    );
  }

  /// A sheet-style page that slides up from the bottom. On iOS and macOS it
  /// can be dragged down to dismiss; elsewhere it uses the system back.
  static RouteTransition modal() => slide(from: TransitionEdge.bottom).copyWith(
    label: 'modal',
    duration: const Duration(milliseconds: 350),
    gestures: switch (defaultTargetPlatform) {
      TargetPlatform.iOS ||
      TargetPlatform.macOS => const [BackGesture.dragToDismiss()],
      _ => const [],
    },
  );

  // ------------------------------------------------------------- fluid

  /// A liquid blob that grows out of [origin] (usually the tapped button,
  /// via `TransitionOrigin.of`). The button's shape morphs into a wobbling
  /// blob filled with [color], swells to fill the page, and the page fades
  /// in through it. Popping shrinks it back into the button.
  ///
  /// Eases in and out over 650ms; pass [spring] for physics timing.
  static RouteTransition blob({
    required Rect origin,
    Color? color,
    double originRadius = 20,
    double wobble = 0.14,
    SpringDescription? spring,
  }) => (RevealTransitions.blob(
    origin: origin,
    color: color,
    originRadius: originRadius,
    wobble: wobble,
    spring: spring,
  )).copyWith(label: 'blob');

  /// Container transform: the [origin] widget's rounded rect (corner radius
  /// [originRadius]) stretches into the full page while its [color] melts
  /// into the page content. Popping folds the page back into the widget.
  static RouteTransition morph({
    required Rect origin,
    Color? color,
    double originRadius = 16,
    SpringDescription? spring,
  }) => (RevealTransitions.morph(
    origin: origin,
    color: color,
    originRadius: originRadius,
    spring: spring,
  )).copyWith(label: 'morph');

  /// Onboarding-style liquid swipe: a liquid bulge pushes in from [from],
  /// swells and floods the page. The bulge is centred on [origin] along the
  /// edge (the screen centre when null), so it can follow the tapped button.
  static RouteTransition liquidSwipe({
    TransitionEdge from = TransitionEdge.end,
    Rect? origin,
    Color? color,
    SpringDescription? spring,
  }) => (RevealTransitions.liquidSwipe(
    from: from,
    origin: origin,
    color: color,
    spring: spring,
  )).copyWith(label: 'liquidSwipe');

  /// The page pours down from the top, with [drops] drips hanging off its
  /// edge that stretch and then settle. [color] tints the liquid before the
  /// page shows through.
  static RouteTransition drip({Color? color, int drops = 7}) =>
      (RevealTransitions.drip(
        color: color,
        drops: drops,
      )).copyWith(label: 'drip');

  /// The page fills from the bottom like rising water, under a travelling
  /// wave.
  static RouteTransition liquidFill({Color? color}) =>
      (RevealTransitions.liquidFill(
        color: color,
      )).copyWith(label: 'liquidFill');

  /// A circle that grows from the centre of [origin] until it covers the
  /// page.
  static RouteTransition circularReveal({required Rect origin}) =>
      (RevealTransitions.circle(
        origin: origin,
      )).copyWith(label: 'circularReveal');

  /// Build your own fluid transition: the incoming page is visible inside
  /// the [path] you return for each progress value. [origin] is passed to
  /// [path] in page coordinates.
  ///
  /// ```dart
  /// RouteTransitions.shapeReveal(
  ///   path: (size, origin, t) => Path()
  ///     ..addOval(Rect.fromCircle(center: origin.center, radius: size.longestSide * t)),
  /// )
  /// ```
  static RouteTransition shapeReveal({
    required RevealPathBuilder path,
    Rect? origin,
    Color? color,
    Duration duration = const Duration(milliseconds: 600),
    Curve curve = Curves.easeInOutCubic,
    SpringDescription? spring,
    ReactionField reaction = const ReactionField.radial(),
  }) => (RevealTransitions.shape(
    path: path,
    origin: origin,
    color: color,
    duration: duration,
    curve: curve,
    spring: spring,
    reaction: reaction,
  )).copyWith(label: 'shapeReveal');

  /// Material's container transform: a container shaped and coloured like
  /// the tapped widget ([origin], from `TransitionOrigin.of`) grows into
  /// the new page, or into a sheet or dialog, and the content fades in
  /// inside it (fade through). Pass the tapped widget's corner radius
  /// ([originRadius]) and [color], and the surface's own radius at rest
  /// ([radius]: 0 for a page, 28 for a Material sheet or dialog).
  ///
  /// For hero moments and shallow hierarchies (a card into its detail),
  /// not for everyday navigation: it is the most dramatic pattern.
  static RouteTransition containerTransform({
    required Rect origin,
    double originRadius = 12,
    double radius = 0,
    Color? color,
    Duration duration = const Duration(milliseconds: 450),
    Duration reverseDuration = const Duration(milliseconds: 400),
  }) => RouteTransition(
    label: 'containerTransform',
    origin: origin,
    coversOrigin: true,
    duration: duration,
    reverseDuration: reverseDuration,
    curve: Curves.easeInOutCubic,
    reaction: const ReactionField.radial(),
    enter: (context, animation, child) => ContainerTransform(
      animation: animation,
      origin: origin,
      originRadius: originRadius,
      radius: radius,
      color:
          color ??
          PresentationTheme.maybeOf(context)?.surfaceColor ??
          const Color(0xFFF7F2FA),
      child: child,
    ),
    exit: _containerDim,
  );

  static Widget _containerDim(
    BuildContext context,
    Animation<double> animation,
    Widget child,
  ) => _Dim(animation, 0.15, child);

  // ------------------------------------------------------------ expressive
  //
  // For moments that should stand out. Material advises a simple style for
  // everyday navigation (no stylised motion on frequent transitions), so
  // none of these is a default.

  /// Two faces of a cube turning together about the edge they share.
  static RouteTransition cube({TransitionEdge from = TransitionEdge.end}) =>
      ExpressiveTransitions.cube(from: from);

  /// A card flip: the old page turns away edge-on, then the new one turns
  /// in. About the vertical axis, or the horizontal one with [vertical].
  static RouteTransition flip({bool vertical = false}) =>
      ExpressiveTransitions.flip(horizontal: !vertical);

  /// A door: the new page swings shut over the old one, hinged on the edge
  /// opposite [from].
  static RouteTransition door({TransitionEdge from = TransitionEdge.end}) =>
      ExpressiveTransitions.door(from: from);

  /// Pages on a turning carousel: the old one swings away and back while
  /// the new one swings in and forward.
  static RouteTransition carousel({TransitionEdge from = TransitionEdge.end}) =>
      ExpressiveTransitions.carousel(from: from);

  /// A straight wipe across from [from]; the old page stays still.
  static RouteTransition wipe({TransitionEdge from = TransitionEdge.end}) =>
      ExpressiveTransitions.wipe(from: from);

  /// Depth: the new page settles in from slightly in front while the old
  /// one sinks back, with clean fades.
  static RouteTransition depth() => ExpressiveTransitions.depth();

  /// Blurs the page underneath by up to [sigma] as it is covered: add it
  /// to another transition, `RouteTransitions.slide() +
  /// RouteTransitions.blurScrim()`. Expensive (a full-page blur per frame).
  /// For sheets and dialogs use their `barrierBlur`.
  static RouteTransition blurScrim({double sigma = 8}) =>
      ExpressiveTransitions.blurScrim(sigma: sigma);

  /// The platform's native look: [parallax] on iOS and macOS, [zoom]
  /// elsewhere.
  static RouteTransition adaptive() => switch (defaultTargetPlatform) {
    TargetPlatform.iOS || TargetPlatform.macOS => parallax(),
    _ => fadeForwards(),
  };

  /// Material's forward and backward pattern on Android, for moving one
  /// level down a hierarchy (a list to a detail): the pages slide a short
  /// way while the old one fades out and then the new one fades in, so the
  /// screens don't have to slide the full width. A shared axis along x.
  static RouteTransition fadeForwards({Color? fillColor}) => sharedAxis(
    SharedAxis.horizontal,
    fillColor: fillColor,
  ).copyWith(label: 'fadeForwards');

  /// Material's lateral pattern, for peers at the same level (tabs,
  /// carousels, a photo album): both pages slide the full width together,
  /// in unison, with no fade or parallax, hinting that a swipe moves
  /// between them. [from] is the side the new page comes from. Not for
  /// moving down a hierarchy (use [adaptive]): sliding the full width is
  /// too much motion for something so frequent.
  static RouteTransition lateral({TransitionEdge from = TransitionEdge.end}) =>
      RouteTransition(
        label: 'lateral',
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeInOutCubic,
        reaction: ReactionField.fromEdge(from),
        enter: (context, animation, child) => SlideTransition(
          position: animation.drive(
            Tween<Offset>(
              begin: from.toOffset(Directionality.of(context)),
              end: Offset.zero,
            ),
          ),
          child: child,
        ),
        exit: (context, animation, child) => SlideTransition(
          position: animation.drive(
            Tween<Offset>(
              begin: Offset.zero,
              end: from.opposite.toOffset(Directionality.of(context)),
            ),
          ),
          child: child,
        ),
      );

  /// No animation: the page appears and disappears instantly.
  static RouteTransition none() =>
      const RouteTransition(duration: Duration.zero, label: 'none');
}

/// Darkens [child] by up to [maxOpacity] as [animation] goes to 1.
class _Dim extends StatelessWidget {
  const _Dim(this.animation, this.maxOpacity, this.child);

  final Animation<double> animation;
  final double maxOpacity;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    // Translucent colour rather than FadeTransition: no offscreen layer.
    return Stack(
      fit: StackFit.passthrough,
      children: [
        child,
        Positioned.fill(
          child: IgnorePointer(
            child: AnimatedBuilder(
              animation: animation,
              builder: (context, _) => ColoredBox(
                color: Color.fromRGBO(0, 0, 0, maxOpacity * animation.value),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// Moves [child] by a fixed number of pixels between [begin] and [end].
class _Translate extends AnimatedWidget {
  const _Translate(
    Animation<double> animation,
    this.begin,
    this.end,
    this.child,
  ) : super(listenable: animation);

  final Offset begin;
  final Offset end;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final double t = (listenable as Animation<double>).value;
    return Transform.translate(
      offset: Offset.lerp(begin, end, t)!,
      child: child,
    );
  }
}
