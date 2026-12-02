// ignore_for_file: unawaited_futures

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:waypoint_transitions/waypoint_transitions.dart';

import 'helpers.dart';

const Rect button = Rect.fromLTWH(600, 500, 120, 48);

/// Whether the point is inside the incoming page's clip right now.
bool revealed(WidgetTester tester, Offset point) {
  final RenderClipPath clip = tester.renderObject<RenderClipPath>(
    find
        .descendant(of: find.byType(Navigator), matching: find.byType(ClipPath))
        .last,
  );
  final Path path = clip.clipper!.getClip(clip.size);
  final Offset local = clip.globalToLocal(point);
  return path.contains(local);
}

void main() {
  for (final MapEntry<String, RouteTransition> preset in {
    'blob': RouteTransitions.blob(origin: button, color: Colors.pink),
    'circularReveal': RouteTransitions.circularReveal(origin: button),
  }.entries) {
    testWidgets('${preset.key} grows from the origin and shrinks back', (
      tester,
    ) async {
      final nav = await pumpApp(tester);
      nav.currentState!.push(
        TransitionPageRoute<void>(
          transition: preset.value,
          builder: (_) => const Screen(label: 'b'),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 40));
      // Early on: the button area is covered, the far corner is not.
      expect(revealed(tester, button.center), isTrue);
      expect(revealed(tester, const Offset(5, 5)), isFalse);

      await tester.pumpAndSettle();
      expect(find.text('b'), findsOneWidget);
      expect(tester.takeException(), isNull);

      nav.currentState!.pop();
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 380));
      expect(revealed(tester, const Offset(5, 5)), isFalse);
      await tester.pumpAndSettle();
      expect(find.text('b'), findsNothing);
    });
  }

  testWidgets(
    'blob is driven by predictive back like any transition',
    (tester) async {
      final nav = await pumpApp(tester);
      final route = TransitionPageRoute<void>(
        transition: RouteTransitions.blob(origin: button),
        builder: (_) => const Screen(label: 'b'),
      );
      nav.currentState!.push(route);
      await tester.pumpAndSettle();

      await sendBackGesture(tester, 'startBackGesture');
      await sendBackGesture(tester, 'updateBackGestureProgress', 0.7);
      await tester.pump();
      expect(route.animation!.value, closeTo(0.3, 1e-6));
      expect(revealed(tester, button.center), isTrue);
      expect(revealed(tester, const Offset(5, 5)), isFalse);

      await sendBackGesture(tester, 'commitBackGesture');
      await tester.pumpAndSettle();
      expect(find.text('b'), findsNothing);
    },
    variant: TargetPlatformVariant.only(TargetPlatform.android),
  );

  testWidgets('TransitionOrigin.of returns the widget global rect', (
    tester,
  ) async {
    late BuildContext buttonContext;
    await tester.pumpWidget(
      Directionality(
        textDirection: TextDirection.ltr,
        child: Stack(
          children: [
            Positioned(
              left: 30,
              top: 40,
              width: 100,
              height: 50,
              child: Builder(
                builder: (context) {
                  buttonContext = context;
                  return const SizedBox.expand();
                },
              ),
            ),
          ],
        ),
      ),
    );
    expect(
      TransitionOrigin.of(buttonContext),
      const Rect.fromLTWH(30, 40, 100, 50),
    );
  });

  group('fluid presets at 30% progress', () {
    Future<void> holdAt(
      WidgetTester tester,
      RouteTransition transition, {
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
      await sendBackGesture(tester, 'updateBackGestureProgress', 0.7);
      await tester.pump();
    }

    final TargetPlatformVariant android = TargetPlatformVariant.only(
      TargetPlatform.android,
    );

    testWidgets('morph covers the origin and grows towards the page', (
      tester,
    ) async {
      await holdAt(tester, RouteTransitions.morph(origin: button));
      expect(revealed(tester, button.center), isTrue);
      expect(revealed(tester, button.topLeft - const Offset(60, 60)), isTrue);
      expect(revealed(tester, const Offset(5, 5)), isFalse);
    }, variant: android);

    final Map<String, (TransitionEdge, TextDirection, Offset, Offset)> edges = {
      'end, LTR': (
        TransitionEdge.end,
        TextDirection.ltr,
        const Offset(795, 300),
        const Offset(5, 300),
      ),
      'end, RTL': (
        TransitionEdge.end,
        TextDirection.rtl,
        const Offset(5, 300),
        const Offset(795, 300),
      ),
      'start, LTR': (
        TransitionEdge.start,
        TextDirection.ltr,
        const Offset(5, 300),
        const Offset(795, 300),
      ),
      'bottom': (
        TransitionEdge.bottom,
        TextDirection.ltr,
        const Offset(400, 595),
        const Offset(400, 5),
      ),
      'top': (
        TransitionEdge.top,
        TextDirection.ltr,
        const Offset(400, 5),
        const Offset(400, 595),
      ),
    };
    for (final MapEntry<String, (TransitionEdge, TextDirection, Offset, Offset)>
        e
        in edges.entries) {
      testWidgets('liquid swipe from ${e.key}', (tester) async {
        final (
          TransitionEdge from,
          TextDirection dir,
          Offset near,
          Offset far,
        ) = e.value;
        await holdAt(
          tester,
          RouteTransitions.liquidSwipe(from: from),
          direction: dir,
        );
        expect(revealed(tester, near), isTrue);
        expect(revealed(tester, far), isFalse);
      }, variant: android);
    }

    testWidgets('drip pours from the top', (tester) async {
      await holdAt(tester, RouteTransitions.drip());
      expect(revealed(tester, const Offset(400, 20)), isTrue);
      expect(revealed(tester, const Offset(400, 590)), isFalse);
    }, variant: android);

    testWidgets('liquid fill rises from the bottom', (tester) async {
      await holdAt(tester, RouteTransitions.liquidFill());
      expect(revealed(tester, const Offset(400, 590)), isTrue);
      expect(revealed(tester, const Offset(400, 20)), isFalse);
    }, variant: android);

    testWidgets('shapeReveal uses the given path', (tester) async {
      await holdAt(
        tester,
        RouteTransitions.shapeReveal(
          path: (size, origin, t) =>
              Path()..addRect(Rect.fromLTWH(0, 0, size.width * t, size.height)),
        ),
      );
      expect(revealed(tester, const Offset(200, 300)), isTrue); // < 240
      expect(revealed(tester, const Offset(280, 300)), isFalse);
    }, variant: android);
  });

  for (final MapEntry<String, RouteTransition> preset in {
    'morph': RouteTransitions.morph(origin: button, color: Colors.teal),
    'liquidSwipe': RouteTransitions.liquidSwipe(color: Colors.purple),
    'drip': RouteTransitions.drip(color: Colors.red),
    'liquidFill': RouteTransitions.liquidFill(color: Colors.blue),
  }.entries) {
    testWidgets('${preset.key} pushes and pops cleanly', (tester) async {
      final nav = await pumpApp(tester);
      nav.currentState!.push(
        TransitionPageRoute<void>(
          transition: preset.value,
          builder: (_) => const Screen(label: 'b'),
        ),
      );
      for (int i = 0; i < 6; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
      await tester.pumpAndSettle();
      expect(find.text('b'), findsOneWidget);
      nav.currentState!.pop();
      await tester.pumpAndSettle();
      expect(find.text('b'), findsNothing);
      expect(tester.takeException(), isNull);
    });
  }
}
