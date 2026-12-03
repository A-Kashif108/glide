// The expressive presets, pinned with predictive back (which sets progress
// directly and linearly). The pages are full screen, 800 x 600.

// ignore_for_file: unawaited_futures

import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:waypoint_transitions/waypoint_transitions.dart';

import 'helpers.dart';

final TargetPlatformVariant android = TargetPlatformVariant.only(
  TargetPlatform.android,
);

Finder page(String label) =>
    find.ancestor(of: find.text(label), matching: find.byType(Screen)).first;

Rect rectOfPage(WidgetTester tester, String label) =>
    tester.getRect(page(label));

double opacityOf(WidgetTester tester, String text) {
  double opacity = 1;
  tester.element(find.text(text)).visitAncestorElements((element) {
    final Widget widget = element.widget;
    if (widget is Opacity) opacity *= widget.opacity;
    if (widget is FadeTransition) opacity *= widget.opacity.value;
    return true;
  });
  return opacity;
}

/// Pushes [transition] and holds it at [progress].
Future<GlobalKey<NavigatorState>> holdAt(
  WidgetTester tester,
  RouteTransition transition,
  double progress, {
  TextDirection direction = TextDirection.ltr,
}) async {
  final nav = await pumpApp(tester, direction: direction);
  nav.currentState!.push(
    TransitionPageRoute<void>(
      transition: transition,
      builder: (_) => const Screen(label: 'b'),
    ),
  );
  await tester.pumpAndSettle();
  await sendBackGesture(tester, 'startBackGesture');
  await sendBackGesture(tester, 'updateBackGestureProgress', 1 - progress);
  await tester.pump();
  return nav;
}

