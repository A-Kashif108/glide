import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:go_router_example/main.dart';
import 'package:waypoint_transitions/waypoint_transitions.dart';

void main() {
  late GoRouter router;

  Future<void> pump(WidgetTester tester) async {
    router = createRouter();
    addTearDown(router.dispose);
    await tester.pumpWidget(GoRouterExample(router: router));
    await tester.pumpAndSettle();
  }

  String location() => router.state.uri.toString();

  testWidgets(
    'a TransitionPage route pushes and swipes back',
    (tester) async {
      await pump(tester);
      await tester.tap(find.text('Detail (parallax)'));
      await tester.pumpAndSettle();
      expect(location(), '/detail');
      await tester.timedDragFrom(
        const Offset(5, 300),
        const Offset(600, 0),
        const Duration(milliseconds: 500),
      );
      await tester.pumpAndSettle();
      expect(location(), '/');
    },
    variant: TargetPlatformVariant.only(TargetPlatform.iOS),
  );

  testWidgets('a blob grows over the tabs, and the tabs react', (tester) async {
    await pump(tester);
    final Rect bar = tester.getRect(find.byType(NavigationBar));
    await tester.tap(find.text('Grow from here (blob)'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 250));
    // The tab bar recedes in place (smaller), with the rest of the page.
    expect(
      tester.getRect(find.byType(NavigationBar)).width,
      lessThan(bar.width),
    );
    await tester.pumpAndSettle();
    expect(location(), '/grow');
    expect(find.text('Grown'), findsWidgets);
  });

  testWidgets('a sheet is a go_router page that returns a value', (
    tester,
  ) async {
    await pump(tester);
    await tester.tap(find.text('Sheet'));
    await tester.pumpAndSettle();
    expect(location(), '/sheet');
    await tester.tap(find.text('Pear'));
    await tester.pumpAndSettle();
    expect(find.text('Picked Pear'), findsOneWidget);
    expect(location(), '/');
  });

  testWidgets('a shared element flies on a go_router push and back', (
    tester,
  ) async {
    await pump(tester);
    Finder flight() => find.byKey(SharedElement.flightKey);
    await tester.tap(find.text('Detail (parallax)'));
    await tester.pump();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    expect(flight(), findsOneWidget);
    await tester.pumpAndSettle();
    expect(flight(), findsNothing);
    expect(location(), '/detail');
    router.pop();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    expect(flight(), findsOneWidget);
    await tester.pumpAndSettle();
    expect(flight(), findsNothing);
    expect(location(), '/');
  });
}
