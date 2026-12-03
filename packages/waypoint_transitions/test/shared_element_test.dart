// Pushes are deliberately not awaited: tests pump frames while they run.
// ignore_for_file: unawaited_futures

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:waypoint_transitions/waypoint_transitions.dart';

import 'helpers.dart';

final TargetPlatformVariant android = TargetPlatformVariant.only(
  TargetPlatform.android,
);

const Rect smallRect = Rect.fromLTWH(100, 100, 50, 50);
const Rect bigRect = Rect.fromLTWH(0, 80, 300, 200);

/// A page with one shared element at [rect].
Widget page(String label, Rect rect, {double radius = 0, Color? color}) =>
    Screen(
      label: label,
      child: Stack(
        children: [
          Positioned.fromRect(
            rect: rect,
            child: SharedElement(
              tag: 'a',
              borderRadius: radius,
              color: color,
              child: Center(child: Text('$label element')),
            ),
          ),
        ],
      ),
    );

Finder flight() =>
    find.byWidgetPredicate((w) => w is Positioned && w.child is IgnorePointer);

bool shown(WidgetTester tester, String label) => tester
    .widget<Visibility>(
      find
          .ancestor(
            of: find.text('$label element').first,
            matching: find.byType(Visibility),
          )
          .first,
    )
    .visible;

Future<TransitionPageRoute<void>> pushDetail(
  WidgetTester tester,
  GlobalKey<NavigatorState> nav, {
  RouteTransition? transition,
  bool settle = true,
}) async {
  final route = TransitionPageRoute<void>(
    transition: transition ?? RouteTransitions.fade(),
    builder: (_) => page('detail', bigRect, color: Colors.blue),
  );
  nav.currentState!.push(route);
  if (settle) await tester.pumpAndSettle();
  return route;
}

void expectSettled(WidgetTester tester) {
  expect(flight(), findsNothing);
}