void main() {
  testWidgets('cube: the shared edge is at the middle at half way', (
    tester,
  ) async {
    await holdAt(tester, RouteTransitions.cube(), 0.5);
    expect(rectOfPage(tester, 'b').left, closeTo(400, 0.5));
    expect(rectOfPage(tester, 'home').right, closeTo(400, 0.5));
    // Turned: the hinge stays put and the far edge recedes.
    expect(rectOfPage(tester, 'b').width, lessThan(800));
  }, variant: android);

  testWidgets('cube mirrors in RTL', (tester) async {
    await holdAt(
      tester,
      RouteTransitions.cube(),
      0.5,
      direction: TextDirection.rtl,
    );
    expect(rectOfPage(tester, 'b').right, closeTo(400, 0.5));
    expect(rectOfPage(tester, 'home').left, closeTo(400, 0.5));
  }, variant: android);

  testWidgets('flip: the old face before half way, the new one after, '
      'never both', (tester) async {
    for (final double t in [0.25, 0.75]) {
      await holdAt(tester, RouteTransitions.flip(), t);
      final bool newShown = t > 0.5;
      expect(opacityOf(tester, 'b'), newShown ? 1 : 0, reason: 'at $t');
      expect(opacityOf(tester, 'home'), newShown ? 0 : 1, reason: 'at $t');
      final String shown = newShown ? 'b' : 'home';
      // Turned 45 degrees: foreshortened.
      expect(rectOfPage(tester, shown).width, lessThan(800));
      await sendBackGesture(tester, 'cancelBackGesture');
      await tester.pumpAndSettle();
    }
  }, variant: android);

  testWidgets('door: hinged on the far edge, the page underneath darkens', (
    tester,
  ) async {
    await holdAt(tester, RouteTransitions.door(), 0.5);
    expect(rectOfPage(tester, 'b').left, closeTo(0, 0.5)); // the hinge
    expect(rectOfPage(tester, 'b').width, lessThan(800)); // swinging
    final ColoredBox shade = tester.widget<ColoredBox>(
      find
          .descendant(
            of: find
                .ancestor(of: page('home'), matching: find.byType(Stack))
                .first,
            matching: find.byType(ColoredBox),
          )
          .last,
    );
    expect(shade.color.a, closeTo(0.15, 0.01));
  }, variant: android);

  testWidgets(
    'carousel: the old page swings away and back, the new one in',
    (tester) async {
      await holdAt(tester, RouteTransitions.carousel(), 0.5);
      final Rect b = rectOfPage(tester, 'b');
      final Rect home = rectOfPage(tester, 'home');
      expect(b.center.dx, greaterThan(400));
      expect(home.center.dx, lessThan(400));
      expect(b.height, lessThan(600)); // set back in depth
      expect(home.height, lessThan(600));
    },
    variant: android,
  );

  testWidgets('wipe: a straight edge half way across', (tester) async {
    await holdAt(tester, RouteTransitions.wipe(), 0.5);
    final RenderClipRect clip = tester.renderObject(
      find.ancestor(of: page('b'), matching: find.byType(ClipRect)).first,
    );
    expect(
      clip.clipper!.getClip(clip.size),
      const Rect.fromLTRB(400, 0, 800, 600),
    );
    expect(rectOfPage(tester, 'home'), const Rect.fromLTWH(0, 0, 800, 600));
  }, variant: android);

  testWidgets(
    'depth: clean fades, the new page settling in from the front',
    (tester) async {
      await holdAt(tester, RouteTransitions.depth(), 0.5);
      expect(opacityOf(tester, 'home'), 0); // gone before...
      expect(opacityOf(tester, 'b'), closeTo(0.4, 1e-6)); // ...b fades in
      expect(rectOfPage(tester, 'b').width, closeTo(800 * 1.06, 0.5));
    },
    variant: android,
  );

  testWidgets('blurScrim blurs the page underneath with the progress', (
    tester,
  ) async {
    await holdAt(
      tester,
      RouteTransitions.slide() + RouteTransitions.blurScrim(sigma: 10),
      0.5,
    );
    final ImageFiltered blur = tester.widget(
      find.ancestor(of: page('home'), matching: find.byType(ImageFiltered)),
    );
    expect(blur.imageFilter, ImageFilter.blur(sigmaX: 5, sigmaY: 5));
  }, variant: android);

  testWidgets('a sheet\'s barrier blur grows with it', (tester) async {
    final nav = await pumpApp(tester);
    nav.currentState!.push(
      TransitionPageRoute<void>(
        presentation: const SheetPresentation(barrierBlur: 12),
        builder: (_) => const SizedBox(height: 200, child: Text('sheet')),
      ),
    );
    await tester.pumpAndSettle();
    expect(
      tester.widget<BackdropFilter>(find.byType(BackdropFilter)).filter,
      ImageFilter.blur(sigmaX: 12, sigmaY: 12),
    );
    await sendBackGesture(tester, 'startBackGesture');
    await sendBackGesture(tester, 'updateBackGestureProgress', 0.5);
    await tester.pump();
    expect(
      tester.widget<BackdropFilter>(find.byType(BackdropFilter)).filter,
      ImageFilter.blur(sigmaX: 6, sigmaY: 6),
    );
  }, variant: android);

  for (final (String name, RouteTransition transition) in [
    ('cube', RouteTransitions.cube()),
    ('flip', RouteTransitions.flip()),
    ('flip vertical', RouteTransitions.flip(vertical: true)),
    ('door', RouteTransitions.door()),
    ('carousel', RouteTransitions.carousel()),
    ('wipe', RouteTransitions.wipe()),
    ('depth', RouteTransitions.depth()),
  ]) {
    testWidgets('$name pushes and pops cleanly, back to exactly at rest', (
      tester,
    ) async {
      final nav = await pumpApp(tester);
      nav.currentState!.push(
        TransitionPageRoute<void>(
          transition: transition,
          builder: (_) => const Screen(label: 'b'),
        ),
      );
      await tester.pumpAndSettle();
      expect(rectOfPage(tester, 'b'), const Rect.fromLTWH(0, 0, 800, 600));
      nav.currentState!.pop();
      await tester.pumpAndSettle();
      expect(rectOfPage(tester, 'home'), const Rect.fromLTWH(0, 0, 800, 600));
      expect(opacityOf(tester, 'home'), 1);
      expect(tester.takeException(), isNull);
    });
  }
}
