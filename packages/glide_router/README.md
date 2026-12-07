# glide_router

Typed, multi-module navigation for Flutter, built on [`glide_transitions`](https://pub.dev/packages/glide_transitions): routes are Dart classes, features register their own screens, and every navigation can animate in any way, driven by time, a spring, a finger or Android's predictive back.

> Status: 0.1, early: the API may still change. Coming from go_router? See the [migration guide](https://github.com/A-Kashif108/glide/blob/main/docs/MIGRATING_FROM_GO_ROUTER.md). Design notes and measurements: [design](https://github.com/A-Kashif108/glide/blob/main/docs/IDEATION.md), [benchmarks](https://github.com/A-Kashif108/glide/blob/main/docs/benchmarks/README.md). A full app using every feature: [example](https://github.com/A-Kashif108/glide/blob/main/example/app).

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

## Your own tab container

`tabs.view` shows the open tab with a switch transition. To build the container yourself (a swipeable `PageView`, say), place each tab's navigator with `tabs.viewOf(i)`, switch with `tabs.select(i, animate: false)`, and tell the tabs which neighbours a swipe has brought into view with `tabs.setOnScreen({i})`, so their animations keep running. Every tab but the selected one stays covered: its pages read `RouteActivity.covered`, and back and predictive back never reach it. `tabs.stackOf(i)` is that tab's stack (listen to it; `canPop` is false at its root).

## Results, back and gestures

Every way a route can close completes its `push` exactly once: `pop(value)`, back button, swipe, Android predictive back, barrier tap, `replace`, `popUntil`, disposal. A result of the wrong type is refused with an error naming the route.

Back goes to the open tab (or running flow) first, then outwards; at the root of another tab it returns to the first tab before leaving the app. Predictive back never acts on a hidden tab.

## Fast, and never in the way

- **Built before the tap lands.** `NavLink` starts building its route's page as the finger goes down; the tap then only starts the transition. On a low-end phone that took the slowest frame of a push from about 45 ms to under 10 (see `docs/benchmarks`). For your own widgets, `context.nav.prefetch(route)` returns a handle to `push()` or `cancel()`.

  ```dart
  NavLink(route: ProfileRoute(userId: user.id), child: UserTile(user))
  ```

- **Input is never blocked.** A back swipe or Android back can catch a page while it is still arriving and send it back from where it is. Once a back gesture is let go, the page underneath takes taps at once.
- **Screens know where they are.** `RouteActivity.of(context)` (or `listenableOf`, which rebuilds nothing) says whether the page is entering, active, covered or leaving. Wait for `RouteActivity.whenActive(context)` before heavy work, so it stays out of the transition.
- **Deep stacks stay light.** With `NavController(releaseCovered: true)`, pages more than one below the top let go of their widgets until they are about to show again. Scroll positions are kept; other widget state isn't, so keep what matters in your models. Register a route with `keepBuilt: true` to keep it built anyway.
- **Pages underneath don't rebuild.** Each route's page is built once; pushing or popping other routes doesn't rebuild it.

## Without a BuildContext, and in tests

`NavController` is a `Nav`: blocs and services can push onto whatever the user is looking at. Tests use `FakeNav` from `package:glide_router/testing.dart`:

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

Every route's push, pop and close cause, every tab switch, with its navigator (`root`, `HomeRoute tab`, `SendMoneyFlow flow`), go to `NavigationMonitor` (see glide_transitions). Pages are named by route type, never by their arguments.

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

To start over with one route, from anywhere (signing out to the sign-in page, a splash screen handing over to the home tabs), `nav.resetTo(route)` makes it the app's only route: everything else closes, and its guards run first.

Links can also go on top of what is open, for server-driven or campaign navigation: `nav.pushLink(uri)` pushes the route a link names (with its guards; `replace: true` replaces the top route), and returns null without doing anything when no route takes the link. `nav.resolveLink(uri)` says what a link would open, without opening it.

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

Guards run at app, module (`NavModule.guards`) and route (`routes.add(guards:)`) level, before a route opens, and before a tab switch (a tap, a swipe or a link) opens a tab: its root route's guards decide, so a lock screen can keep every tab behind it. `tabs.select(i)` completes with whether it switched. They may wait, and may push their own routes first (sign in, then continue).

## Lazy modules

A module that lists the route types other features open (`routeTypes`) registers only when one is first pushed or linked, and its `onEnter` (awaited) and `onExit` (after its last screen has gone) bracket its use.

## Coming back after the app is killed

`MaterialApp.router(restorationScopeId: 'app', routerConfig: nav.routerConfig)` saves the stacks (each route as its link, the open tab, each tab's stack) and restores them when the system relaunches the app. Restored routes pass their guards again. Routes without a `RouteLink` can't be saved, so a stack is restored up to the first one; flows restart at their first step. On iOS 27 (UIScene) with Flutter 3.35, Flutter's restoration doesn't run, so this works on Android only for now.

## Platform setup

**Android.** Predictive back needs `android:enableOnBackInvokedCallback="true"` on `<application>`. For deep links, add an intent filter for your scheme or domain and turn on Flutter's deep linking, in `android/app/src/main/AndroidManifest.xml`:

```xml
<intent-filter>
  <action android:name="android.intent.action.VIEW"/>
  <category android:name="android.intent.category.DEFAULT"/>
  <category android:name="android.intent.category.BROWSABLE"/>
  <data android:scheme="myapp" android:host="example"/>
</intent-filter>
<meta-data android:name="flutter_deeplinking_enabled" android:value="true"/>
```

**iOS.** Add your URL scheme (or associated domains) and `FlutterDeepLinkingEnabled` to `Info.plist`. Apps on the UIScene lifecycle (required from iOS 27) need nothing more on Flutter 3.47 or later, which forwards scene URL opens to the router itself. On earlier Flutter versions (3.35 delivers links from the app delegate, which scene-based apps never receive) they need a small bridge: copy `LinkSceneDelegate` from the example's [`AppDelegate.swift`](https://github.com/A-Kashif108/glide/blob/main/example/app/ios/Runner/AppDelegate.swift) and name it as the scene delegate (`UISceneDelegateClassName`) in the scene manifest of your `Info.plist`. It forwards cold and warm links to the router, retrying until the router is listening. Expect to remove it once Flutter forwards scene URL opens itself.

## Known limits

- **State restoration on iOS 27**: Flutter 3.35 keeps restoration data in UIKit's view-controller restoration, which scene-based apps don't use, so restoring after the app is killed works on Android only for now. The router side is ready and tested.
- No sheet detents (half / full snap points) yet.
- Shared elements don't fly between tabs when switching tabs.
- The web address bar and browser history aren't synced (not in 0.1).
- Routes without a `RouteLink` can't be saved for restoration or opened by a link.
