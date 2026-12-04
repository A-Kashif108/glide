// Pushes are deliberately not awaited: tests pump frames while they run.
// ignore_for_file: unawaited_futures

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:glide_transitions/glide_transitions.dart';

import 'helpers.dart';

final TargetPlatformVariant _ios = TargetPlatformVariant.only(
  TargetPlatform.iOS,
);

TransitionPageRoute<void> _fade({Widget? child}) => TransitionPageRoute<void>(
  transition: RouteTransitions.fade().withTiming(
    duration: const Duration(milliseconds: 300),
    curve: Curves.easeInOut,
  ),
  builder: (_) => Screen(label: 'b', child: child),
);

int _flights(WidgetTester tester) =>
    find.byKey(SharedElement.flightKey, skipOffstage: false).evaluate().length;

void main() {
  testWidgets('a back swipe catches a page mid-push where it is, and can '
      'pop it', (tester) async {
    final nav = await pumpApp(tester);
    final route = _fade();
    nav.currentState!.push(route);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    final double shown = route.progress.value;
    expect(shown, inExclusiveRange(0.05, 0.95));

    final TestGesture gesture = await tester.startGesture(const Offset(5, 300));
    await gesture.moveBy(const Offset(30, 0)); // past the touch slop
    await tester.pump();
    // Caught where it was (minus what the finger moved), not snapped to
    // its linear value or to fully shown.
    expect(route.progress.value, closeTo(shown, 0.05));
    for (int i = 0; i < 10; i++) {
      await gesture.moveBy(const Offset(40, 0));
      await tester.pump();
    }
    await gesture.up();
    await tester.pumpAndSettle();
    expect(route.isActive, isFalse);
    expect(find.text('b'), findsNothing);
  }, variant: _ios);

  testWidgets('the page underneath takes taps as soon as the swipe is '
      'released, while the popped page is still leaving', (tester) async {
    int taps = 0;
    final nav = await pumpApp(
      tester,
      home: Center(
        child: ElevatedButton(
          onPressed: () => taps++,
          child: const Text('tap me'),
        ),
      ),
    );
    final route = TransitionPageRoute<void>(
      transition: RouteTransitions.slide(),
      builder: (_) => const Screen(label: 'b'),
    );
    nav.currentState!.push(route);
    await tester.pumpAndSettle();
    // A quick flick a third of the way: it pops and still has most of the
    // way to go.
    await tester.timedDragFrom(
      const Offset(5, 300),
      const Offset(260, 0),
      const Duration(milliseconds: 80),
    );
    await tester.pump(const Duration(milliseconds: 16));
    expect(
      route.animation!.status,
      AnimationStatus.reverse,
      reason: 'still animating out',
    );
    expect(nav.currentState!.userGestureInProgress, isFalse);
    await tester.tap(find.text('tap me'), warnIfMissed: false);
    await tester.pump();
    expect(taps, 1);
    await tester.pumpAndSettle();
  }, variant: _ios);

  testWidgets(
    'Android back caught mid-push starts from where the page is',
    (tester) async {
      final nav = await pumpApp(tester);
      final route = _fade();
      nav.currentState!.push(route);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 100));
      final double shown = route.progress.value;
      await sendBackGesture(tester, 'startBackGesture');
      await tester.pump();
      expect(route.progress.value, closeTo(shown, 0.02));
      await sendBackGesture(tester, 'updateBackGestureProgress', 0.5);
      await tester.pump();
      expect(route.progress.value, closeTo(shown * 0.5, 0.02));
      await sendBackGesture(tester, 'commitBackGesture');
      await tester.pumpAndSettle();
      expect(route.isActive, isFalse);
    },
    variant: TargetPlatformVariant.only(TargetPlatform.android),
  );

  testWidgets('back mid-push reverses from where the page is', (tester) async {
    final nav = await pumpApp(tester);
    final route = _fade();
    nav.currentState!.push(route);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 150));
    final double shown = route.progress.value;
    nav.currentState!.pop();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 16));
    expect(route.progress.value, lessThan(shown));
    expect(route.progress.value, greaterThan(shown - 0.2));
    await tester.pumpAndSettle();
    expect(route.isActive, isFalse);
  });

  testWidgets('a shared element flight caught mid-push lands, with nothing '
      'left in the air', (tester) async {
    const Widget box = SizedBox(
      width: 50,
      height: 50,
      child: ColoredBox(color: Colors.blue),
    );
    final nav = await pumpApp(
      tester,
      home: const Align(
        alignment: Alignment.topLeft,
        child: SharedElement(tag: 'x', child: box),
      ),
    );
    final route = _fade(
      child: const Align(
        alignment: Alignment.bottomRight,
        child: SharedElement(tag: 'x', child: box),
      ),
    );
    nav.currentState!.push(route);
    await tester.pump();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 80));
    expect(_flights(tester), 1);
    await sendBackGesture(tester, 'startBackGesture');
    await tester.pump();
    await sendBackGesture(tester, 'updateBackGestureProgress', 0.3);
    await tester.pump();
    await sendBackGesture(tester, 'commitBackGesture');
    await tester.pumpAndSettle();
    expect(route.isActive, isFalse);
    expect(_flights(tester), 0);
  }, variant: TargetPlatformVariant.only(TargetPlatform.android));
}
