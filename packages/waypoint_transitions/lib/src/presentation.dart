import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

import 'back_gesture.dart';
import 'route_transition.dart';

/// What kind of thing a route is on screen: a full page, a sheet, a dialog,
/// a side panel, a popover or a full-screen cover.
///
/// The presentation decides where the route's content sits, its shape and
/// background, its barrier, and its defaults: the transition and gestures
/// used when the route doesn't name its own. Any [RouteTransition] and any
/// [BackGesture] still work with any presentation, applied to the
/// presented surface rather than the whole screen. Unless the presentation
/// is [opaque], the page underneath follows the presentation's own
/// transition, not the route's: it is still in view, so it stays still (or
/// shrinks back under a stacked sheet) instead of being dimmed again or
/// having its elements pushed away.
///
/// Because they are routes, sheets and dialogs are pushed and popped like
/// pages: they return results, close with the back button and predictive
/// back, appear in navigation events, and can be declared as router pages
/// (go_router's `pageBuilder`).
///
/// ```dart
/// Navigator.of(context).push(TransitionPageRoute(
///   presentation: const SheetPresentation(),
///   builder: (context) => const FilterSheet(),
/// ));
///
/// GoRoute(
///   path: 'edit',
///   pageBuilder: (context, state) => TransitionPage(
///     key: state.pageKey,
///     presentation: const SheetPresentation(stacked: true),
///     child: const EditProfileSheet(),
///   ),
/// )
/// ```
@immutable
abstract class RoutePresentation {
  /// Const constructor for subclasses.
  const RoutePresentation();

  /// A short name for navigation events: `page`, `sheet`, `dialog`, ...
  String get kind;

  /// Whether the route hides everything underneath once it has arrived.
  bool get opaque => false;

  /// The colour of the barrier behind the surface. Null for none.
  Color? get barrierColor => null;

  /// Whether tapping outside the surface closes the route.
  bool get barrierDismissible => false;

  /// How strongly the page underneath is blurred while this is open
  /// (Gaussian sigma; 0 for none). It grows with the opening animation.
  /// Expensive: a blur over the whole screen every frame.
  double get barrierBlur => 0;

  /// The barrier's label for screen readers.
  String? get barrierLabel => barrierDismissible ? 'Dismiss' : null;

  /// The transition used when the route doesn't name one.
  RouteTransition get transition;

  /// The gestures used when the route's transition doesn't name any. Null
  /// uses the platform default (an edge swipe on iOS and macOS).
  List<BackGesture>? get gestures => null;

  /// Shapes the content: background, corners, handle. Inside the
  /// transition and gestures, so they move and measure this surface.
  Widget buildSurface(BuildContext context, Widget content) => content;

  /// Places the surface on screen. Outside the transition; must not depend
  /// on the route's animation, so the layout never changes while it runs.
  Widget buildLayout(BuildContext context, Widget surface) => surface;
}

/// A critically damped spring: no overshoot, so a surface anchored to an
/// edge never lifts off it. Most of the motion is done in about 300ms; it
/// comes fully to rest at about 670ms. Carries a released finger's speed.
const SpringDescription _surfaceSpring = SpringDescription(
  mass: 1,
  stiffness: 350,
  damping: 37.4, // 2 * sqrt(350): critical
);

Color _defaultSurfaceColor(BuildContext context) =>
    PresentationTheme.maybeOf(context)?.surfaceColor ??
    switch (MediaQuery.maybePlatformBrightnessOf(context)) {
      Brightness.dark => const Color(0xFF2B2930),
      _ => const Color(0xFFF7F2FA),
    };

/// Default colours for sheets, dialogs, side panels and popovers that
/// don't set their own. Put it above the app's navigator, fed from the
/// app's theme, so presented surfaces match the app rather than the
/// phone's light or dark setting:
///
/// ```dart
/// MaterialApp.router(
///   routerConfig: nav.routerConfig,
///   builder: (context, child) => PresentationTheme(
///     surfaceColor: Theme.of(context).colorScheme.surfaceContainerLow,
///     handleColor: Theme.of(context).colorScheme.onSurfaceVariant
///         .withValues(alpha: 0.4),
///     child: child!,
///   ),
/// );
/// ```
///
/// Without one, surfaces follow the phone's brightness.
class PresentationTheme extends InheritedWidget {
  /// Provides the defaults below.
  const PresentationTheme({
    required super.child,
    this.surfaceColor,
    this.handleColor,
    this.pageColor,
    super.key,
  });

