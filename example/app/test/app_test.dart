import 'package:example_app/gallery/gallery_screen.dart';
import 'package:example_app/main.dart';
import 'package:example_app/routes.dart';
import 'package:feature_home/feature_home.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:payments_api/payments_api.dart';
import 'package:profile_api/profile_api.dart';
import 'package:session_api/session_api.dart';
import 'package:waypoint/testing.dart';
import 'package:waypoint/waypoint.dart';

late NavController nav;

Future<void> pumpApp(WidgetTester tester) async {
  nav = createNav();
  await tester.pumpWidget(ExampleApp(nav: nav));
  await tester.pumpAndSettle();
}

Future<void> openGallery(WidgetTester tester) async {
  await pumpApp(tester);
  await tester.tap(find.text('Gallery'));
  await tester.pumpAndSettle();
}

void main() {
  test('every contract route has a screen', () {
    final NavController controller = createNav();
    addTearDown(controller.dispose);
    expect(
      missingRoutes(controller, [...profileRoutes, ...paymentsRoutes]),
      isEmpty,
    );
  });

  testWidgets('home opens the profile feature by its contract route, above '
      'the tabs', (tester) async {
    await pumpApp(tester);
    await tester.tap(find.text('Open profile'));
    await tester.pumpAndSettle();
    expect(find.text('Profile feature'), findsOneWidget);
    expect(nav.root.routes, [isA<ShellRoute>(), isA<ProfileRoute>()]);
    expect(find.byType(NavigationBar), findsNothing);
  });

  testWidgets(
    'swiping back closes profile',
    (tester) async {
      await pumpApp(tester);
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
      expect(nav.root.routes, [isA<ShellRoute>()]);
    },
    variant: TargetPlatformVariant.only(TargetPlatform.iOS),
  );

  testWidgets('gallery opens a demo as a typed route, in its tab', (
    tester,
  ) async {
    await openGallery(tester);
    await tester.scrollUntilVisible(find.text('Zoom'), 200);
    await tester.tap(find.text('Zoom'));
    await tester.pumpAndSettle();
    expect(find.text('Zoom · 1'), findsOneWidget);
    expect(nav.visibleStack.routes.last, isA<DemoRoute>());
    expect(find.byType(NavigationBar), findsOneWidget);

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
    await pumpApp(tester);
    final Rect activityRest = tester.getRect(find.text('Activity 1'));
    final Rect tabBarRest = tester.getRect(find.byType(NavigationBar));

    await tester.tap(find.text('Open profile'));
    await tester.pump(); // offstage measuring frame
    await tester.pump(const Duration(milliseconds: 250));

    // Home's elements and the tab bar are pushed by the covering blob...
    // (They recede in place, as one group: smaller, not moved.)
    expect(tester.getRect(find.text('Activity 1')), isNot(activityRest));
    expect(
      tester.getRect(find.byType(NavigationBar)).width,
      lessThan(tabBarRest.width),
    );

    await tester.pumpAndSettle();
    expect(find.text('Profile feature'), findsOneWidget);

    // ...and settle exactly back when it closes.
    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    expect(tester.getRect(find.text('Activity 1')), activityRest);
    expect(tester.getRect(find.byType(NavigationBar)), tabBarRest);
  });

  Future<void> openProfile(WidgetTester tester) async {
    await pumpApp(tester);
    await tester.tap(find.text('Open profile'));
    await tester.pumpAndSettle();
  }

  testWidgets('profile edit is a route presented as a stacked sheet', (
    tester,
  ) async {
    await openProfile(tester);
    final double profileWidth = tester
        .getRect(find.text('Profile feature'))
        .width;
    await tester.tap(find.text('Edit profile'));
    await tester.pumpAndSettle();
    expect(nav.root.routes.last, isA<EditProfileRoute>());
    // The sheet is up and Profile, behind it, is still there: stacked.
    expect(find.text('Weekly summary email'), findsOneWidget);
    expect(find.text('Profile feature'), findsOneWidget);
    expect(
      tester.getRect(find.text('Profile feature')).width,
      lessThan(profileWidth),
    );

    // A tap above the sheet closes it.
    await tester.tapAt(const Offset(400, 5));
    await tester.pumpAndSettle();
    expect(find.text('Weekly summary email'), findsNothing);
    expect(nav.root.routes.last, isA<ProfileRoute>());
    expect(tester.getRect(find.text('Profile feature')).width, profileWidth);
  });

  testWidgets('signing out (a dialog route of the profile feature) closes '
      'profile and asks to sign in', (tester) async {
    await openProfile(tester);
    await tester.scrollUntilVisible(find.text('Sign out'), 200);
    await tester.tap(find.text('Sign out'));
    await tester.pumpAndSettle();
    expect(find.text('Sign out?'), findsOneWidget);
    await tester.tap(find.widgetWithText(TextButton, 'Sign out'));
    await tester.pumpAndSettle();
    // The session changed; profile's guard no longer allows it.
    expect(find.text('Profile feature'), findsNothing);
    expect(find.text('Sign in as Ada'), findsOneWidget);
    expect(nav.root.routes, [isA<ShellRoute>(), isA<SignInRoute>()]);
  });

  testWidgets('signed out, opening profile asks to sign in, then opens it', (
    tester,
  ) async {
    nav = createNav(session: Session(signedIn: false));
    await tester.pumpWidget(ExampleApp(nav: nav));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Open profile'));
    await tester.pumpAndSettle();
    expect(find.text('Sign in as Ada'), findsOneWidget);
    await tester.tap(find.text('Sign in as Ada'));
    await tester.pumpAndSettle();
    expect(find.text('Profile feature'), findsOneWidget);
    expect(nav.root.routes, [isA<ShellRoute>(), isA<ProfileRoute>()]);
  });

  testWidgets('links: /profile/edit builds profile underneath', (tester) async {
    await pumpApp(tester);
    await nav.openLink(Uri.parse('/profile/edit'));
    await tester.pumpAndSettle();
    expect(nav.root.routes, [
      isA<ShellRoute>(),
      isA<ProfileRoute>(),
      isA<EditProfileRoute>(),
    ]);
    expect(find.text('Weekly summary email'), findsOneWidget);
  });

  testWidgets('links: a gallery demo opens in the gallery tab', (tester) async {
    await pumpApp(tester);
    await nav.openLink(Uri.parse('/gallery/demo?preset=zoom'));
    await tester.pumpAndSettle();
    expect(find.text('Zoom · 1'), findsOneWidget);
    expect(nav.visibleStack.routes, [isA<GalleryRoute>(), isA<DemoRoute>()]);
    expect(find.byType(NavigationBar), findsOneWidget);
    expect(
      nav.linkTo(nav.visibleStack.routes.last),
      startsWith('/gallery/demo?preset=zoom'),
    );
  });

  testWidgets('links: Android delivers the whole custom-scheme URI', (
    tester,
  ) async {
    await pumpApp(tester);
    await tester.binding.defaultBinaryMessenger.handlePlatformMessage(
      'flutter/navigation',
      const JSONMethodCodec().encodeMethodCall(
        const MethodCall('pushRouteInformation', {
          'location': 'waypoint://example/send',
        }),
      ),
      (_) {},
    );
    await tester.pumpAndSettle();
    expect(find.text('Send to'), findsOneWidget);
  });

  testWidgets('payments is lazy: registered on first use', (tester) async {
    await pumpApp(tester);
    final int before = nav.registry.registeredModules;
    await tester.tap(find.text('Send money'));
    await tester.pumpAndSettle();
    expect(nav.registry.registeredModules, before + 1);
    expect(find.text('Send to'), findsOneWidget);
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
      'add ShellRoute page root',
      'add HomeRoute page HomeRoute tab',
      'push ProfileRoute page root',
      'push EditProfileRoute sheet root',
      'pop EditProfileRoute sheet root barrier',
      'pop ProfileRoute page root code',
      'add GalleryRoute page GalleryRoute tab',
      'push PresentationsRoute page GalleryRoute tab',
    ]);
  });

  testWidgets('send money: a flow from another feature returns a payment', (
    tester,
  ) async {
    await pumpApp(tester);
    await tester.tap(find.text('Send money'));
    await tester.pumpAndSettle();
    expect(find.byType(NavigationBar), findsNothing); // a cover, above tabs
    await tester.tap(find.text('Ada'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('£20'));
    await tester.pumpAndSettle();
    // Back walks the steps inside the flow...
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.text('How much to Ada?'), findsOneWidget);
    await tester.tap(find.text('£50'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Send'));
    await tester.pumpAndSettle();
    // ...and Send closes the whole flow with its result.
    expect(find.text('Sent £50 to Ada'), findsOneWidget);
    expect(nav.root.routes, [isA<ShellRoute>()]);
  });

  testWidgets('cancelling the flow returns nothing', (tester) async {
    await pumpApp(tester);
    await tester.tap(find.text('Send money'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Sam'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Cancel'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Sent'), findsNothing);
    expect(find.text('Open profile'), findsOneWidget);
  });

  testWidgets('back: the gallery tab\'s page, then home, then the system', (
    tester,
  ) async {
    await openGallery(tester);
    await tester.tap(find.text('Presentations'));
    await tester.pumpAndSettle();
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.byType(GalleryScreen), findsOneWidget);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(nav.visibleStack.routes, [isA<HomeRoute>()]);
    expect(await nav.maybePop(), isFalse);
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
      'Card grows into a sheet (container transform)',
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

  Finder flight() => find.byKey(SharedElement.flightKey);

  testWidgets('shared element: an activity card flies out of the home tab '
      'into the page above, and back', (tester) async {
    await pumpApp(tester);
    final Rect card = tester.getRect(
      find.ancestor(
        of: find.text('Activity 1'),
        matching: find.byType(SharedElement),
      ),
    );
    await tester.tap(find.text('Activity 1'));
    await tester.pump(); // unseen measuring frame
    await tester.pump(); // first flight frame
    await tester.pump(const Duration(milliseconds: 100));
    expect(flight(), findsOneWidget);
    final Rect mid = tester.getRect(flight());
    expect(mid, isNot(card));
    await tester.pumpAndSettle();
    expect(flight(), findsNothing);
    expect(nav.root.routes.length, 2); // above the tabs
    expect(find.byType(NavigationBar), findsNothing);

    await tester.tap(find.byType(BackButton));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    expect(flight(), findsOneWidget);
    await tester.pumpAndSettle();
    expect(flight(), findsNothing);
    expect(
      tester.getRect(
        find.ancestor(
          of: find.text('Activity 1'),
          matching: find.byType(SharedElement),
        ),
      ),
      card,
    );
  });

  testWidgets('shared element: the app bar avatar flies into profile\'s', (
    tester,
  ) async {
    await pumpApp(tester);
    await tester.tap(find.byTooltip('Profile'));
    await tester.pump();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    expect(flight(), findsOneWidget);
    await tester.pumpAndSettle();
    expect(find.text('Profile feature'), findsOneWidget);
    expect(flight(), findsNothing);
  });
}
