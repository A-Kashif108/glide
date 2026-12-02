// ignore_for_file: unawaited_futures

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:waypoint_transitions/waypoint_transitions.dart';

import 'helpers.dart';

const Rect sendRect = Rect.fromLTWH(40, 40, 160, 80);
const Rect farRect = Rect.fromLTWH(560, 440, 160, 80);
const Rect nearRect = Rect.fromLTWH(240, 40, 160, 80);

/// Home with three reacting tiles; 'send' is where the transition grows.
Widget home() => Stack(
  children: [
    for (final (String label, Rect rect) in const [
      ('send', sendRect),
      ('near', nearRect),
      ('far', farRect),
    ])
      Positioned.fromRect(
        rect: rect,
        child: TransitionReaction(
          child: ColoredBox(
            color: Colors.teal,
            child: Center(child: Text(label)),
          ),
        ),
      ),
  ],
);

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

Offset centerOf(WidgetTester tester, String text) =>
    tester.getCenter(find.text(text));

final TargetPlatformVariant android = TargetPlatformVariant.only(
  TargetPlatform.android,
);

/// Pushes a blob from 'send' and holds it at [progress] via predictive back.
Future<GlobalKey<NavigatorState>> holdCovered(
  WidgetTester tester,
  double progress, {
  Widget? incoming,
}) async {
  final nav = await pumpApp(tester, home: home());
  nav.currentState!.push(
    TransitionPageRoute<void>(
      transition: RouteTransitions.blob(origin: sendRect, color: Colors.pink),
      builder: (_) => incoming ?? const Screen(label: 'detail'),
    ),
  );
  await tester.pumpAndSettle();
  await sendBackGesture(tester, 'startBackGesture');
  await sendBackGesture(tester, 'updateBackGestureProgress', 1 - progress);
  await tester.pump();
  return nav;
}

void main() {
  testWidgets('at rest nothing is displaced', (tester) async {
    await pumpApp(tester, home: home());
    expect(centerOf(tester, 'far'), farRect.center);
    expect(opacityOf(tester, 'far'), 1);
  });

  testWidgets('siblings move away from the origin, nearest first', (
    tester,
  ) async {
    await holdCovered(tester, 0.3);
    final Offset near = centerOf(tester, 'near');
    final Offset far = centerOf(tester, 'far');
    // Both pushed away from the send tile...
    expect(
      (near - sendRect.center).distance,
      greaterThan((nearRect.center - sendRect.center).distance),
    );
    // ...and the nearer one has moved further at this point in the wave.
    expect(
      (near - nearRect.center).distance,
      greaterThan((far - farRect.center).distance),
    );
    // Recede keeps full opacity (the covering transition dims the page).
    expect(opacityOf(tester, 'near'), 1);
  }, variant: android);

  testWidgets('the source element hides while covered', (tester) async {
    await holdCovered(tester, 0.3);
    expect(opacityOf(tester, 'send'), 0);
  }, variant: android);

  testWidgets('the source stays fully visible until the shape covers it', (
    tester,
  ) async {
    // Any crossfade here shows as a blink right after the tap.
    await holdCovered(tester, 0.04);
    expect(opacityOf(tester, 'send'), 1);
  }, variant: android);

  testWidgets('fully covered siblings reach the recede state', (tester) async {
    await holdCovered(tester, 0.99); // at 1.0 the page is offstage
    expect(opacityOf(tester, 'far'), 1);
    final Offset moved = centerOf(tester, 'far') - farRect.center;
    expect(moved.distance, closeTo(24, 1e-6));
    final Size size = tester.getSize(
      find
          .ancestor(of: find.text('far'), matching: find.byType(ColoredBox))
          .first,
    );
    // getSize is layout size; check the painted size via the rect instead.
    final Rect painted = tester.getRect(
      find
          .ancestor(of: find.text('far'), matching: find.byType(ColoredBox))
          .first,
    );
    expect(size, farRect.size);
    expect(painted.width / farRect.width, closeTo(0.94, 1e-6));
  }, variant: android);

  testWidgets('popping returns every element exactly to rest', (tester) async {
    final nav = await holdCovered(tester, 0.6);
    await sendBackGesture(tester, 'commitBackGesture');
    await tester.pumpAndSettle();
    expect(find.text('detail'), findsNothing);
    for (final (String label, Rect rect) in const [
      ('send', sendRect),
      ('near', nearRect),
      ('far', farRect),
    ]) {
      expect(centerOf(tester, label), rect.center);
      expect(opacityOf(tester, label), 1);
    }
    expect(nav.currentState!.canPop(), isFalse);
  }, variant: android);

  testWidgets('incoming elements rise in, top to bottom', (tester) async {
    await holdCovered(
      tester,
      0.55,
      incoming: const Stack(
        children: [
          Positioned(
            left: 0,
            top: 20,
            child: TransitionReaction(child: Text('top row')),
          ),
          Positioned(
            left: 0,
            top: 540,
            child: TransitionReaction(child: Text('bottom row')),
          ),
        ],
      ),
    );
    // Mid-arrival: the top row is further along than the bottom row.
    expect(
      opacityOf(tester, 'top row'),
      greaterThan(opacityOf(tester, 'bottom row')),
    );
    expect(tester.getTopLeft(find.text('bottom row')).dy, greaterThan(540));
  }, variant: android);

  testWidgets('the first frame after a push does not jump the page '
      'underneath', (tester) async {
    // Flutter builds a new route once offstage at full progress to measure
    // it. That frame must not leak onto the visible page below.
    final nav = await pumpApp(tester, home: home());
    nav.currentState!.push(
      TransitionPageRoute<void>(
        transition: RouteTransitions.blob(origin: sendRect, color: Colors.pink),
        builder: (_) => const Screen(label: 'detail'),
      ),
    );
    await tester.pump(); // the offstage measuring frame
    expect(centerOf(tester, 'far'), farRect.center);
    expect(opacityOf(tester, 'send'), 1);
    // No dimming of the page underneath either.
    final Iterable<ColoredBox> dims = tester
        .widgetList<ColoredBox>(find.byType(ColoredBox))
        .where(
          (box) => box.color.r == 0 && box.color.g == 0 && box.color.b == 0,
        );
    expect(dims.every((box) => box.color.a == 0), isTrue);
  });

  testWidgets('reduced motion leaves elements still', (tester) async {
    final nav = await pumpApp(tester, home: home(), disableAnimations: true);
    nav.currentState!.push(
      TransitionPageRoute<void>(
        transition: RouteTransitions.blob(origin: sendRect),
        builder: (_) => const Screen(label: 'detail'),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 5));
    expect(centerOf(tester, 'far'), farRect.center);
  });
}