  /// The colour behind pages while they fade through (fade through, shared
  /// axis): the app's page background. Without it, white or near-black
  /// following the phone's brightness.
  final Color? pageColor;

  /// The fill for fades between pages, below [context].
  static Color pageFillOf(BuildContext context) =>
      maybeOf(context)?.pageColor ??
      switch (MediaQuery.maybePlatformBrightnessOf(context)) {
        Brightness.dark => const Color(0xFF141218),
        _ => const Color(0xFFFFFFFF),
      };

  /// The background of presented surfaces.
  final Color? surfaceColor;

  /// The colour of a sheet's drag handle.
  final Color? handleColor;

  /// The nearest theme, if any.
  static PresentationTheme? maybeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<PresentationTheme>();

  @override
  bool updateShouldNotify(PresentationTheme oldWidget) =>
      surfaceColor != oldWidget.surfaceColor ||
      pageColor != oldWidget.pageColor ||
      handleColor != oldWidget.handleColor;
}

/// A full-screen page: the default presentation.
class PagePresentation extends RoutePresentation {
  /// Creates the presentation.
  const PagePresentation();

  @override
  String get kind => 'page';

  @override
  bool get opaque => true;

  @override
  RouteTransition get transition => const RouteTransition();
}

/// A full-screen page that rises from the bottom and covers everything,
/// for flows the user finishes or cancels (compose, checkout, camera).
///
/// No swipe to dismiss by default, so a half-finished flow isn't lost by
/// accident; the system back and predictive back still close it.
class CoverPresentation extends RoutePresentation {
  /// Creates the presentation.
  const CoverPresentation({this.gestures = const []});

  @override
  String get kind => 'cover';

  @override
  bool get opaque => true;

  @override
  final List<BackGesture>? gestures;

  @override
  RouteTransition get transition => RouteTransition(
    label: 'cover',
    duration: const Duration(milliseconds: 450),
    reverseDuration: const Duration(milliseconds: 300),
    curve: Curves.easeInOutCubic,
    enter: (context, animation, child) => SlideTransition(
      position: animation.drive(
        Tween<Offset>(begin: const Offset(0, 1), end: Offset.zero),
      ),
      child: child,
    ),
  );
}

/// A sheet anchored to the bottom edge, over a dimmed barrier.
///
/// Dragging it down dismisses it, including from inside a list that is
/// already scrolled to the top. It sizes to its content up to
/// [maxHeightFactor] of the space below the status bar, or takes a fixed
/// [heightFactor] of it. It moves up with the keyboard.
///
/// The content should provide its own `Material` (or other ancestor that
/// its widgets need); the sheet provides the background, the rounded top
/// corners and the drag handle.
class SheetPresentation extends RoutePresentation {
  /// Creates the presentation.
  const SheetPresentation({
    this.color,
    this.borderRadius = 28,
    this.heightFactor,
    this.maxHeightFactor = 1,
    this.maxWidth = 640,
    this.showHandle = true,
    this.handleColor,
    this.stacked = false,
    this.barrierColor = const Color(0x66000000),
    this.dismissible = true,
    this.barrierBlur = 0,
    this.useSafeArea = true,
  }) : assert(heightFactor == null || (heightFactor > 0 && heightFactor <= 1)),
       assert(maxHeightFactor > 0 && maxHeightFactor <= 1);

  /// The sheet's background. Defaults to a light or dark surface colour.
  final Color? color;

  /// Radius of the top corners.
  final double borderRadius;

  /// A fixed height, as a fraction of the space below the status bar. Null
  /// sizes the sheet to its content.
  final double? heightFactor;

  /// The tallest the sheet can be, as a fraction of the space below the
  /// status bar.
  final double maxHeightFactor;

  /// The widest the sheet can be; it is centred on wider screens.
  final double maxWidth;

  /// Whether to show a drag handle above the content.
  final bool showHandle;

  /// The handle's colour. Defaults to a translucent grey.
  final Color? handleColor;

  /// iOS-style stacking: the page underneath shrinks back and rounds its
  /// corners while the sheet is open.
  final bool stacked;

