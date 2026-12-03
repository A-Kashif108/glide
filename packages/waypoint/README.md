# waypoint (working name)

Typed, multi-module navigation for Flutter, built on [`waypoint_transitions`](../waypoint_transitions).

> Status: pre-alpha (milestone 2). See [`docs/IDEATION.md`](../../docs/IDEATION.md).

## Routes are typed values

```dart
// profile_api: a contract package, depended on by any feature that opens profile
class ProfileRoute extends NavRoute<bool> {        // returns bool
  const ProfileRoute({required this.userId});
  final String userId;
}

// feature_home: depends on profile_api, never on feature_profile
final bool? followed = await context.nav.push(
  ProfileRoute(userId: '42'),
  origin: TransitionOrigin.of(context),             // optional: grow from the tapped widget
);
```

## Modules register screens

```dart
// feature_profile
class ProfileModule extends NavModule {
  const ProfileModule();

  @override
  void register(NavRegistry routes) {
    routes
      ..add<ProfileRoute>(
        (context, route) => ProfileScreen(userId: route.userId),
        transitionFor: (context, route, origin) => origin == null
            ? RouteTransitions.parallax()
            : RouteTransitions.blob(origin: origin),
        level: NavLevel.root,                        // above any tabs
      )
      ..add<EditProfileRoute>(
        (context, _) => const EditProfileSheet(),
        presentation: const SheetPresentation(stacked: true),
      );
  }
}

// app
final NavController nav = NavController(
  modules: const [ShellModule(), HomeModule(), ProfileModule()],
  initial: const ShellRoute(),
);
MaterialApp.router(routerConfig: nav.routerConfig);
```

Pushing looks the screen up by the route's type: no paths, no strings. An unregistered route fails with an error naming it and the call to add; a route registered twice names both modules.

## Tabs and flows

```dart
// Tabs: a stack per tab, kept while other tabs are shown.
routes.add<ShellRoute>((context, _) => NavTabs(
  tabs: const [HomeRoute(), SearchRoute()],
  builder: (context, tabs) => Scaffold(
    body: tabs.view,
    bottomNavigationBar: NavigationBar(
      selectedIndex: tabs.index,
      onDestinationSelected: tabs.select,
      destinations: const [...],
    ),
  ),
));

// Flows: a nested stack that closes with a typed result.
routes.addFlow<SendMoneyFlow>((_) => const RecipientStep());
// in a step:  context.nav.push(AmountStep(to));          // next step, inside the flow
// at the end: NavFlow.of(context).complete(payment);      // closes the flow
```

## Results, back and gestures

Every way a route can close completes its `push` exactly once: `pop(value)`, back button, swipe, Android predictive back, barrier tap, `replace`, `popUntil`, disposal. A result of the wrong type is refused with an error naming the route.

Back goes to the open tab (or running flow) first, then outwards; at the root of another tab it returns to the first tab before leaving the app. Predictive back never acts on a hidden tab.

## Without a BuildContext, and in tests

`NavController` is a `Nav`: blocs and services can push onto whatever the user is looking at. Tests use `FakeNav` from `package:waypoint/testing.dart`:

```dart
final FakeNav nav = FakeNav();
await tester.pumpWidget(MaterialApp(home: NavScope(nav: nav, child: const UserList())));
await tester.tap(find.text('Ada'));
expect(nav.pushed.single, isA<ProfileRoute>());
nav.completeTop(true);

// every contract route has a screen
expect(missingRoutes(createNav(), profileRoutes), isEmpty);
```

## Seeing where navigation goes

Every route's push, pop and close cause, every tab switch, with its navigator (`root`, `HomeRoute tab`, `SendMoneyFlow flow`), go to `NavigationMonitor` (see waypoint_transitions). Pages are named by route type, never by their arguments.

## Deep links

```dart
routes.add<EditProfileRoute>(
  (context, _) => const EditProfileSheet(),
  link: RouteLink(
    '/profile/edit',
    decode: (args) => const EditProfileRoute(),
    parent: (_) => const ProfileRoute(),  // what back leads to
  ),
);
```

Links arrive from the platform through `routerConfig` (Android intents, iOS URL opens), or with `nav.openLink(uri)`. On iOS with the UIScene lifecycle (required from iOS 27), Flutter 3.35 doesn't forward URL opens to the app: see `LinkSceneDelegate` in the example's `ios/Runner/AppDelegate.swift` for a small bridge. A link builds the stack behind it, opens tabs (declare them with `routes.addTabs`), passes every guard, and replaces what is open. Unknown or malformed links go to `onUnknownLink`. `nav.linkTo(route)` makes a link to share.

## Guards

```dart
NavController(
  modules: [...],
  initial: const ShellRoute(),
  guards: [(request) => request.route is AdminRoute && !isAdmin
      ? const GuardResult.redirect(HomeRoute())
      : const GuardResult.allow()],
  refreshGuards: session,                  // re-check open routes when it changes
);
```

Guards run at app, module (`NavModule.guards`) and route (`routes.add(guards:)`) level, before a route opens. They may wait, and may push their own routes first (sign in, then continue).

## Lazy modules

A module that lists the route types other features open (`routeTypes`) registers only when one is first pushed or linked, and its `onEnter` (awaited) and `onExit` (after its last screen has gone) bracket its use.

## Coming back after the app is killed

`MaterialApp.router(restorationScopeId: 'app', routerConfig: nav.routerConfig)` saves the stacks (each route as its link, the open tab, each tab's stack) and restores them when the system relaunches the app. Restored routes pass their guards again. Routes without a `RouteLink` can't be saved, so a stack is restored up to the first one; flows restart at their first step. On iOS 27 (UIScene) with Flutter 3.35, Flutter's restoration doesn't run, so this works on Android only for now.
