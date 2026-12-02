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
      await tester.pump(const Duration(milliseconds: 250));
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
}
