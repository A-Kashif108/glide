import 'package:example_app/gallery/gallery_screen.dart';
import 'package:example_app/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:waypoint_transitions/waypoint_transitions.dart';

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
    await tester.scrollUntilVisible(
      find.text('Cube (custom)'),
      200,
      scrollable: find
          .descendant(
            of: find.byType(GalleryScreen),
            matching: find.byType(Scrollable),
          )
          .first,
    );
    // Centre it: at the viewport's bottom edge it sits under the tab bar.
    await Scrollable.ensureVisible(
      tester.element(find.text('Cube (custom)')),
      alignment: 0.5,
    );
    await tester.pumpAndSettle();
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

  Future<void> openProfile(WidgetTester tester) async {
    await tester.pumpWidget(const ExampleApp());
    await tester.tap(find.text('Open profile'));
    await tester.pumpAndSettle();
  }

  testWidgets('profile edit is a router page presented as a sheet', (
    tester,
  ) async {
    await openProfile(tester);
    final double profileWidth = tester
        .getRect(find.text('Profile feature'))
        .width;
    await tester.tap(find.text('Edit profile'));
    await tester.pumpAndSettle();
    expect(location(tester), '/profile/edit');
    // The sheet is up and Profile, behind it, is still there: stacked.
    expect(find.text('Weekly summary email'), findsOneWidget);
    expect(find.text('Profile feature'), findsOneWidget);
    expect(
      tester.getRect(find.text('Profile feature')).width,
      lessThan(profileWidth),
    );

    // A tap above the sheet closes it, and go_router hears about it.
    await tester.tapAt(const Offset(400, 5));
    await tester.pumpAndSettle();
    expect(find.text('Weekly summary email'), findsNothing);
    expect(location(tester), '/profile');
    expect(tester.getRect(find.text('Profile feature')).width, profileWidth);
  });

  testWidgets('the profile feature opens its own dialog and gets a result', (
    tester,
  ) async {
    await openProfile(tester);
    await tester.scrollUntilVisible(find.text('Sign out'), 200);
    await tester.tap(find.text('Sign out'));
    await tester.pumpAndSettle();
    expect(find.text('Sign out?'), findsOneWidget);
    await tester.tap(find.widgetWithText(TextButton, 'Sign out'));
    await tester.pumpAndSettle();
    expect(find.text('Sign out?'), findsNothing);
    expect(find.text('Signed out'), findsOneWidget);
  });

  testWidgets('the navigation log follows routes across navigators', (
    tester,
  ) async {
    final List<RouteChanged> events = [];
    final VoidCallback stop = NavigationMonitor.listen((event) {
      if (event is RouteChanged) events.add(event);
    });
    addTearDown(stop);

    await openProfile(tester);
    await tester.tap(find.text('Edit profile'));
    await tester.pumpAndSettle();
    await tester.tapAt(const Offset(400, 5));
    await tester.pumpAndSettle();
    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Gallery'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Presentations'));
    await tester.pumpAndSettle();

    String line(RouteChanged e) =>
        '${e.action.name} ${e.route.label} '
                '${e.route.kind} ${e.route.navigator} ${e.cause?.name ?? ''}'
            .trim();
    expect(events.map(line), [
      // go_router's page for the tab shell, reported by the root observer.
      'push MaterialPageRoute MaterialPageRoute root',
      'add / page home-tab',
      'push /profile page root',
      'push /profile/edit sheet root',
      'pop /profile/edit sheet root barrier',
      'pop /profile page root code',
      'add /gallery page gallery-tab',
      'push /gallery/presentations page gallery-tab',
    ]);
  });

  Future<void> openPresentations(WidgetTester tester) async {
    await openGallery(tester);
    await tester.tap(find.text('Presentations'));
    await tester.pumpAndSettle();
  }

  testWidgets('a sheet from the gallery returns its choice', (tester) async {
    await openPresentations(tester);
    await tester.tap(find.text('Sheet'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Amount'));
    await tester.pumpAndSettle();
    expect(find.text('sort-sheet returned: Amount'), findsOneWidget);
  });

  testWidgets('every presentation opens and closes', (tester) async {
    await openPresentations(tester);
    for (final String item in const [
      'Sheet',
      'Stacked sheet',
      'Tall sheet with a list',
      'Dialog',
      'Side panel',
      'Popover',
      'Full-screen cover',
      'Sheet with another transition',
    ]) {
      await tester.scrollUntilVisible(
        find.text(item),
        100,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.tap(find.text(item));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull, reason: item);
      final NavigatorState root = tester.state<NavigatorState>(
        find.byType(Navigator).first,
      );
      root.pop();
      await tester.pumpAndSettle();
      expect(find.text('Presentations'), findsOneWidget, reason: item);
    }
  });
}