  @override
  final Color? barrierColor;

  /// Whether a tap on the barrier or a drag down closes the sheet. The
  /// system back still closes it either way (use `PopScope` to stop that).
  final bool dismissible;

  /// Whether to keep the content clear of the bottom system inset.
  final bool useSafeArea;

  /// How strongly the page underneath blurs while open (Gaussian sigma).
  /// Expensive; 0 for none.
  @override
  final double barrierBlur;

  @override
  String get kind => 'sheet';

  @override
  bool get barrierDismissible => dismissible;

  @override
  List<BackGesture>? get gestures =>
      dismissible ? const [BackGesture.dragToDismiss()] : const [];

  @override
  RouteTransition get transition => RouteTransition(
    label: stacked ? 'sheet (stacked)' : 'sheet',
    spring: _surfaceSpring,
    enter: (context, animation, child) => SlideTransition(
      position: animation.drive(
        Tween<Offset>(begin: const Offset(0, 1), end: Offset.zero),
      ),
      child: child,
    ),
    exit: stacked ? _stackedExit : null,
  );

  static Widget _stackedExit(
    BuildContext context,
    Animation<double> animation,
    Widget child,
  ) => _StackedBehind(animation: animation, child: child);

  @override
  Widget buildSurface(BuildContext context, Widget content) {
    Widget body = MediaQuery.removePadding(
      context: context,
      removeTop: true,
      removeBottom: !useSafeArea,
      child: content,
    );
    if (useSafeArea) body = SafeArea(top: false, child: body);
    return ClipRRect(
      borderRadius: BorderRadius.vertical(top: Radius.circular(borderRadius)),
      child: ColoredBox(
        color: color ?? _defaultSurfaceColor(context),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (showHandle) _Handle(color: handleColor),
            Flexible(child: body),
          ],
        ),
      ),
    );
  }

  @override
  Widget buildLayout(BuildContext context, Widget surface) {
    final Size size = MediaQuery.sizeOf(context);
    final EdgeInsets padding = MediaQuery.paddingOf(context);
    final double keyboard = MediaQuery.viewInsetsOf(context).bottom;
    // Leave the status bar and a sliver of the page above visible.
    final double room = math.max(0, size.height - keyboard - padding.top - 12);
    final double maxHeight = room * maxHeightFactor;
    final double? height = heightFactor == null ? null : room * heightFactor!;
    return Padding(
      padding: EdgeInsets.only(bottom: keyboard),
      child: Align(
        alignment: Alignment.bottomCenter,
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxWidth: maxWidth,
            maxHeight: math.min(maxHeight, height ?? maxHeight),
            minHeight: height ?? 0,
          ),
          child: surface,
        ),
      ),
    );
  }
}

/// A centred dialog over a dimmed barrier. It grows in slightly while
/// fading in, and stays clear of the keyboard.
class DialogPresentation extends RoutePresentation {
  /// Creates the presentation.
  const DialogPresentation({
    this.color,
    this.borderRadius = 28,
    this.maxWidth = 560,
    this.minWidth = 280,
    this.insetPadding = const EdgeInsets.symmetric(
      horizontal: 40,
      vertical: 24,
    ),
    this.barrierColor = const Color(0x8A000000),
    this.dismissible = true,
    this.barrierBlur = 0,
  });

  /// The dialog's background. Defaults to a light or dark surface colour.
  final Color? color;

  /// Corner radius.
  final double borderRadius;

  /// The widest the dialog can be.
  final double maxWidth;

  /// The narrowest the dialog can be.
  final double minWidth;

  /// Space kept between the dialog and the screen's edges.
  final EdgeInsets insetPadding;

  @override
  final Color? barrierColor;

  /// Whether a tap on the barrier closes the dialog.
  final bool dismissible;

  /// How strongly the page underneath blurs while open (Gaussian sigma).
  /// Expensive; 0 for none.
  @override
  final double barrierBlur;

  @override
  String get kind => 'dialog';

  @override
  bool get barrierDismissible => dismissible;

  @override
  List<BackGesture>? get gestures => const [];

