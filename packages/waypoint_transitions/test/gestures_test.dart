// Pushes are deliberately not awaited: tests pump frames while they run.
// ignore_for_file: unawaited_futures

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:waypoint_transitions/waypoint_transitions.dart';

import 'helpers.dart';

final TargetPlatformVariant ios = TargetPlatformVariant.only(
  TargetPlatform.iOS,
);

Future<TransitionPageRoute<void>> pushB(
  WidgetTester tester,
  GlobalKey<NavigatorState> nav, {
  RouteTransition? transition,
  Widget? child,
}) async {
  final route = TransitionPageRoute<void>(
    transition: transition ?? RouteTransitions.slide(),
    builder: (_) => Screen(label: 'b', child: child),
  );
  nav.currentState!.push(route);
  await tester.pumpAndSettle();
  return route;
}

void main() {
  testWidgets('iOS default: edge swipe past halfway pops', (tester) async {
    final nav = await pumpApp(tester);
    final route = await pushB(tester, nav);
    await tester.timedDragFrom(
      const Offset(5, 300),
      const Offset(500, 0),
      const Duration(seconds: 1),
    );
    await tester.pumpAndSettle();
    expect(find.text('b'), findsNothing);
    expect(route.isActive, isFalse);
    expect(nav.currentState!.userGestureInProgress, isFalse);
  }, variant: ios);

  testWidgets('the page tracks the finger linearly mid-drag', (tester) async {
    final nav = await pumpApp(tester);
    final route = await pushB(tester, nav);
    final double rest = xOf(tester, 'b');
    final TestGesture gesture = await tester.startGesture(const Offset(5, 300));
    for (int i = 0; i < 10; i++) {
      await gesture.moveBy(const Offset(40, 0));
      await tester.pump();
    }
    // 400px moved minus the touch slop.
    expect(xOf(tester, 'b') - rest, closeTo(400, 30));
    expect(route.animation!.value, closeTo(0.5, 0.05));
    await gesture.up();
    await tester.pumpAndSettle();
  }, variant: ios);

  testWidgets('a short slow swipe settles back', (tester) async {
    final nav = await pumpApp(tester);
    final route = await pushB(tester, nav);
    await tester.timedDragFrom(
      const Offset(5, 300),
      const Offset(150, 0),
      const Duration(seconds: 1),
    );
    await tester.pumpAndSettle();
    expect(find.text('b'), findsOneWidget);
    expect(route.animation!.value, 1);
    expect(nav.currentState!.userGestureInProgress, isFalse);
  }, variant: ios);

  testWidgets('a short fast fling pops', (tester) async {
    final nav = await pumpApp(tester);
    await pushB(tester, nav);
    await tester.timedDragFrom(
      const Offset(5, 300),
      const Offset(150, 0),
      const Duration(milliseconds: 50),
    );
    await tester.pumpAndSettle();
    expect(find.text('b'), findsNothing);
  }, variant: ios);

  testWidgets('a swipe starting away from the edge does nothing', (
    tester,
  ) async {
    final nav = await pumpApp(tester);
    final route = await pushB(tester, nav);
    await tester.timedDragFrom(
      const Offset(300, 300),
      const Offset(400, 0),
      const Duration(seconds: 1),
    );
    await tester.pumpAndSettle();
    expect(route.isActive, isTrue);
  }, variant: ios);

  testWidgets(
    'Android has no swipe by default',
    (tester) async {
      final nav = await pumpApp(tester);
      final route = await pushB(tester, nav);
      await tester.timedDragFrom(
        const Offset(5, 300),
        const Offset(600, 0),
        const Duration(seconds: 1),
      );
      await tester.pumpAndSettle();
      expect(route.isActive, isTrue);
    },
    variant: TargetPlatformVariant.only(TargetPlatform.android),
  );

  testWidgets('RTL: the edge swipe starts on the right and moves left', (
    tester,
  ) async {
    final nav = await pumpApp(tester, direction: TextDirection.rtl);
    await pushB(tester, nav);
    await tester.timedDragFrom(
      const Offset(795, 300),
      const Offset(-500, 0),
      const Duration(seconds: 1),
    );
    await tester.pumpAndSettle();
    expect(find.text('b'), findsNothing);
  }, variant: ios);

  testWidgets('anywhere swipe works from the middle of the page', (
    tester,
  ) async {
    final nav = await pumpApp(tester);
    await pushB(
      tester,
      nav,
      transition: RouteTransitions.slide().withGestures(const [
        BackGesture.anywhere(),
      ]),
    );
    await tester.timedDragFrom(
      const Offset(300, 300),
      const Offset(450, 0),
      const Duration(seconds: 1),
    );
    await tester.pumpAndSettle();
    expect(find.text('b'), findsNothing);
  });

  testWidgets('a drag the non-dismiss way is left to an ancestor PageView', (
    tester,
  ) async {
    final controller = PageController();
    final nav = GlobalKey<NavigatorState>();
    await tester.pumpWidget(
      MaterialApp(
        home: PageView(
          controller: controller,
          children: [
            Navigator(
              key: nav,
              onGenerateRoute: (_) => MaterialPageRoute<void>(
                builder: (_) => const Screen(label: 'home'),
              ),
            ),
            const Screen(label: 'second tab'),
          ],
        ),
      ),
    );
    await pushB(
      tester,
      nav,
      transition: RouteTransitions.slide().withGestures(const [
        BackGesture.anywhere(),
      ]),
    );
    await tester.timedDragFrom(
      const Offset(600, 300),
      const Offset(-500, 0),
      const Duration(milliseconds: 500),
    );
    await tester.pumpAndSettle();
    // The PageView got the drag. (It disposes the off-screen Navigator, so
    // the route itself can't be inspected afterwards.)
    expect(controller.page, 1);
  });

  testWidgets('a horizontal scrollable inside the page scrolls first', (
    tester,
  ) async {
    final nav = await pumpApp(tester);
    final ScrollController scroll = ScrollController(initialScrollOffset: 600);
    addTearDown(scroll.dispose);
    final route = await pushB(
      tester,
      nav,
      transition: RouteTransitions.slide().withGestures(const [
        BackGesture.anywhere(),
      ]),
      child: ListView(
        controller: scroll,
        scrollDirection: Axis.horizontal,
        children: [
          for (int i = 0; i < 40; i++)
            SizedBox(width: 100, child: Text('item $i')),
        ],
      ),
    );
    await tester.timedDragFrom(
      const Offset(300, 300),
      const Offset(400, 0),
      const Duration(seconds: 1),
    );
    await tester.pumpAndSettle();
    expect(scroll.offset, lessThan(600));
    expect(route.isActive, isTrue);
    expect(route.animation!.value, 1);
  });

  testWidgets('a scrollable at its edge hands the drag over to the page', (
    tester,
  ) async {
    final nav = await pumpApp(tester);
    final route = await pushB(
      tester,
      nav,
      transition: RouteTransitions.slide().withGestures(const [
        BackGesture.anywhere(),
      ]),
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          for (int i = 0; i < 40; i++)
            SizedBox(width: 100, child: Text('item $i')),
        ],
      ),
    );
    final TestGesture gesture = await tester.startGesture(
      const Offset(200, 300),
    );
    for (int i = 0; i < 26; i++) {
      await gesture.moveBy(const Offset(20, 0));
      await tester.pump(const Duration(milliseconds: 16));
    }
    // The list is at its start, so the page follows the finger, past the
    // halfway point.
    expect(route.animation!.value, lessThan(0.45));
    await gesture.up();
    await tester.pumpAndSettle();
    expect(route.isActive, isFalse);
  });

  testWidgets('pushing a pulled page back gives the drag back to the list', (
    tester,
  ) async {
    final nav = await pumpApp(tester);
    final ScrollController scroll = ScrollController();
    addTearDown(scroll.dispose);
    final route = await pushB(
      tester,
      nav,
      transition: RouteTransitions.slide(
        from: TransitionEdge.bottom,
      ).withGestures(const [BackGesture.dragToDismiss()]),
      child: ListView(
        controller: scroll,
        children: [
          for (int i = 0; i < 40; i++)
            SizedBox(height: 100, child: Text('item $i')),
        ],
      ),
    );
    final TestGesture gesture = await tester.startGesture(
      const Offset(400, 200),
    );
    for (int i = 0; i < 6; i++) {
      await gesture.moveBy(const Offset(0, 20));
      await tester.pump(const Duration(milliseconds: 16));
    }
    expect(route.animation!.value, lessThan(1));
    expect(scroll.offset, 0); // held still while the page is pulled
    for (int i = 0; i < 16; i++) {
      await gesture.moveBy(const Offset(0, -20));
      await tester.pump(const Duration(milliseconds: 16));
    }
    await gesture.up();
    await tester.pumpAndSettle();
    expect(route.isActive, isTrue);
    expect(route.animation!.value, 1);
    expect(scroll.offset, greaterThan(0)); // the rest of the drag scrolled
  });

  testWidgets('nested navigators: the inner page takes the edge swipe; at '
      'its root, the outer page does', (tester) async {
    final nav = await pumpApp(tester);
    final innerNav = GlobalKey<NavigatorState>();
    final outer = TransitionPageRoute<void>(
      transition: RouteTransitions.slide(),
      builder: (_) => Navigator(
        key: innerNav,
        onGenerateRoute: (_) => TransitionPageRoute<void>(
          builder: (_) => const Screen(label: 'inner 1'),
        ),
      ),
    );
    nav.currentState!.push(outer);
    await tester.pumpAndSettle();
    final inner = TransitionPageRoute<void>(
      transition: RouteTransitions.slide(),
      builder: (_) => const Screen(label: 'inner 2'),
    );
    innerNav.currentState!.push(inner);
    await tester.pumpAndSettle();

    Future<void> swipe() async {
      await tester.timedDragFrom(
        const Offset(5, 300),
        const Offset(600, 0),
        const Duration(milliseconds: 500),
      );
      await tester.pumpAndSettle();
    }

    await swipe();
    expect(inner.isActive, isFalse);
    expect(outer.isActive, isTrue);
    expect(find.text('inner 1'), findsOneWidget);
    await swipe();
    expect(outer.isActive, isFalse);
    expect(find.text('home'), findsOneWidget);
  }, variant: ios);

  testWidgets('drag to dismiss pops a modal', (tester) async {
    final nav = await pumpApp(tester);
    await pushB(
      tester,
      nav,
      transition: RouteTransitions.modal().withGestures(const [
        BackGesture.dragToDismiss(),
      ]),
    );
    await tester.timedDragFrom(
      const Offset(400, 100),
      const Offset(0, 400),
      const Duration(seconds: 1),
    );
    await tester.pumpAndSettle();
    expect(find.text('b'), findsNothing);
  });

  testWidgets('releasing at exactly fully dismissed pops cleanly', (
    tester,
  ) async {
    final nav = await pumpApp(tester);
    await pushB(tester, nav);
    await tester.timedDragFrom(
      const Offset(5, 300),
      const Offset(900, 0),
      const Duration(seconds: 2),
    );
    await tester.pumpAndSettle();
    expect(find.text('b'), findsNothing);
    expect(nav.currentState!.userGestureInProgress, isFalse);
    expect(tester.takeException(), isNull);
  }, variant: ios);

  testWidgets('a cancelled pointer settles and releases the gesture flag', (
    tester,
  ) async {
    final nav = await pumpApp(tester);
    final route = await pushB(tester, nav);
    final TestGesture gesture = await tester.startGesture(const Offset(5, 300));
    await gesture.moveBy(const Offset(100, 0));
    await tester.pump();
    await gesture.moveBy(const Offset(100, 0));
    await tester.pump();
    await gesture.cancel();
    await tester.pumpAndSettle();
    expect(route.isActive, isTrue);
    expect(route.animation!.value, 1);
    expect(nav.currentState!.userGestureInProgress, isFalse);
  }, variant: ios);

  testWidgets('removing the route mid-drag releases the gesture flag', (
    tester,
  ) async {
    final nav = await pumpApp(tester);
    final route = await pushB(tester, nav);
    final TestGesture gesture = await tester.startGesture(const Offset(5, 300));
    await gesture.moveBy(const Offset(100, 0));
    await tester.pump();
    await gesture.moveBy(const Offset(100, 0));
    await tester.pump();
    expect(nav.currentState!.userGestureInProgress, isTrue);

    nav.currentState!.removeRoute(route);
    await tester.pumpAndSettle();
    await gesture.up();
    await tester.pumpAndSettle();
    expect(nav.currentState!.userGestureInProgress, isFalse);
    expect(tester.takeException(), isNull);
  }, variant: ios);

  testWidgets('spring transitions settle after a gesture', (tester) async {
    final nav = await pumpApp(tester);
    await pushB(tester, nav, transition: RouteTransitions.slide().withSpring());
    await tester.timedDragFrom(
      const Offset(5, 300),
      const Offset(150, 0),
      const Duration(milliseconds: 40),
    );
    await tester.pumpAndSettle();
    expect(find.text('b'), findsNothing);
    expect(nav.currentState!.userGestureInProgress, isFalse);
  }, variant: ios);

  testWidgets('a push during a drag leaves the page fully shown', (
    tester,
  ) async {
    final nav = await pumpApp(tester);
    final route = await pushB(tester, nav);
    final TestGesture gesture = await tester.startGesture(const Offset(5, 300));
    for (int i = 0; i < 5; i++) {
      await gesture.moveBy(const Offset(60, 0));
      await tester.pump();
    }
    expect(route.animation!.value, lessThan(0.8));
    nav.currentState!.push(
      TransitionPageRoute<void>(builder: (_) => const Screen(label: 'c')),
    );
    await tester.pump();
    await gesture.up();
    await tester.pumpAndSettle();

    nav.currentState!.pop();
    await tester.pumpAndSettle();
    expect(route.isActive, isTrue);
    expect(route.animation!.value, 1);
    expect(nav.currentState!.userGestureInProgress, isFalse);
  }, variant: ios);

  testWidgets('a spring pop carries the finger velocity', (tester) async {
    Future<double> valueAfterRelease(Duration dragTime) async {
      final nav = await pumpApp(tester);
      final route = await pushB(
        tester,
        nav,
        transition: RouteTransitions.slide().withSpring(),
      );
      // Same distance both times (well past halfway, so both pop); only
      // the speed differs.
      await tester.timedDragFrom(
        const Offset(5, 300),
        const Offset(560, 0),
        dragTime,
      );
      await tester.pump(const Duration(milliseconds: 32));
      final double value = route.animation!.value;
      await tester.pumpAndSettle();
      return value;
    }

    final double slow = await valueAfterRelease(const Duration(seconds: 3));
    final double fast = await valueAfterRelease(
      const Duration(milliseconds: 150),
    );
    expect(fast, lessThan(slow));
  }, variant: ios);
}
