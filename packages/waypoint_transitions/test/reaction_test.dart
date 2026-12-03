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

/// How much the element around [text] is scaled now, from its painted
/// width against its laid-out width.
double scaleOf(WidgetTester tester, String text) {
  final Finder box = find
      .ancestor(of: find.text(text), matching: find.byType(ColoredBox))
      .first;
  return tester.getRect(box).width / tester.getSize(box).width;
}

final TargetPlatformVariant android = TargetPlatformVariant.only(
  TargetPlatform.android,
);

/// Pushes a blob from 'send' and holds it at [progress] via predictive back.
Future<GlobalKey<NavigatorState>> holdCovered(
  WidgetTester tester,
  double progress, {
  Widget? incoming,
  RouteTransition? transition,
}) async {
  final nav = await pumpApp(tester, home: home());
  nav.currentState!.push(
    TransitionPageRoute<void>(
      transition:
          transition ??
          RouteTransitions.blob(origin: sendRect, color: Colors.pink),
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

  testWidgets('siblings recede in place as one group, nearest first', (
    tester,
  ) async {
    await holdCovered(tester, 0.3);
    // Material's unified direction: nothing flies off on its own...
    expect(centerOf(tester, 'near'), nearRect.center);
    expect(centerOf(tester, 'far'), farRect.center);
    // ...they shrink back, the nearer one further along the wave.
    expect(scaleOf(tester, 'near'), lessThan(1));
    expect(scaleOf(tester, 'near'), lessThan(scaleOf(tester, 'far')));
    // Recede keeps full opacity (the covering transition dims the page).
    expect(opacityOf(tester, 'near'), 1);
  }, variant: android);

  testWidgets('spread: siblings are pushed away from the origin', (
    tester,
  ) async {
    await holdCovered(
      tester,
      0.3,
      transition: RouteTransitions.blob(
        origin: sendRect,
        color: Colors.pink,
      ).copyWith(reaction: const ReactionField.radial(spread: true)),
    );
    expect(
      (centerOf(tester, 'near') - sendRect.center).distance,
      greaterThan((nearRect.center - sendRect.center).distance),
    );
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
    expect(moved.distance, closeTo(0, 1e-6)); // receded in place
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

  group('each transition moves elements its own way', () {
    // A grid of tiles, none at an origin.
    const Rect left = Rect.fromLTWH(40, 260, 120, 80);
    const Rect right = Rect.fromLTWH(640, 260, 120, 80);
    const Rect top = Rect.fromLTWH(340, 40, 120, 80);
    const Rect bottom = Rect.fromLTWH(340, 480, 120, 80);
    final Map<String, Rect> tiles = {
      'left': left,
      'right': right,
      'top': top,
      'bottom': bottom,
    };

    Widget grid() => Stack(
      children: [
        for (final MapEntry<String, Rect> t in tiles.entries)
          Positioned.fromRect(
            rect: t.value,
            child: TransitionReaction(
              child: ColoredBox(
                color: Colors.teal,
                child: Center(child: Text(t.key)),
              ),
            ),
          ),
      ],
    );

    Future<Map<String, Offset>> movedAt(
      WidgetTester tester,
      RouteTransition transition,
      double progress,
    ) async {
      final nav = await pumpApp(tester, home: grid());
      nav.currentState!.push(
        TransitionPageRoute<void>(
          transition: transition,
          builder: (_) => const Screen(label: 'detail'),
        ),
      );
      await tester.pumpAndSettle();
      await sendBackGesture(tester, 'startBackGesture');
      await sendBackGesture(tester, 'updateBackGestureProgress', 1 - progress);
      await tester.pump();
      return {
        for (final MapEntry<String, Rect> t in tiles.entries)
          t.key: centerOf(tester, t.key) - t.value.center,
      };
    }

    testWidgets('liquid swipe from the end pushes towards the start, '
        'nearest the edge first', (tester) async {
      final Map<String, Offset> m = await movedAt(
        tester,
        RouteTransitions.liquidSwipe(),
        0.3,
      );
      for (final Offset d in m.values) {
        expect(d.dx, lessThanOrEqualTo(0));
        expect(d.dy, closeTo(0, 1e-6));
      }
      expect(m['right']!.dx, lessThan(m['left']!.dx));
    }, variant: android);

    testWidgets('liquid swipe does not hide its launch button', (tester) async {
      final nav = await pumpApp(tester, home: home());
      nav.currentState!.push(
        TransitionPageRoute<void>(
          transition: RouteTransitions.liquidSwipe(origin: sendRect),
          builder: (_) => const Screen(label: 'detail'),
        ),
      );
      await tester.pumpAndSettle();
      await sendBackGesture(tester, 'startBackGesture');
      await sendBackGesture(tester, 'updateBackGestureProgress', 0.6);
      await tester.pump();
      expect(opacityOf(tester, 'send'), 1);
    }, variant: android);

    testWidgets('drip presses down, top first', (tester) async {
      final Map<String, Offset> m = await movedAt(
        tester,
        RouteTransitions.drip(),
        0.3,
      );
      for (final Offset d in m.values) {
        expect(d.dy, greaterThanOrEqualTo(0));
        expect(d.dx, closeTo(0, 1e-6));
      }
      expect(m['top']!.dy, greaterThan(m['bottom']!.dy));
    }, variant: android);

    testWidgets('fill lifts up, bottom first', (tester) async {
      final Map<String, Offset> m = await movedAt(
        tester,
        RouteTransitions.liquidFill(),
        0.3,
      );
      for (final Offset d in m.values) {
        expect(d.dy, lessThanOrEqualTo(0));
      }
      expect(m['bottom']!.dy, lessThan(m['top']!.dy));
    }, variant: android);

    testWidgets('fade settles everything in place together', (tester) async {
      final Map<String, Offset> m = await movedAt(
        tester,
        RouteTransitions.fade(),
        0.5,
      );
      for (final Offset d in m.values) {
        expect(d.distance, closeTo(0, 1e-6));
      }
      final Rect painted = tester.getRect(
        find
            .ancestor(of: find.text('left'), matching: find.byType(ColoredBox))
            .first,
      );
      expect(painted.width, lessThan(left.width));
    }, variant: android);
  });

  testWidgets('elements inside a nested navigator react when a page covers '
      'the route that holds it (tabs under a root push)', (tester) async {
    final nav = await pumpApp(
      tester,
      // The app's page holds a nested Navigator (like a tab), whose page
      // holds the reacting tiles.
      home: Navigator(
        onGenerateRoute: (_) =>
            TransitionPageRoute<void>(builder: (_) => home()),
      ),
    );
    // Push on the ROOT navigator, above the nested one.
    nav.currentState!.push(
      TransitionPageRoute<void>(
        transition: RouteTransitions.blob(origin: sendRect, color: Colors.pink),
        builder: (_) => const Screen(label: 'detail'),
      ),
    );
    await tester.pumpAndSettle();
    await sendBackGesture(tester, 'startBackGesture');
    await sendBackGesture(tester, 'updateBackGestureProgress', 0.5);
    await tester.pump();
    expect(scaleOf(tester, 'far'), lessThan(1));
    expect(opacityOf(tester, 'send'), 0);

    await sendBackGesture(tester, 'commitBackGesture');
    await tester.pumpAndSettle();
    expect(centerOf(tester, 'far'), farRect.center);
    expect(opacityOf(tester, 'send'), 1);
  }, variant: android);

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