  @override
  RouteTransition get transition => RouteTransition(
    label: 'dialog',
    duration: const Duration(milliseconds: 250),
    reverseDuration: const Duration(milliseconds: 180),
    curve: Curves.easeOutCubic,
    reverseCurve: Curves.easeInCubic,
    // Material's enter and exit: on Android the dialog expands vertically
    // from its centre with a quick fade (no scaling: it implies an
    // elevation change); on iOS it scales in uniformly and fades out.
    enter: (context, animation, child) => _isApple
        ? _appleEnter(animation, Alignment.center, 1.08, child)
        : _AxisReveal(
            animation: animation,
            from: 0.6,
            alignment: Alignment.center,
            child: FadeTransition(
              opacity: animation.drive(_quickFade),
              child: child,
            ),
          ),
  );

  @override
  Widget buildSurface(BuildContext context, Widget content) => ClipRRect(
    borderRadius: BorderRadius.circular(borderRadius),
    child: ColoredBox(
      color: color ?? _defaultSurfaceColor(context),
      child: content,
    ),
  );

  @override
  Widget buildLayout(BuildContext context, Widget surface) => Padding(
    padding:
        insetPadding +
        EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
    child: Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(minWidth: minWidth, maxWidth: maxWidth),
        child: MediaQuery.removePadding(
          context: context,
          removeTop: true,
          removeBottom: true,
          removeLeft: true,
          removeRight: true,
          child: surface,
        ),
      ),
    ),
  );
}

/// A full-height panel at the start or end edge, over a dimmed barrier:
/// navigation drawers, filters, details. Swiping it back towards its edge
/// dismisses it.
class SidePanelPresentation extends RoutePresentation {
  /// Creates the presentation.
  const SidePanelPresentation({
    this.edge = TransitionEdge.end,
    this.width = 360,
    this.maxWidthFactor = 0.85,
    this.color,
    this.borderRadius = 16,
    this.barrierColor = const Color(0x66000000),
    this.dismissible = true,
    this.barrierBlur = 0,
  }) : assert(
         edge == TransitionEdge.start || edge == TransitionEdge.end,
         'A side panel sits at the start or end edge.',
       );

  /// The edge it is attached to.
  final TransitionEdge edge;

  /// Its width.
  final double width;

  /// The widest it can be, as a fraction of the screen width.
  final double maxWidthFactor;

  /// Its background. Defaults to a light or dark surface colour.
  final Color? color;

  /// Radius of the two corners facing the page.
  final double borderRadius;

  @override
  final Color? barrierColor;

  /// Whether a tap on the barrier or a swipe towards [edge] closes it.
  final bool dismissible;

  /// How strongly the page underneath blurs while open (Gaussian sigma).
  /// Expensive; 0 for none.
  @override
  final double barrierBlur;

  @override
  String get kind => 'side panel';

  @override
  bool get barrierDismissible => dismissible;

  @override
  List<BackGesture>? get gestures =>
      dismissible ? [BackGesture.anywhere(toward: edge)] : const [];

  @override
  RouteTransition get transition => RouteTransition(
    label: 'side panel',
    spring: _surfaceSpring,
    enter: (context, animation, child) => SlideTransition(
      position: animation.drive(
        Tween<Offset>(
          begin: edge.toOffset(Directionality.of(context)),
          end: Offset.zero,
        ),
      ),
      child: child,
    ),
  );

  @override
  Widget buildSurface(BuildContext context, Widget content) {
    final Radius radius = Radius.circular(borderRadius);
    return ClipRRect(
      borderRadius: edge == TransitionEdge.end
          ? BorderRadiusDirectional.horizontal(
              start: radius,
            ).resolve(Directionality.of(context))
          : BorderRadiusDirectional.horizontal(
              end: radius,
            ).resolve(Directionality.of(context)),
      child: ColoredBox(
        color: color ?? _defaultSurfaceColor(context),
        child: content,
      ),
    );
  }

  @override
  Widget buildLayout(BuildContext context, Widget surface) {
    final double screen = MediaQuery.sizeOf(context).width;
    return Align(
      alignment: edge == TransitionEdge.end
          ? AlignmentDirectional.centerEnd
          : AlignmentDirectional.centerStart,
      child: SizedBox(
        width: math.min(width, screen * maxWidthFactor),
        height: double.infinity,
        child: surface,
      ),
    );
  }
}

