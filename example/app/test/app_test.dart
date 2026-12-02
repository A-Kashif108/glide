import 'package:example_app/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

String location(WidgetTester tester) => GoRouter.of(
  tester.element(find.byType(Navigator).first),
).state.uri.toString();

Future<void> openGallery(WidgetTester tester) async {
  await tester.pumpWidget(const ExampleApp());
  await tester.tap(find.text('Transition gallery'));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('home opens the profile feature through go_router', (
    tester,
  ) async {
    await tester.pumpWidget(const ExampleApp());
    await tester.tap(find.text('Open profile'));
    await tester.pumpAndSettle();
    expect(find.text('Profile feature'), findsOneWidget);
    expect(location(tester), '/profile');
  });

  testWidgets(
    'swiping back keeps go_router in sync',
    (tester) async {
      await tester.pumpWidget(const ExampleApp());
      await tester.tap(find.text('Open profile'));
      await tester.pumpAndSettle();

      await tester.timedDragFrom(
        const Offset(5, 300),
        const Offset(600, 0),
        const Duration(seconds: 1),
      );
      await tester.pumpAndSettle();
      expect(find.text('Profile feature'), findsNothing);
      expect(find.text('Open profile'), findsOneWidget);
      expect(location(tester), '/');
    },
    variant: TargetPlatformVariant.only(TargetPlatform.iOS),
  );

  testWidgets('gallery opens a demo through go_router', (tester) async {
    await openGallery(tester);
    await tester.scrollUntilVisible(find.text('Zoom'), 200);
    await tester.tap(find.text('Zoom'));
    await tester.pumpAndSettle();
    expect(find.text('Zoom · 1'), findsOneWidget);
    expect(location(tester), startsWith('/gallery/demo?preset=zoom'));

    await tester.tap(find.text('Push another'));
    await tester.pumpAndSettle();
    expect(find.text('Zoom · 2'), findsOneWidget);

    await tester.tap(find.text('Back'));
    await tester.pumpAndSettle();
    expect(find.text('Zoom · 1'), findsOneWidget);
  });

  testWidgets('gallery opens a demo with Navigator.push', (tester) async {
    await openGallery(tester);
    await tester.tap(find.text('Navigator.push'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(find.text('Cube (custom)'), 200);
    await tester.tap(find.text('Cube (custom)'));
    await tester.pumpAndSettle();
    expect(find.text('Cube (custom) · 1'), findsOneWidget);

    await tester.tap(find.text('Back'));
    await tester.pumpAndSettle();
    expect(find.text('Transition gallery'), findsOneWidget);
  });

  testWidgets('Pages API demo pushes and pops its own stack', (tester) async {
    await openGallery(tester);
    await tester.tap(find.byTooltip('Pages API demo'));
    await tester.pumpAndSettle();
    expect(find.text('Pages API · step 1'), findsOneWidget);

    await tester.tap(find.text('Next step'));
    await tester.pumpAndSettle();
    expect(find.text('Pages API · step 2'), findsOneWidget);

    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    expect(find.text('Pages API · step 1'), findsOneWidget);
  });

  Future<void> openShowcaseItem(WidgetTester tester, Finder item) async {
    await openGallery(tester);
    await tester.tap(find.text('Fluid showcase'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      item,
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.ensureVisible(item);
    await tester.pumpAndSettle();
    await tester.tap(item);
  }

  testWidgets('fluid showcase opens a page from a button and closes it', (
    tester,
  ) async {
    await openShowcaseItem(tester, find.text('Cards'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    expect(tester.takeException(), isNull);
    await tester.pumpAndSettle();
    expect(find.text('Cards item 1'), findsOneWidget);

    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    expect(find.text('Cards item 1'), findsNothing);
    expect(find.text('Fluid showcase'), findsOneWidget);
  });

  testWidgets('liquid swipe onboarding goes forward and Done leaves it', (
    tester,
  ) async {
    await openShowcaseItem(tester, find.byKey(const ValueKey('next-0')));
    await tester.pumpAndSettle();
    expect(find.text('Save smarter'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('next-1')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('next-2')));
    await tester.pumpAndSettle();
    expect(find.text('Grow together'), findsOneWidget);

    await tester.tap(find.text('Done'));
    await tester.pumpAndSettle();
    expect(find.text('Fluid showcase'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('multi-module: home (inside a tab navigator) reacts while '
      'profile (another feature) opens on the root navigator', (tester) async {
    await tester.pumpWidget(const ExampleApp());
    await tester.pumpAndSettle();
    final Offset activityRest = tester.getCenter(find.text('Activity 1'));
    final Offset tabBarRest = tester.getCenter(find.byType(NavigationBar));

    await tester.tap(find.text('Open profile'));
    await tester.pump(); // offstage measuring frame
    await tester.pump(const Duration(milliseconds: 250));

    // Home's elements and the tab bar are pushed by the covering blob...
    expect(tester.getCenter(find.text('Activity 1')), isNot(activityRest));
    expect(tester.getCenter(find.byType(NavigationBar)), isNot(tabBarRest));

    await tester.pumpAndSettle();
    expect(find.text('Profile feature'), findsOneWidget);
    expect(location(tester), '/profile');

    // ...and settle exactly back when it closes.
    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    expect(tester.getCenter(find.text('Activity 1')), activityRest);
    expect(tester.getCenter(find.byType(NavigationBar)), tabBarRest);
    expect(location(tester), '/');
  });
}
