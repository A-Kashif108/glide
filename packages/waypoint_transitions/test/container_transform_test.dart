// Pushes are deliberately not awaited: tests pump frames while they run.
// ignore_for_file: unawaited_futures

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:waypoint_transitions/src/container_transform.dart';
import 'package:waypoint_transitions/waypoint_transitions.dart';

import 'helpers.dart';

final TargetPlatformVariant android = TargetPlatformVariant.only(
  TargetPlatform.android,
);

const Rect cardRect = Rect.fromLTWH(40, 60, 200, 100);

Widget home() => Screen(
  label: 'home',
  child: Stack(
    children: [
      Positioned.fromRect(
        rect: cardRect,
        child: const ColoredBox(
          color: Colors.teal,
          child: Center(child: Text('card')),
        ).reactToTransitions(),
      ),
      Positioned(
        left: 300,
        top: 300,
        child: const Text('other').reactToTransitions(),
      ),
    ],
  ),
);

RenderContainerTransform transformOf(WidgetTester tester) =>
    tester.renderObject(find.byType(ContainerTransform));

double opacityOf(WidgetTester tester, String text) {
  double opacity = 1;
  tester.element(find.text(text)).visitAncestorElements((element) {
    final Widget widget = element.widget;
    if (widget is Opacity) opacity *= widget.opacity;
    return true;
  });
  return opacity;
}

Future<Rect> openSheet(
  WidgetTester tester,
  GlobalKey<NavigatorState> nav,
) async {
  nav.currentState!.push(
    TransitionPageRoute<void>(
      presentation: const SheetPresentation(),
      transition: RouteTransitions.containerTransform(
        origin: cardRect,
        color: Colors.teal,
        radius: 28,
      ),
      builder: (_) => const SizedBox(
        height: 200,
        child: Material(child: Center(child: Text('sheet'))),
      ),
    ),
  );
  await tester.pumpAndSettle();
  return tester.getRect(find.byType(ContainerTransform));
}

void main() {
  testWidgets('a card grows into a sheet: from outside the sheet, onto it', (
    tester,
  ) async {
    final nav = await pumpApp(tester, home: home());
    final Rect sheet = await openSheet(tester, nav);
    expect(sheet.bottom, 600);
    expect(cardRect.overlaps(sheet), isFalse); // starts outside the sheet

    await sendBackGesture(tester, 'startBackGesture');
    for (final (double back, Rect expected) in [
      (1.0, cardRect),
      (0.5, Rect.lerp(sheet, cardRect, 0.5)!),
    ]) {
      await sendBackGesture(tester, 'updateBackGestureProgress', back);
      await tester.pump();
      expect(
        transformOf(tester).debugContainerGlobal,
        rectMoreOrLessEquals(expected),
        reason: 'back $back',
      );
    }
    await sendBackGesture(tester, 'cancelBackGesture');
    await tester.pumpAndSettle();
    expect(
      transformOf(tester).debugContainerGlobal,
      rectMoreOrLessEquals(sheet),
    );
  }, variant: android);

  testWidgets('the card hides under its copy; nothing else on the page '
      'moves; all comes back', (tester) async {
    final nav = await pumpApp(tester, home: home());
    final Offset other = tester.getCenter(find.text('other'));
    await openSheet(tester, nav);
    expect(opacityOf(tester, 'card'), 0);
    expect(tester.getCenter(find.text('other')), other);
    nav.currentState!.pop();
    await tester.pumpAndSettle();
    expect(opacityOf(tester, 'card'), 1);
    expect(tester.getCenter(find.text('other')), other);
  });

  testWidgets('it works into a full page too', (tester) async {
    final nav = await pumpApp(tester, home: home());
    nav.currentState!.push(
      TransitionPageRoute<void>(
        transition: RouteTransitions.containerTransform(origin: cardRect),
        builder: (_) => const Screen(label: 'page'),
      ),
    );
    await tester.pump();
    await tester.pump();
    final RenderContainerTransform transform = transformOf(tester);
    await tester.pump(const Duration(milliseconds: 1));
    expect(
      transform.debugContainerGlobal.size.width,
      lessThan(800),
    ); // still growing
    await tester.pumpAndSettle();
    expect(transform.debugContainerGlobal, const Rect.fromLTWH(0, 0, 800, 600));
  });
}