/// A small surface attached to [anchor] (usually the tapped button, via
/// `TransitionOrigin.of`): menus, pickers, quick actions. It opens below
/// the anchor when the anchor is in the top half of the screen and above it
/// otherwise, lined up with the anchor's nearer side, and grows out of
/// that corner.
///
/// [anchor] is in global coordinates, so push popovers on a navigator that
/// fills the screen (usually the root one).
class PopoverPresentation extends RoutePresentation {
  /// Creates the presentation.
  const PopoverPresentation({
    required this.anchor,
    this.color,
    this.borderRadius = 16,
    this.maxWidth = 280,
    this.gap = 8,
    this.margin = 12,
    this.barrierColor,
    this.dismissible = true,
    this.barrierBlur = 0,
  });

  /// What it is attached to, in global coordinates.
  final Rect anchor;

  /// Its background. Defaults to a light or dark surface colour.
  final Color? color;

  /// Corner radius.
  final double borderRadius;

  /// The widest it can be.
  final double maxWidth;

  /// Space between the anchor and the popover.
  final double gap;

  /// Space kept between the popover and the screen's edges.
  final double margin;

  @override
  final Color? barrierColor;

  /// Whether a tap outside closes it.
  final bool dismissible;

  /// How strongly the page underneath blurs while open (Gaussian sigma).
  /// Expensive; 0 for none.
  @override
  final double barrierBlur;

  @override
  String get kind => 'popover';

  @override
  bool get barrierDismissible => dismissible;

  @override
  List<BackGesture>? get gestures => const [];

  bool _below(Size screen) => anchor.center.dy < screen.height / 2;
  bool _fromLeft(Size screen) => anchor.center.dx < screen.width / 2;

  @override
  RouteTransition get transition => RouteTransition(
    label: 'popover',
    origin: anchor,
    duration: const Duration(milliseconds: 220),
    reverseDuration: const Duration(milliseconds: 150),
    curve: Curves.easeOutCubic,
    reverseCurve: Curves.easeInCubic,
    enter: (context, animation, child) {
      final Size screen = MediaQuery.sizeOf(context);
      final Alignment corner = Alignment(
        _fromLeft(screen) ? -1 : 1,
        _below(screen) ? -1 : 1,
      );
      // Material's enter and exit: it expands away from the screen edge it
      // is near (a menu at the top expands downwards). On Android along
      // that axis only, with a quick fade; on iOS uniformly from the
      // anchor's corner, fading out to exit.
      if (_isApple) return _appleEnter(animation, corner, 0.8, child);
      return _AxisReveal(
        animation: animation,
        from: 0.25,
        alignment: Alignment(0, corner.y),
        child: FadeTransition(
          opacity: animation.drive(_quickFade),
          child: child,
        ),
      );
    },
  );

  @override
  Widget buildSurface(BuildContext context, Widget content) => ClipRRect(
    borderRadius: BorderRadius.circular(borderRadius),
    child: ColoredBox(
      color: color ?? _defaultSurfaceColor(context),
      child: MediaQuery.removePadding(
        context: context,
        removeTop: true,
        removeBottom: true,
        removeLeft: true,
        removeRight: true,
        child: content,
      ),
    ),
  );

  @override
  Widget buildLayout(BuildContext context, Widget surface) {
    final Size screen = MediaQuery.sizeOf(context);
    return CustomSingleChildLayout(
      delegate: _PopoverLayout(
        anchor: anchor,
        below: _below(screen),
        fromLeft: _fromLeft(screen),
        gap: gap,
        margin: margin,
        maxWidth: maxWidth,
        safe: MediaQuery.paddingOf(context),
      ),
      child: surface,
    );
  }
}

bool get _isApple => switch (defaultTargetPlatform) {
  TargetPlatform.iOS || TargetPlatform.macOS => true,
  _ => false,
};

/// Material: a fade on a component should be short, hiding the cross-faded
/// frames in the first part of the motion.
final Animatable<double> _quickFade = CurveTween(
  curve: const Interval(0, 0.35),
);

/// iOS: scale uniformly from [begin] around [alignment] while fading in;
/// only fade on the way out.
Widget _appleEnter(
  Animation<double> animation,
  Alignment alignment,
  double begin,
  Widget child,
) => FadeTransition(
  opacity: animation.drive(_quickFade),
  child: AnimatedBuilder(
    animation: animation,
    builder: (context, child) {
      final bool leaving = animation.status == AnimationStatus.reverse;
      final double scale = leaving
          ? 1
          : begin + (1 - begin) * animation.value.clamp(0.0, 1.0);
      return Transform.scale(scale: scale, alignment: alignment, child: child);
    },
    child: child,
  ),
);