void main() {
  testWidgets('push flies from the element to its match, then both show', (
    tester,
  ) async {
    final nav = await pumpApp(
      tester,
      home: page('home', smallRect, radius: 25, color: Colors.red),
    );
    final route = await pushDetail(tester, nav, settle: false);
    await tester.pump(); // the unseen measuring frame
    await tester.pump(); // the flight's first frame
    expect(flight(), findsOneWidget);
    expect(shown(tester, 'home'), isFalse);
    expect(shown(tester, 'detail'), isFalse);
    await tester.pump(const Duration(milliseconds: 100));
    final double t = route.progress.value;
    expect(t, inExclusiveRange(0, 1));
    expect(
      tester.getRect(flight()),
      rectMoreOrLessEquals(Rect.lerp(smallRect, bigRect, t)!, epsilon: 0.5),
    );
    await tester.pumpAndSettle();
    expectSettled(tester);
    expect(shown(tester, 'detail'), isTrue);
  });

  for (final (String name, RouteTransition transition) in [
    ('slide', RouteTransitions.slide()),
    ('shared axis', RouteTransitions.sharedAxis(SharedAxis.horizontal)),
  ]) {
    testWidgets('push lands exactly where the element rests: $name', (
      tester,
    ) async {
      final nav = await pumpApp(tester, home: page('home', smallRect));
      // The new page moves as it arrives, and its element rises in.
      nav.currentState!.push(
        TransitionPageRoute<void>(
          transition: transition,
          builder: (_) => Screen(
            label: 'detail',
            child: Stack(
              children: [
                Positioned.fromRect(
                  rect: bigRect,
                  child: const SharedElement(
                    tag: 'a',
                    child: Center(child: Text('detail element')),
                  ).reactToTransitions(),
                ),
              ],
            ),
          ),
        ),
      );
      Rect? last;
      for (int i = 0; i < 60; i++) {
        await tester.pump(const Duration(milliseconds: 16));
        if (flight().evaluate().isEmpty) {
          if (last != null) break;
          continue;
        }
        last = tester.getRect(flight());
      }
      await tester.pumpAndSettle();
      final Rect rest = tester.getRect(
        find
            .ancestor(
              of: find.text('detail element'),
              matching: find.byType(SharedElement),
            )
            .first,
      );
      expect(rest, bigRect);
      // The flight's last frame is where the element then shows: no jump.
      expect(last, isNotNull);
      expect(
        last!.topLeft - rest.topLeft,
        offsetMoreOrLessEquals(Offset.zero, epsilon: 2),
      );
    });
  }

  testWidgets('predictive back carries it: exact at 0, 0.5 and 1, and a '
      'cancel lands it home', (tester) async {
    final nav = await pumpApp(tester, home: page('home', smallRect));
    await pushDetail(tester, nav);
    await sendBackGesture(tester, 'startBackGesture');
    await tester.pump();
    expect(tester.getRect(flight()), rectMoreOrLessEquals(bigRect));
    for (final double back in [0.5, 1.0]) {
      await sendBackGesture(tester, 'updateBackGestureProgress', back);
      await tester.pump();
      expect(
        tester.getRect(flight()),
        rectMoreOrLessEquals(Rect.lerp(bigRect, smallRect, back)!),
        reason: 'back $back',
      );
    }
    await sendBackGesture(tester, 'updateBackGestureProgress', 0.2);
    await sendBackGesture(tester, 'cancelBackGesture');
    await tester.pumpAndSettle();
    expectSettled(tester);
    expect(shown(tester, 'detail'), isTrue);
  }, variant: android);

  testWidgets('pop flies back to where it rested, though the page '
      'underneath is displaced', (tester) async {
    final nav = await pumpApp(tester, home: page('home', smallRect));
    await pushDetail(tester, nav, transition: RouteTransitions.parallax());
    nav.currentState!.pop();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 1));
    await tester.pumpAndSettle();
    expectSettled(tester);
    expect(shown(tester, 'home'), isTrue);
  });

  testWidgets('pop flies to the rest rect: pinned mid-pop', (tester) async {
    final nav = await pumpApp(tester, home: page('home', smallRect));
    await pushDetail(tester, nav, transition: RouteTransitions.parallax());
    await sendBackGesture(tester, 'startBackGesture');
    await sendBackGesture(tester, 'updateBackGestureProgress', 1);
    await tester.pump();
    // Fully back: exactly where the element rests, not where the shifted
    // page underneath has it now.
    expect(tester.getRect(flight()), rectMoreOrLessEquals(smallRect));
    await sendBackGesture(tester, 'commitBackGesture');
    await tester.pumpAndSettle();
    expectSettled(tester);
    expect(shown(tester, 'home'), isTrue);
  }, variant: android);

  testWidgets('pop mid-push turns the flight around', (tester) async {
    final nav = await pumpApp(tester, home: page('home', smallRect));
    await pushDetail(tester, nav, settle: false);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 80));
    expect(flight(), findsOneWidget);
    nav.currentState!.pop();
    await tester.pumpAndSettle();
    expectSettled(tester);
    expect(shown(tester, 'home'), isTrue);
  });

  testWidgets('a route removed mid-flight leaves nothing behind', (
    tester,
  ) async {
    final nav = await pumpApp(tester, home: page('home', smallRect));
    final route = await pushDetail(tester, nav, settle: false);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 80));
    nav.currentState!.removeRoute(route);
    await tester.pumpAndSettle();
    expectSettled(tester);
    expect(shown(tester, 'home'), isTrue);
  });

  testWidgets('another push mid-flight: the first flight still ends', (
    tester,
  ) async {
    final nav = await pumpApp(tester, home: page('home', smallRect));
    await pushDetail(tester, nav, settle: false);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 80));
    nav.currentState!.push(
      TransitionPageRoute<void>(builder: (_) => const Screen(label: 'third')),
    );
    await tester.pumpAndSettle();
    expectSettled(tester);
    expect(find.text('third'), findsOneWidget);
  });

  testWidgets('reduced motion: no flight', (tester) async {
    final nav = await pumpApp(
      tester,
      home: page('home', smallRect),
      disableAnimations: true,
    );
    await pushDetail(tester, nav, settle: false);
    await tester.pump();
    await tester.pump();
    expect(flight(), findsNothing);
    await tester.pumpAndSettle();
  });

  testWidgets('no match on the other page: no flight, nothing hidden', (
    tester,
  ) async {
    final nav = await pumpApp(tester, home: page('home', smallRect));
    nav.currentState!.push(
      TransitionPageRoute<void>(builder: (_) => const Screen(label: 'plain')),
    );
    await tester.pump();
    await tester.pump();
    expect(flight(), findsNothing);
    expect(shown(tester, 'home'), isTrue);
    await tester.pumpAndSettle();
  });

  testWidgets('it crosses navigators: from inside a tab to a page above', (
    tester,
  ) async {
    final inner = GlobalKey<NavigatorState>();
    final nav = await pumpApp(
      tester,
      home: Column(
        children: [
          Expanded(
            child: Navigator(
              key: inner,
              onGenerateRoute: (_) => TransitionPageRoute<void>(
                builder: (_) => page('tab', smallRect),
              ),
            ),
          ),
          const SizedBox(height: 60, child: Text('tab bar')),
        ],
      ),
    );
    await pushDetail(tester, nav, settle: false);
    await tester.pump();
    await tester.pump();
    expect(flight(), findsOneWidget);
    // Drawn in the root navigator's overlay: above the tab bar.
    final OverlayState overlay = tester.state<OverlayState>(
      find.ancestor(of: flight(), matching: find.byType(Overlay)).first,
    );
    expect(overlay, same(nav.currentState!.overlay));
    await tester.pumpAndSettle();
    expectSettled(tester);
  });

  testWidgets('a flight inside a tab stays in the tab\'s overlay', (
    tester,
  ) async {
    final inner = GlobalKey<NavigatorState>();
    await pumpApp(
      tester,
      home: Column(
        children: [
          Expanded(
            child: Navigator(
              key: inner,
              onGenerateRoute: (_) => TransitionPageRoute<void>(
                builder: (_) => page('tab', smallRect),
              ),
            ),
          ),
          const SizedBox(height: 60, child: Text('tab bar')),
        ],
      ),
    );
    inner.currentState!.push(
      TransitionPageRoute<void>(
        transition: RouteTransitions.fade(),
        builder: (_) => page('detail', bigRect),
      ),
    );
    await tester.pump();
    await tester.pump();
    final OverlayState overlay = tester.state<OverlayState>(
      find.ancestor(of: flight(), matching: find.byType(Overlay)).first,
    );
    expect(overlay, same(inner.currentState!.overlay));
    await tester.pumpAndSettle();
    expectSettled(tester);
  });

  testWidgets('two elements with one tag on a page are an error', (
    tester,
  ) async {
    final nav = await pumpApp(
      tester,
      home: const Screen(
        label: 'home',
        child: Column(
          children: [
            SharedElement(tag: 'a', child: Text('one')),
            SharedElement(tag: 'a', child: Text('two')),
          ],
        ),
      ),
    );
    nav.currentState!.push(
      TransitionPageRoute<void>(
        builder: (_) => const SharedElement(tag: 'a', child: Text('three')),
      ),
    );
    await tester.pump();
    await tester.pump();
    expect(tester.takeException(), isA<FlutterError>());
  });

  testWidgets('clean fades: with a container, the old content is gone '
      'before the new appears', (tester) async {
    final nav = await pumpApp(
      tester,
      home: page('home', smallRect, color: Colors.red),
    );
    await pushDetail(tester, nav);
    await sendBackGesture(tester, 'startBackGesture');
    double opacityIn(String label) {
      final Finder copies = find.descendant(
        of: flight(),
        matching: find.text('$label element'),
      );
      if (copies.evaluate().isEmpty) return 0;
      return tester
          .widget<Opacity>(
            find.ancestor(of: copies, matching: find.byType(Opacity)).first,
          )
          .opacity;
    }

    // Progress runs from the detail page (1) back to home (0).
    for (final double back in [0.1, 0.5, 0.65, 0.9]) {
      await sendBackGesture(tester, 'updateBackGestureProgress', back);
      await tester.pump();
      final double home = opacityIn('home');
      final double detail = opacityIn('detail');
      expect(home == 0 || detail == 0, isTrue, reason: 'at $back');
    }
    await sendBackGesture(tester, 'cancelBackGesture');
    await tester.pumpAndSettle();
  }, variant: android);
}
