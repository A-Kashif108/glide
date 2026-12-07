# Migrating from go_router

glide_router replaces go_router in one go: the two routers don't run side by side in one app. Typed routes keep the switch mostly mechanical, and you can make it in two steps:

1. **Transitions first, keeping go_router.** Add [`glide_transitions`](https://pub.dev/packages/glide_transitions) and return a `TransitionPage` from your `pageBuilder`s. You get the transitions, gestures, sheets-as-routes, shared elements and the navigation monitor without touching your routing.
2. **Then the router.** Swap go_router for glide_router, feature by feature in your code, and in one release for the app.

## Step 1: transitions inside go_router

```dart
GoRoute(
  path: '/profile/:id',
  pageBuilder: (context, state) => TransitionPage(
    key: state.pageKey,
    transition: RouteTransitions.adaptive(),
    child: ProfileScreen(id: state.pathParameters['id']!),
  ),
  routes: [
    GoRoute(
      path: 'edit',
      // A sheet is a page: it returns a result, closes with back, and a
      // deep link can open it.
      pageBuilder: (context, state) => TransitionPage<bool>(
        key: state.pageKey,
        presentation: const SheetPresentation(stacked: true),
        child: const EditProfileSheet(),
      ),
    ),
  ],
)
```

Add `NavigationMonitor.observer()` to `GoRouter(observers: [...])` (and to each `StatefulShellBranch`) to see go_router's own pages in navigation events too.

## Step 2: the router

### At a glance

| go_router | glide_router |
|---|---|
| `GoRouter(routes: [...], initialLocation: '/')` | `NavController(modules: [...], initial: const HomeRoute())` |
| `MaterialApp.router(routerConfig: router)` | `MaterialApp.router(routerConfig: nav.routerConfig)` |
| `GoRoute(path: '/user/:id', builder: ...)` | a route class `UserRoute(id)` + `routes.add<UserRoute>(builder, link: RouteLink('/user/:id', ...))` in a module |
| `state.pathParameters['id']`, `state.extra` | fields of the route object, typed |
| `context.push('/user/42')` | `context.nav.push(const UserRoute(42))` |
| `final r = await context.push<bool>(...)` | `final bool? r = await context.nav.push(EditRoute())`: the type comes from `EditRoute extends NavRoute<bool>` |
| `context.pop(result)` | `context.nav.pop(result)` |
| `context.pushReplacement(...)` / `replace` | `context.nav.replace(route)` |
| `context.go('/a/b')` (replace the stack) | `nav.resetTo(const BRoute())` with a typed route, or `nav.openLink(Uri.parse('/a/b'))` to build the link's parents too |
| `context.push('/a/b')` with a location from the server | `nav.pushLink(Uri.parse('/a/b'))` (null if no route takes it) |
| checking a location before navigating | `nav.resolveLink(uri) != null` |
| `redirect: (context, state) => ...` | guards: `NavController(guards: [...])`, `NavModule.guards`, `routes.add(guards: [...])` |
| `refreshListenable: auth` | `NavController(refreshGuards: auth)` |
| `ShellRoute` / `StatefulShellRoute.indexedStack` | `routes.addTabs<ShellRoute>(tabs: ..., builder: ...)`: a stack per tab, kept while other tabs show; `tabs.viewOf(i)` for your own container (a `PageView`) |
| `parentNavigatorKey: rootKey` | `level: NavLevel.root` (sheets and dialogs open there by default) |
| a nested flow of routes with its own navigator | `routes.addFlow<CheckoutFlow>(...)`, closed with `NavFlow.of(context).complete(result)` |
| `errorBuilder` / `onException` | `NavController(onUnknownLink: (uri) => const NotFoundRoute())` |
| `CustomTransitionPage(transitionsBuilder: ...)` | `routes.add(transition: RouteTransitions.x())` or `transitionFor:` (which also gets the tapped widget's origin) |
| `GoRouter(observers: [...])` | `NavigationMonitor.listen(...)` / `logToConsole()`: covers every navigator |
| `restorationScopeId` | the same, on `MaterialApp.router` |
| go_router_builder (typed routes by codegen) | not needed: routes are plain classes |

### Routes

A go_router path becomes a small class. Put the classes a feature is opened by in a lightweight contract package (`profile_api`), so other features can open it without depending on the feature itself.

```dart
// Before
GoRoute(
  path: '/user/:id',
  builder: (context, state) =>
      UserScreen(id: int.parse(state.pathParameters['id']!)),
)
context.push('/user/42');

// After: profile_api
class UserRoute extends NavRoute<void> {
  const UserRoute(this.id);
  final int id;
}

// After: feature_profile
class ProfileModule extends NavModule {
  const ProfileModule();

  @override
  void register(NavRegistry routes) => routes.add<UserRoute>(
    (context, route) => UserScreen(id: route.id),
    // Only if it should open from a link (and be restored after the app
    // is killed).
    link: RouteLink(
      '/user/:id',
      decode: (args) => UserRoute(args.integer('id')),
      encode: (route) => {'id': '${route.id}'},
    ),
  );
}

// Anywhere
context.nav.push(const UserRoute(42));
```

A route pushed but not registered fails with an error naming it; `missingRoutes(nav, contractRoutes)` from `package:glide_router/testing.dart` checks in a test that every contract route has a screen.

**Nested paths.** go_router builds the stack from a path's parents (`/user/42/edit` puts the user page under the editor). In glide, routes are pushed one on another; for links, `RouteLink(parent: (route) => UserRoute(route.userId))` says what goes underneath.

### Redirects become guards

```dart
// Before
redirect: (context, state) =>
    !auth.signedIn && state.matchedLocation != '/login' ? '/login' : null,
refreshListenable: auth,

// After
NavController(
  modules: [...],
  initial: const HomeRoute(),
  guards: [
    (request) => !auth.signedIn && request.route is! SignInRoute
        ? const GuardResult.redirect(SignInRoute())
        : const GuardResult.allow(),
  ],
  refreshGuards: auth, // re-checks open routes when it changes
);
```

Guards can also live on a module (`NavModule.guards`) or a route (`routes.add(guards: [...])`). They may be async, and run on pushes, links and restored routes.

### Shells become tabs

```dart
// Before
StatefulShellRoute.indexedStack(
  builder: (context, state, shell) => AppShell(shell: shell),
  branches: [
    StatefulShellBranch(routes: [GoRoute(path: '/', builder: ...)]),
    StatefulShellBranch(routes: [GoRoute(path: '/gallery', builder: ...)]),
  ],
)

// After
routes.addTabs<ShellRoute>(
  tabs: (_) => const [HomeRoute(), GalleryRoute()],
  builder: (context, route, tabs) => Scaffold(
    body: tabs.view,
    bottomNavigationBar: NavigationBar(
      selectedIndex: tabs.index,
      onDestinationSelected: tabs.select,
      destinations: const [...],
    ),
  ),
);
```

Each tab keeps its own stack. Pushes from inside a tab stay in that tab; give a route `level: NavLevel.root` to open it above the tabs. Back pops the open tab's stack first, then goes to the first tab, then leaves the app. A link to a tab's route opens that tab.

### Results

go_router returns results through `pop`; glide types them by the route:

```dart
class EditProfileRoute extends NavRoute<bool> { const EditProfileRoute(); }

final bool? saved = await context.nav.push(const EditProfileRoute());
// in the editor
context.nav.pop(true); // a wrong type fails here, naming the route
```

Every way a route closes completes its push exactly once: popped with a value (by code, back, swipe, predictive back or a barrier tap), or with null when it's replaced, removed or its stack goes.

### Things go_router does that glide doesn't (yet)

- Syncing the web address bar and browser history: not in 0.1.
- Matching arbitrary paths to builders without a route class: every destination is a class.
- Running both routers in one app: not supported; switch in one release.

### Things you get

- Pages underneath don't rebuild on navigation. go_router builds every page in the stack again on each push and pop (flutter/flutter#144511); with 10 pages stacked on a low-end phone, a pop took 62 ms with go_router and 27 ms with glide_router ([benchmarks](https://github.com/A-Kashif108/glide/blob/main/docs/benchmarks/README.md)).
- `NavLink` builds a page while the finger is down.
- Modules: lazy registration, `onEnter` / `onExit`, guards per feature.
- Sheets, dialogs, side panels and popovers as routes with typed results.
- `RouteActivity`, never-blocked input, released deep pages: see the [router README](https://pub.dev/packages/glide_router).