/// Reveals [child] along the vertical axis, from [from] of its height to
/// all of it, growing from [alignment] (top, centre or bottom). A clip,
/// not a scale: the content keeps its size, the container opens.
class _AxisReveal extends StatelessWidget {
  const _AxisReveal({
    required this.animation,
    required this.from,
    required this.alignment,
    required this.child,
  });

  final Animation<double> animation;
  final double from;
  final Alignment alignment;
  final Widget child;

  @override
  Widget build(BuildContext context) =>
      ClipRect(clipper: _AxisClipper(animation, from, alignment), child: child);
}

class _AxisClipper extends CustomClipper<Rect> {
  _AxisClipper(this.animation, this.from, this.alignment)
    : super(reclip: animation);

  final Animation<double> animation;
  final double from;
  final Alignment alignment;

  @override
  Rect getClip(Size size) {
    final double t = animation.value.clamp(0.0, 1.0);
    final double height = size.height * (from + (1 - from) * t);
    final double top = (size.height - height) * (alignment.y + 1) / 2;
    return Rect.fromLTWH(0, top, size.width, height);
  }

  @override
  bool shouldReclip(_AxisClipper old) =>
      old.from != from || old.alignment != alignment;
}

class _PopoverLayout extends SingleChildLayoutDelegate {
  const _PopoverLayout({
    required this.anchor,
    required this.below,
    required this.fromLeft,
    required this.gap,
    required this.margin,
    required this.maxWidth,
    required this.safe,
  });

  final Rect anchor;
  final bool below;
  final bool fromLeft;
  final double gap;
  final double margin;
  final double maxWidth;
  final EdgeInsets safe;

  @override
  BoxConstraints getConstraintsForChild(BoxConstraints constraints) {
    final Size screen = constraints.biggest;
    final double height = below
        ? screen.height - safe.bottom - margin - anchor.bottom - gap
        : anchor.top - gap - safe.top - margin;
    return BoxConstraints(
      maxWidth: math.max(0, math.min(maxWidth, screen.width - 2 * margin)),
      maxHeight: math.max(0, height),
    );
  }

  @override
  Offset getPositionForChild(Size size, Size childSize) {
    final double x = (fromLeft ? anchor.left : anchor.right - childSize.width)
        .clamp(margin, math.max(margin, size.width - margin - childSize.width));
    final double y = below
        ? anchor.bottom + gap
        : anchor.top - gap - childSize.height;
    return Offset(x, y);
  }

  @override
  bool shouldRelayout(_PopoverLayout old) =>
      anchor != old.anchor ||
      below != old.below ||
      fromLeft != old.fromLeft ||
      gap != old.gap ||
      margin != old.margin ||
      maxWidth != old.maxWidth ||
      safe != old.safe;
}

class _Handle extends StatelessWidget {
  const _Handle({this.color});

  final Color? color;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: 16, bottom: 8),
    child: Center(
      child: Container(
        width: 32,
        height: 4,
        decoration: BoxDecoration(
          color:
              color ??
              PresentationTheme.maybeOf(context)?.handleColor ??
              const Color(0x66808080),
          borderRadius: BorderRadius.circular(2),
        ),
      ),
    ),
  );
}

/// The page behind a stacked sheet: shrinks back, moves down a little and
/// rounds its corners, in step with the sheet.
class _StackedBehind extends AnimatedWidget {
  const _StackedBehind({
    required Animation<double> animation,
    required this.child,
  }) : super(listenable: animation);

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final double t = (listenable as Animation<double>).value.clamp(0.0, 1.0);
    if (t == 0) return child;
    final double top = MediaQuery.paddingOf(context).top;
    return Transform(
      alignment: Alignment.topCenter,
      transform: Matrix4.translationValues(0, (top * 0.6 + 10) * t, 0)
        ..scaleByDouble(1 - 0.08 * t, 1 - 0.08 * t, 1, 1),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12 * t),
        child: child,
      ),
    );
  }
}
