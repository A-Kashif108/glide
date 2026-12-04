# Ideation

The design doc for the package, written before any API exists. Sections are kept separate:

- **Decisions** were made by the project owner and are settled unless reopened.
- **Proposals** are the recommended design. Names and code in them are provisional sketches, not a committed API.
- **Open questions** still need an answer.

Package names (decided 2026-12-04): `glide_router` (the router), `glide_transitions` (the engine) and `glide_shaders` (the shader add-on).

---

## 1. Decisions

Decided 2026-12-02.

| # | Topic | Decision |
|---|---|---|
| 1 | Goals | Multi-module navigation, performance, and animating navigation "in every way possible": preset transitions, build-your-own, gesture-driven. |
| 2 | Problems to fix first | Module coupling, weak transitions, jank and rebuilds. **Type safety is required.** |
| 3 | Primary API | **Typed route classes.** A route is a small Dart class, usually kept in a lightweight contract package. URL paths are optional and exist for deep links. |
| 4 | Code generation | **None.** Routes are hand-written classes plus one registration line. |
| 5 | Packaging | **Layered.** A transitions package works with any Navigator, including go_router. The router package builds on it. |
| 6 | v1 scope | Push/pop with typed results, nested flows that return a result, tabs with their own stacks, **deep links, guards, lazy modules**. Web URL sync is not in v1. |
| 7 | First milestone | **The animation engine.** |
| 8 | Minimum SDK | Flutter 3.35 / Dart 3.9. Raise only when a feature needs it. |
| 9 | License | MIT, copyright Asadullah Kashif (personal project). |
| 10 | Interop target | go_router is the router existing apps are most likely to be migrating from, so it's the first interop target. |
| 11 | Lazy modules | On mobile, "lazy" means a module's registration, DI setup and heavy initialisation wait until first use. Real code splitting (deferred imports) is web only. No Android deferred components. |
| 12 | Migration | Apps switch from go_router in one go, helped by a migration guide. The two routers won't run side by side. |
| 13 | Default back gesture | Platform-native. iOS: edge swipe-back. Android: predictive back, no swipe. Full-screen swipe and other gestures are opt-in per route or app-wide. |
| 14 | Shared elements | Our own system, not Hero. It has to fly across nested navigators and tabs, and morph shape, radius and colour. |

---

## 2. Milestone 1: animation engine

**Goal:** prove that one transition definition can drive any route, in any Navigator, under any input (time, spring, finger, system back), with both pages animating and no dropped frames.

**Package:** `packages/glide_transitions`. It has no dependency on the router or on go_router.

### Exit criteria

M1 is done when the example app shows all of these and tests cover them:

1. **Works everywhere.** The same transition object works in all three places:
   - `Navigator.push` (as a `Route`)
   - Navigator 2.0 pages (as a `Page`)
   - go_router's `pageBuilder` (as a `Page`)

   The example app demonstrates each one.
2. **Both pages animate.** The incoming transition decides how the outgoing page leaves, even when the outgoing page is a plain `MaterialPageRoute`.
3. **Any transition is interactive.** Any preset or custom transition can be driven by:
   - an edge swipe in any direction;
   - a full-screen swipe;
   - drag-to-dismiss.

   On release, the transition completes or cancels based on the finger's velocity, and gestures give way to scrollables inside the page that scroll on the same axis. Defaults are platform-native (decision 13): edge swipe on iOS, predictive back on Android; everything else is opt-in.
4. **Android predictive back** (Android 14+) drives any transition, not only the Material default.
5. **Timing is pluggable.** Each transition can run on a duration plus curve or on a spring simulation, and can be interrupted and reversed mid-flight.
6. **Reduce motion is respected.** When `MediaQuery.disableAnimations` is set, every transition falls back to a configurable simple transition.
7. **The starter catalogue is complete.** The Phase A presets in §4 all exist, along with composition operators and a fully custom builder.
8. **Frame times are measured.**
   - Each preset's push, pop and gesture are profiled on one low-end Android device and one 120 Hz iPhone, in profile mode, on a deliberately heavy reference page.
   - p90/p99 build and raster times are recorded in `docs/benchmarks/`.
9. **Tests.**
   - Every preset has widget tests at progress 0, 0.5 and 1.
   - The interaction tests cover gesture complete/cancel and predictive back.
10. **Presentations are routes** (added 2026-12-03). Sheets, dialogs, side panels, popovers and full-screen covers are pushed and popped like pages, so push and pop see them, they return typed results, close with back and predictive back, and can be declared as router pages (a deep link can open a sheet). Any transition and gesture works on any presentation, applied to the presented surface; the page underneath follows the presentation.
11. **Navigation is observable** (added 2026-12-03). One event stream reports every push, pop, replace and removal, with the navigator it happened in, why a route was popped (code, swipe, predictive back, barrier tap), how long each transition took and, optionally, its frame times. Our routes report themselves in every navigator; one observer per navigator adds routes from elsewhere. It costs nothing while no one listens.

### Status (2026-12-03, branch `m1-animation-engine`)

| # | Criterion | Status |
|---|---|---|
| 1 | Works everywhere | **Done.** Tested with `Navigator.push`, the Pages API and go_router. The example app uses `Navigator.push` and the Pages API (and, since M2, the glide router, itself built on the Pages API); `example/go_router_app` shows go_router, with its own tests. |
| 2 | Both pages animate | **Done**, including over a plain `MaterialPageRoute`. Limits: a *foreign* route underneath whose result type is incompatible with ours (e.g. `MaterialPageRoute<int>` under a `<String>` route) stays still, because Flutter's own hand-over checks the type; between our own routes it always works. A route with `fullscreenDialog: true` doesn't animate the page underneath and can't be swiped or predictive-backed (Flutter semantics). |
| 3 | Any transition is interactive | **Done.** A full-page swipe or drag-to-dismiss gives way to a scrollable on the same axis until it reaches its edge, then the same drag moves the page (a list at the top closes its sheet; pushing the page back returns the drag to the list). Limit: a scrollable with explicit `ClampingScrollPhysics`/`BouncingScrollPhysics` isn't held still while the page is pulled. Checked on the iPhone: dragging a sheet's grid down closes the sheet. |
| 4 | Predictive back | **Done**, in tests (through the same engine messages Flutter's own tests use, including nested navigators) and on the moto g06 power (Android 15, gesture navigation): the system back gesture drives the blob page and the stacked sheet, cancels back to rest, and commits; the log reports `by predictiveBack`. The device check found a bug the tests couldn't: a drag recognizer alone in the gesture arena won as soon as the finger landed, so the touch Android cancels to start its back gesture began (and ended) a drag that blocked predictive back. Drags now start only past the threshold. |
| 5 | Pluggable timing | **Done**: curve or spring, finger velocity carried into the spring (tested: a fast release pops faster than a slow one from the same point), reversal mid-flight without a jump. Navigation that happens during a gesture (a push, or the route being removed) settles the page and releases the gesture state. |
| 6 | Reduce motion | **Done.** |
| 7 | Starter catalogue | **Done**: every Phase A preset, `+`, `interval`, and a custom cube transition in the example. |
| 8 | Frame times measured | **Done.** moto g06 power (60 Hz) and iPhone 16 Pro (120 Hz), in profile mode (`docs/benchmarks/`). On both, every animation frame fits the budget; the missed frames are the first frame of a push (building the heavy page) and first-time GPU setup. The iPhone run drives itself (`lib/benchmark_main.dart`) because `flutter drive` can't drive iOS 27 with Flutter 3.35. |
| 9 | Tests | **Done**: 157 engine tests, plus the example apps' tests. Every preset is checked at exactly 50% (pinned via predictive back) for both pages' position, scale and opacity, and pushed and popped end to end. Mid-transition frames of the main presets were also rendered to images and checked by eye. |
| 10 | Presentations are routes | **Done**: sheet (fit or fixed height, keyboard-aware, stacked), dialog, side panel, popover, cover, each as `Route` and `Page`, tested for layout, barrier, results, gestures, hand-over and RTL. The example opens a sheet as a router route (`EditProfileRoute`) and a dialog route from inside a feature; `example/go_router_app` declares a sheet as a go_router page (`/sheet`). Not built: sheet detents; reveal transitions (blob, morph) on a surface are clipped to it rather than growing out of the tapped widget. |
| 11 | Navigation is observable | **Done**: `NavigationMonitor`, tested for push/pop/replace/remove, pop causes, cancelled gestures, foreign routes through the observer, nested navigator names and measuring-frame timing. On the iPhone it reported every transition with its frame times. The example app logs to the console and has a Navigation log screen. |

---

## 2a. Milestone 4: motion, phase B and C (exit criteria, written 2026-12-03)

M4 is done when the example app shows all of these and tests cover them:

1. **Shared elements.** A `SharedElement(tag:)` on two pages flies between them on push and pop, following the route's progress, so swipe-back and predictive back drive it and it can fly halfway and back. It flies across navigators (a tab's page to a page above the tabs, a page to a sheet), morphs size, corner radius and colour, and is drawn in the overlay of the navigator the new page opens in (a flight inside a tab stays under the tab bar). Every ending leaves no flight behind and both ends visible, with exactly one copy on screen at the first and last frame: completed, gesture cancelled, pop mid-push, a push mid-flight, a link replacing the stack, a guard closing the route, the navigator disposed, reduced motion (no flight). Works with go_router too. Checked on both phones, with frame times with and without a flight. Tab-to-tab switches don't fly (yet).
2. **Container transform into a surface** (gap G3): a widget grows into a sheet or dialog.
3. **Phase B presets:** flip, door, carousel, cube (moved into the package, keeping its catalogue id), wipe, depth parallax, blur scrim; each tested at 0, 0.5 and 1 like Phase A, and benchmarked.
4. **Shader add-on package** (`glide_shaders`, so apps that don't use shaders don't ship them): dissolve, ripple, pixelate, page curl, glitch, with a fallback where shader filters aren't supported; checked on both phones.

Status (2026-12-04): **done.** Parts 1 to 4 are built, covered by tests and checked on both phones:

- **Device check:** passes on the iPhone (edge swipes) and on the Moto (system back). On the Moto it adds predictive back driving a shared-element flight half-way, then cancelled and committed.
- **Benchmarks:** shared-element flights, the expressive presets and the shader presets, on both phones.
- **Shaders:** each one seen drawing mid-transition on both phones (Impeller on Metal and on Vulkan).

## 3. Architecture (proposal)

```
app shell + feature packages
        │
        ▼
glide_router              typed routes, modules, flows, tabs, guards, deep links   (M2+)
        │ depends on
        ▼
glide_transitions         transition model, drivers, gestures, Route/Page classes  (M1)
        │
        ▼
Flutter Navigator / Overlay
```

- **Build on Flutter's Navigator** rather than a custom stack renderer. This keeps dialogs, `PopScope`, `ModalRoute.of`, Hero, accessibility, state restoration and go_router compatibility working for free. A custom renderer would buy full control over multi-page composition, but every one of those would then have to be rebuilt.
- **The dependency only points down.** The router depends on transitions, never the other way round.

### Flutter foundations (checked in the 3.35 source)

| Need | Flutter hook |
|---|---|
| Drive a route's animation from a gesture | `TransitionRoute.controller` (`@protected`, usable in subclasses) and `navigator.didStartUserGesture()`. This is how the Cupertino back swipe works. |
| Incoming route animates the outgoing one | `ModalRoute.delegatedTransition`. The route below receives it as `receivedTransition`. |
| Spring / physics timing | `TransitionRoute.createSimulation({required bool forward})` |
| Predictive back | `TransitionRoute.handleStartBackGesture` / `handleUpdateBackGestureProgress` / `handleCommitBackGesture` / `handleCancelBackGesture`, fed by `WidgetsBindingObserver.handleStartBackGesture` (widgets layer, so no Material dependency). The example's Android manifest also needs `android:enableOnBackInvokedCallback="true"`. |
| Freeze heavy pages during a transition | `SnapshotWidget` / `SnapshotController` and `TransitionRoute.allowSnapshotting` |
| Shader effects on live content | `ImageFilter.shader`. Only available under Impeller (`ImageFilter.isShaderFilterSupported`), so it needs a fallback. |
| go_router interop | go_router 17's `pageBuilder` returns any `Page<dynamic>`, so a custom `Page` subclass is enough and the package needs no go_router dependency. |

---

## 4. Animation engine (proposal)

### The core idea

"Every way possible" stays manageable if three things are kept separate. Then every transition can be combined with every driver and every presentation.

- **Transition:** what it looks like. A pure function of progress (0 → 1), with two halves:
  - `enter`: how the incoming page appears;
  - `exit`: how the outgoing page leaves.

  It can also have an optional decoration layer, such as a scrim or a shared-element flight.
- **Driver:** what moves the progress. Duration plus curve, spring, finger drag, predictive back, or any external `Animation<double>` (e.g. scroll position).
- **Presentation:** what kind of route it is. Full page, modal sheet, dialog, popover, side panel, full-screen cover or overlay, each with its own barrier and opacity rules.

### API (as built in M1; names provisional until publishing)

```dart
// Presets
final slide = RouteTransitions.slide(from: TransitionEdge.end);

// Compose (left wraps right), retime, or play part of the progress
final fadeScale = (RouteTransitions.fade() + RouteTransitions.scale(begin: 0.92))
    .withTiming(curve: Curves.easeOutCubic);
final staggered = RouteTransitions.fade().interval(0, 0.5) + RouteTransitions.slide();

// Fully custom, controlling both pages
final custom = RouteTransition(
  enter: (context, animation, child) => /* incoming page */,
  exit: (context, animation, child) => /* page underneath */,
);

// Drivers
final springy = slide.withSpring(); // or withSpring(SpringDescription(...))
final swipeable = slide.withGestures(const [
  BackGesture.edge(),            // iOS-style, from the start edge
  BackGesture.dragToDismiss(),   // down, anywhere on the page
]);
// Android predictive back is on by default: copyWith(predictiveBack: false) to opt out.

// Plain Navigator
Navigator.of(context).push(TransitionPageRoute(transition: swipeable, builder: (_) => const DetailScreen()));

// go_router (or any Pages API router)
GoRoute(
  path: '/detail',
  pageBuilder: (context, state) => TransitionPage(key: state.pageKey, transition: swipeable, child: const DetailScreen()),
);
```

```dart
// Presentations: sheets, dialogs, side panels, popovers and covers are routes
final String? sort = await Navigator.of(context).push(TransitionPageRoute<String>(
  presentation: const SheetPresentation(stacked: true), // or DialogPresentation(), SidePanelPresentation(),
  builder: (context) => const SortSheet(),               // PopoverPresentation(anchor: rect), CoverPresentation()
));

// ... and router pages: a deep link to /profile/edit opens the sheet
GoRoute(
  path: 'edit',
  pageBuilder: (context, state) => TransitionPage<bool>(
    key: state.pageKey,
    name: state.uri.toString(),
    presentation: const SheetPresentation(),
    child: const EditProfileSheet(),
  ),
);

// Observability
NavigationMonitor.logToConsole();                    // [nav] push   /profile (ProfileScreen, blob) on root, over /
NavigationMonitor.listen((event) => analytics.log(event));  // or crash-report breadcrumbs
GoRouter(observers: [NavigationMonitor.observer()]);  // adds MaterialPageRoutes, showDialog, ...
```

**Presentations.** A `RoutePresentation` decides what a route is on screen: where its surface sits, its shape and background, its barrier, and its defaults (transition, gestures). They are `PageRoute`s with `opaque: false`, like Flutter's `CupertinoSheetRoute`: a page underneath can react through the normal hand-over (the stacked sheet shrinks it), and nothing underneath moves unless the presentation's transition asks. Defaults:

| Presentation | Default motion | Default gesture | Barrier | Underneath |
|---|---|---|---|---|
| `PagePresentation` | as given | platform | none | covered |
| `SheetPresentation` | slides up its own height, critically damped spring | drag down (hands over from a list at the top) | dimmed, tap closes | still, or shrinks back with `stacked: true` |
| `DialogPresentation` | fades in from 90% | none | darker, tap closes | still |
| `SidePanelPresentation` | slides in from its edge, spring | swipe back towards the edge | dimmed, tap closes | still |
| `PopoverPresentation` | grows from the anchor's corner | none | clear, tap closes | still |
| `CoverPresentation` | rises full screen | none (back and predictive back only) | none | covered |

Menus and toasts stay outside the route stack: they don't take focus or a back press, so making them routes would be wrong.

**Observability.** `NavigationMonitor` events (`RouteChanged`, `TransitionStarted`, `TransitionEnded`, `TransitionFrames`) hold descriptions only (name, widget type, presentation, transition, navigator, a stable route id), never route arguments, so they are safe to log or send. Each transition also appears as a span in the DevTools timeline. Frame reports match the engine's frame timings to the frames a transition drew, by frame number. The router (M2) will add its own events (redirects, guards, deep-link resolution) to the same stream.

Not built yet: an app-wide default through `ThemeData.pageTransitionsTheme`, `BackGesture.pinch`, sheet detents (snap points such as half and full height), and growing a widget into a sheet or dialog (a container transform into a surface; today reveal transitions on a surface are clipped to it).

### Catalogue, phased

| Phase | When | Contents |
|---|---|---|
| **A** | M1 | Slide (4 directions), fade, scale, fade-through, shared axis (x/y/z), zoom (Android style), parallax slide (iOS style), modal slide-up, none. Composition operators. Custom builder. |
| **B** | M4 | 3D (cube, flip, door/fold, carousel), clip reveals (circular from the tap point: **built early** as `RouteTransitions.circularReveal`; wipe), fluid shapes **built early**: `blob` (grows out of the tapped button), `morph` (the tapped card stretches into the page), `liquidSwipe` (onboarding-style liquid bulge from any edge), `drip`, `liquidFill`, and `shapeReveal` for any custom shape, container transform, iOS-style stacked sheets (the page underneath scales back), depth parallax, blur scrim, and a choreography API so widgets inside a page can animate in step with route progress (**built early** as `TransitionReaction` / `ElementMotion`: elements on the covered page ripple away from the transition's origin, the source element hides, and the incoming page's content rises in a stagger, all reversible). |
| **C** | M4+ | Our own shared-element system (decision 14). Elements fly across nested navigators and modules, which Hero can't do because each Navigator has its own HeroController, and morph shape, radius and colour. Shader effects (dissolve, ripple, pixelate, page curl, glitch). |

Shader effects go in a separate add-on package. Shader assets declared in a package's pubspec ship inside every app that depends on it, used or not.

**Gestures (from M1):** edge swipe and full-screen swipe in any direction, drag-to-dismiss, predictive back, all with scroll-conflict handling. Pinch-to-close comes later.

### Material 3 alignment (2026-12-03)

From m3.material.io, *Transition patterns* and *Applying transitions*. The defaults follow it; each rule has a test.

| M3 pattern | Use for | Here |
|---|---|---|
| Container transform | Hero moments, shallow hierarchies (a card into its detail) | `SharedElement` with a container colour; `morph`, `blob`. Not for deep, utility hierarchies. |
| Forward and backward | One level down (list to detail). Android: short slide with fades; iOS: parallax | `adaptive()` → `fadeForwards()` on Android, `parallax()` on iOS |
| Lateral | Peers (tabs, carousels, albums): slide the full width together, no fade, no parallax | `lateral()`. Not for hierarchy, not for top-level destinations. |
| Top level | Navigation bar, rail, drawer: quick fade out, then fade in, no connection | `NavTabs` default: `fadeThrough()` |
| Enter and exit | Dialogs, menus, sheets, panels. Android: expand along one axis (no scale: it implies elevation); iOS: uniform scale in, fade out. Enter away from the nearest screen edge (menu at the top expands down; sheets from the bottom; a nav drawer from the start) | `DialogPresentation` (Android: opens vertically from its centre; iOS: scales in, fades out), `PopoverPresentation` (expands away from its edge), `SheetPresentation` (slides from the bottom, never fades) |

Rules applied:
- **Clean fades.** Fade the old content out before fading the new in; keep any cross-fade short and in the fastest part of the motion. Shared-element flights fade through when a container colour carries the shape, and otherwise cross-fade only over progress 0.15 to 0.4. Fades on dialogs and menus run over the first 35 %. Sheets don't fade.
- **Unified direction.** Elements move as a group along one axis, rather than many moving independently. Reactions to a container transform (`ReactionField.radial`) now recede in place, in a wave from the tapped element, instead of each flying off its own way (`spread: true` keeps the old look).
- **No jump cuts** by default (`none()` exists for efficiency).
- **Simple style.** Springs are critically damped: no bounce on common transitions.
- **Reduced motion.** Subtle fades instead of slides and scales; no parallax or shape morphing (reactions, flights and reveals are off; presentations fade).
- **Coherent spatial model.** Sheets from the bottom, panels from their edge, menus away from their edge.

Not adopted yet: M3 notes that transitions will move to its "motion physics system" (springs); ours already allow springs per transition. Skeleton loaders are content, not navigation, and stay out of scope.

### Transition precedence

From highest to lowest:

1. per-call override;
2. from→to rule, e.g. "list → detail uses container transform" (router only);
3. route default;
4. module default (router only);
5. app default;
6. platform default.

Reduce motion overrides all of these.

### Cost transparency

Each preset is documented with a cost tier:

- **cheap:** opacity and transforms only, composited;
- **medium:** clipping;
- **expensive:** blur, shaders, `saveLayer`.

Heavy pages can opt into snapshotting during the transition. The trade-off is that their content is frozen while it animates.

---

## 5. Router (M2 built; M3 proposal)

### Built in M2 (2026-12-03)

```dart
// profile_api: contract package, depended on by any feature that opens profile
class ProfileRoute extends NavRoute<void> { const ProfileRoute(); }
class EditProfileRoute extends NavRoute<bool> { const EditProfileRoute(); }

// feature_home: depends on profile_api, never on feature_profile
await context.nav.push(const ProfileRoute(), origin: TransitionOrigin.of(tile));

// feature_profile: owns the screens
class ProfileModule extends NavModule {
  @override
  void register(NavRegistry routes) {
    routes
      ..add<ProfileRoute>((context, _) => const ProfileScreen(),
          level: NavLevel.root,
          transitionFor: (context, route, origin) => origin == null ? ... : RouteTransitions.blob(origin: origin))
      ..add<EditProfileRoute>((context, _) => const EditProfileSheet(),
          presentation: const SheetPresentation(stacked: true));
  }
}

// app shell
final nav = NavController(modules: [AppModule(), HomeModule(), ProfileModule()], initial: const ShellRoute());
MaterialApp.router(routerConfig: nav.routerConfig);
```

- **Foundation:** Flutter's `Router` and Pages API. Each stack (root, a tab, a flow) is a `NavStack` shown by its own `Navigator(pages:)`. Pages are built once per entry and reused, so a push or pop never rebuilds the screens underneath (tested by build counts).
- **Resolution:** by route type, a map lookup. Unregistered or duplicate routes fail with errors that name the route, the modules and the fix.
- **Results:** `push` returns `Future<R?>`, typed by the route instance. Every exit completes it exactly once (tested per exit: value, `Navigator.pop`, back button, swipe, predictive back, barrier, replace, popUntil, disposal). A wrong-typed result is refused before it reaches the Navigator, which would otherwise break midway. Pops by code go through the Navigator's own `pop`, the same path as a back press.
- **Where a route opens:** `NavLevel.nearest` (the pushing screen's stack) or `.root` (above tabs and flows). Default: pages nearest, other presentations (sheets, dialogs, covers) root. The module chooses; a push can override.
- **Origin:** a push can pass `origin:` (the tapped widget's rect); the registration's `transitionFor` turns it into a transition (a blob). It is never a field of the contract route.
- **Tabs** (`NavTabs`): a stack per tab, created on first show, kept with its state while hidden (offstage, tickers off); switches play any `RouteTransition` (fade-through by default); reselecting goes to the tab's root; back returns to the first tab before leaving. Found on the Moto and fixed: a tab Navigator at its root made Android stop sending back presses (Navigators ignore a `PopScope` when telling the platform whether they handle back); `NavTabs` now answers for itself. Also fixed for go_router apps: predictive back could close a page in a hidden tab.
- **Flows** (`NavFlow`, `addFlow`): a nested stack that closes as a whole with a typed result; back on the first step leaves it.
- **Back:** offered to the visible stack first (open tab, running flow), then outwards, through each Navigator's `maybePop` (so `PopScope` works).
- **Without a context:** `NavController` is a `Nav` acting on the visible stack. **Tests:** `FakeNav` and `missingRoutes` in `package:glide_router/testing.dart`.
- **Observability:** our routes report themselves; every router Navigator also gets a monitor observer (for `showDialog` and other foreign routes); tab switches are `TabSelected` events; stacks name their Navigators (`root`, `HomeRoute tab`, `SendMoneyFlow flow`).

### Built in M3 so far (2026-12-03)

```dart
// Links: parsed only when one arrives; pushing never touches paths.
routes.add<EditProfileRoute>((context, _) => const EditProfileSheet(),
    presentation: const SheetPresentation(stacked: true),
    link: RouteLink('/profile/edit',
        decode: (_) => const EditProfileRoute(),
        parent: (_) => const ProfileRoute()));      // the stack behind it

// Guards: app, module, route; allow, block, redirect; may wait.
class ProfileModule extends NavModule {
  @override
  List<NavGuard> get guards => [requireSignIn(session)];
}
NavController(..., refreshGuards: session);           // re-checked on sign-out

// Lazy modules: register and set up on first use.
class PaymentsModule extends NavModule {
  @override
  Set<Type> get routeTypes => const {SendMoneyFlow};
  @override
  FutureOr<void> onEnter() => openDatabase();         // awaited before the first screen
  @override
  void onExit() => closeDatabase();                   // after the last screen has animated away
}

// Tabs declared in registration, so a link can open one before it is built.
routes.addTabs<ShellRoute>(tabs: (_) => const [HomeRoute(), GalleryRoute()],
    builder: (context, route, tabs) => AppShell(tabs: tabs));
```

- **One admission path** for every push, replace and link step: lazy registration, module setup (`onEnter`, awaited), guards (app → module → route), then the stack. Synchronous when nothing waits, so plain pushes still show in the same frame. While something waits: a double tap opens once (both callers get the result); a disposed controller or a closed target stack gives null.
- **Guards** can push their own routes and wait (sign in, then continue). Redirect loops fail naming the routes. `refreshGuards` re-checks open routes: a route no longer allowed closes with everything above it (pushes complete with null), and a redirect opens. Raw `Navigator.push` routes aren't guarded. `GuardDecided` events.
- **Links** build the stack behind them through `parent` (a tab root opens that tab). Literal segments beat parameters. Every route in the chain passes its guards. A link replaces what is open, like go_router's `go`: closed routes' pushes complete with null, and `PopScope` isn't consulted. Unknown or malformed links (a throwing `decode`) go to `onUnknownLink` and never throw. A newer link wins over one still waiting. `LinkOpened` events name the matched pattern, never the link (which may carry tokens). `linkTo` encodes a route. Cold start (launch link) and warm (`pushRouteInformation`) arrive through `Router`; platforms that send the whole custom-scheme URI are handled.
- **Lazy modules** list the route types others open (`routeTypes`); a module's private routes needn't be listed. `isRegistered` and `missingRoutes` count declared types. With 50 lazy modules, startup runs one `register` (the eager one): tested by count. A link registers the lazy modules when no registered link matches. `ModuleChanged` events.
- **Example:** `session_api` (Session, `SignInRoute`, `requireSignIn`); profile is guarded; payments is lazy; links for every main screen on the `glide://example/...` scheme (Android intent filter, iOS URL type).

### M3, still to do

- ~~Check links on the phones~~ **Done** (2026-12-03; the iPhone also checked `/send`, which registers the lazy payments module, and a link replacing the running flow). moto g06 power: cold and warm (`adb shell am start -d glide://example/...`), back through the built stack, a link registering the lazy payments module, a link replacing the running flow. iPhone 16 Pro (iOS 27): cold and warm (`devicectl ... --payload-url`). The device checks found and fixed: a startup crash (the log scheduled with Flutter before `runApp`), sheets following the phone's dark mode in a light app (`PresentationTheme`), and a closing flow reporting its step as popped. **iOS 27 needs a host bridge:** Flutter 3.35 delivers links from the app delegate, which UIScene apps never receive, so the example's `LinkSceneDelegate` (`ios/Runner/AppDelegate.swift`) forwards them, retrying until the router takes them (on a cold start it isn't listening yet). Expect to drop it when Flutter handles scene links itself.
- ~~State restoration~~ **Done** (2026-12-03). The Router saves the stacks (each route as its link, the open tab, each tab's stack) and restores them into a fresh controller; restored routes pass their guards again (a route no longer allowed stays closed, with nothing above it); a stack is saved up to its first route without a `RouteLink`; flows restart at their first step. Apps opt in with `restorationScopeId`. Tested with `restartAndRestore` (a fresh controller each time); checked on the moto g06 power by killing the process in the background (`am kill`) and relaunching: Home → Profile → Edit sheet came back. **Not working on iOS 27 with Flutter 3.35:** with a restoration identifier on the Flutter view and the app delegate's opt-in, the iPhone 16 Pro still relaunched fresh after the app was backgrounded and its process killed. Flutter's restoration data rides on UIKit's per-view-controller restoration, which scene-based apps (required on iOS 27) don't use; bridging it would need Flutter's private engine API. Revisit when Flutter supports scene restoration (iOS rarely kills apps, so the cost is low meanwhile).

### Transitions across modules (works today)

Nothing in `glide_transitions` depends on where a screen's code lives:

- **The origin is a plain `Rect`.** A feature hands up the tapped widget's screen rect, so no widget or type crosses the module boundary.
- **Exit halves attach to the route below,** whatever module or route type it came from.
- **Reacting elements find their covering route** through the route tree, including through nested navigators. For example, a tab's content reacts when a page opens on the root navigator above the tabs.

The example app demonstrates all three with real feature packages and a tab bar, and `example/app/test/app_test.dart` tests it.

### Dependency rule

- Features depend on the router, the transitions package and **contract packages**, never on another feature's implementation.
- The app shell depends on everything.
- The example app has `profile_api` and `payments_api` contract packages (M2).

---

## 6. Performance (proposal)

These are hypotheses to measure, not claims.

| Hypothesis | How it's measured |
|---|---|
| Typed push costs a map lookup; only deep links pay for path parsing. | Microbenchmarks (`benchmark_harness`): resolution and deep-link decode with 500 registered routes. |
| Push/pop rebuilds only the pages that changed; screens don't rebuild when unrelated navigation state changes. | Widget tests that count builds per push/pop. |
| Composited transitions plus optional snapshotting keep heavy pages under the frame budget. | `integration_test` + `traceAction` + `TimelineSummary` in profile mode: p90/p99 build and raster times per preset for push, pop and gesture. |
| Startup doesn't grow with the number of modules. | Startup trace with 1 vs 50 registered modules. |
| Faster than the alternatives. | A comparison app with the same screens on go_router and auto_route (M5). **Measured 2026-12-04: no difference.** Push, pop and link times match go_router and auto_route within 1 ms on both phones, and glide_router's setup with 500 routes in 50 modules is 4–15 ms. The claim is "as fast", not "faster" (see `docs/benchmarks`). |

---

## 7. Interop and adoption

- **The transitions package is the on-ramp.** It ships `Page`, `Route` and `PageTransitionsBuilder` types, so an existing go_router app can adopt the animations without touching its routing. go_router is a dependency of the example app only.
- **Router migration is per app** (decision 12). A go_router → glide_router migration guide ships with M5. Typed routes keep the switch mostly mechanical.

## 8. Non-goals for v1

- Syncing the web address bar and browser history. The deep-link codecs make it straightforward to add after v1.
- Code generation.
- A dependency injection container or a state management solution. Only lifecycle hooks are provided.
- Replacing Flutter's Navigator with a custom stack renderer.
- Running go_router and glide_router side by side in one app.
- Android Play Store deferred components.

## 9. Roadmap

| Milestone | Contents |
|---|---|
| M0 | Repo setup. **Done.** |
| M1 | Animation engine (§2), plus presentations and observability. **Done** (2026-12-03): every exit criterion met, benchmarked on both phones, predictive back checked on Android. |
| M2 | Typed multi-module router: routes, modules, results, flows, tabs. Example app restructured with contract packages. **Done** (2026-12-03), checked on the moto g06 power (back key, predictive back, tabs, flow) and the iPhone 16 Pro (`lib/device_check_main.dart`: 20 scripted checks of edge swipes in tabs, sheets and flows, all passing; 3 frames over the 8.3 ms budget in 14 transitions). |
| M3 | Guards, deep links, lazy modules, state restoration. **Done** (2026-12-03): guards, links, lazy modules and restoration, checked on the phones (links on both; restoration on Android; restoration on iOS 27 needs Flutter's scene support). |
| M4 | Animation phases B and C, shared elements, shader add-on package. **Done** (2026-12-04): shared elements, the container transform (G3), the expressive presets and `glide_shaders`, checked and benchmarked on both phones (see §2a). |
| M5 | Comparative benchmarks, docs, migration guide, final names, publish 0.1.0. **Done** (2026-12-04): glide_transitions, glide_router and glide_shaders 0.1.0 published on pub.dev; repository public at github.com/A-Kashif108/glide. Comparison with go_router and auto_route on both phones, performance plan items P1–P4 built and measured, READMEs, go_router migration guide. |
| Later | Web URL sync, pinch-to-close, optional code generator. |

---

## 9a. Known gaps

Tracked until fixed; each must be resolved or documented as a limit before publishing (M5).

| # | Gap | Where it shows | Why | Plan |
|---|---|---|---|---|
| G1 | **State restoration doesn't run on iOS 27** | iPhone 16 Pro: backgrounded, process killed, relaunched fresh (2026-12-03) | Flutter 3.35 keeps restoration data in UIKit's view-controller restoration, which scene-based apps (required on iOS 27) don't use. Our router side works (tested; checked on Android). | Re-test on every Flutter upgrade; drop when Flutter restores under UIScene. Bridging now would need Flutter's private engine API. Low impact meanwhile: iOS rarely kills apps, and a user's swipe-away discards state anyway. |
| G2 | **iOS 27 apps need a link bridge** — *fixed in Flutter 3.47* | Without it, iOS ignores deep links (cold and warm) on Flutter 3.35 | Flutter 3.35 delivers links from the app delegate, which UIScene apps never receive | Flutter 3.47.7 forwards scene URL opens to the router itself (checked on the iPhone 16 Pro, 2026-12-04: cold and warm links with `FlutterSceneDelegate` and no bridge). `LinkSceneDelegate` is only needed on Flutter 3.35–3.4x. On 3.47 the app delegate's `application(_:open:)` isn't called under UIScene; plugins get links through `FlutterSceneLifeCycleDelegate` / `addSceneDelegate`. |
| G3 | ~~Reveal transitions on a surface are clipped to it~~ **Resolved (M4)** | A blob into a sheet appears from the sheet's edge | The reveal acts on the presented surface | `RouteTransitions.containerTransform` grows the tapped widget into a sheet or dialog (or a page): it starts outside the surface and ends on it. Reveal shapes (blob, morph) stay clipped to a surface; use the container transform there. |
| G4 | **No sheet detents** | Half/full snap points | Not built | M4 or later. |
| G5 | **The first frame of a push builds the whole page** — *motion part resolved (M5)* | One slow frame on heavy pages (both phones); the animation then jumped ahead by the stall (Moto: first motion frame 33–50 ms into the transition, for every router) | A page-build cost. Routes pushed through the Pages API start their ticker mid-frame, so the build counted as animation time | The route's controller now keeps a real stall out of the clock (`RouteTransition.skipSlowFirstFrame`): first motion frame at one frame period (11 ms on the Moto). The build itself remains; building ahead on intent (§11, P1) is the plan for it. |

## 10. Open questions

1. **Final names** for the router and transitions packages.

## 11. Performance and feel plan (proposal, 2026-12-04)

Goal: better than go_router and auto_route on overall performance and feel, not only speed. Based on the comparison on both phones (`docs/benchmarks`) and the research in `docs/RESEARCH.md`.

**Where glide stands now**

| Axis | glide | Measured |
|---|---|---|
| Push/pop/link on light pages | Level | All three within 1 ms; a Navigator-bound cost |
| Deep stacks | **Ahead of go_router** | go_router rebuilds every covered page (20 builds per push and pop at depth 10). On the Moto at depth 10, a pop takes 62 ms against glide's 27; on the iPhone, 26 against 7. auto_route stays flat like glide |
| Startup (setup + first page) | **Ahead** | Moto: 25 ms; go_router 31; auto_route 37 |
| Smooth start after a slow build | **Ahead** | First motion frame on the Moto: 11 ms in, against 50 ms for the others' default transitions. go_router apps get it too through `TransitionPage` |
| Frame cost while animating | Level | Same build and raster times when all three use the same transition |
| Code size | Middle | Package 110 KB + 635 B/route; go_router 76 KB + 312 B; auto_route 85 KB + 1,740 B |
| Memory of deep stacks | Level (all keep every page built) | RSS deltas too noisy to rank |

**Ranked improvements** (each with how it would be measured):

1. **P1: build the destination on intent.** *Built: `Nav.prefetch` and `NavLink`.*
   - On pointer-down (`NavLink`) or `nav.prefetch(route)`, the real route is pushed held: built and laid out offstage, still at the start of its transition, not taking focus, not counted as open.
   - The push (on tap) runs the guards, then starts the transition without building the page.
   - Back, links, guard re-checks, another push, a drag or a touch with no tap drop it unseen.
   - Moving a pre-built page into the route (GlobalKey) was rejected: Flutter rebuilds every widget with an inherited dependency on a move, which is most of a page.
   - Heavy page, a push 100 ms after the prefetch, medians across three runs:
     - Moto: tap to first motion 23–34 ms against 41–66 ms; slowest frame build in the push 4–8 ms against 28–46 ms.
     - iPhone: tap to first motion 17 ms against 29–30 ms; slowest frame build 2.9 ms against 8.5–8.9 ms.
   - Items P1–P4 were rerun in the full comparison on both phones after they were built: no regressions, and no timeouts (the one-off iPhone pop timeout hasn't recurred).
2. **P2: navigation that is never blocked** (iOS 26). *Built.*
   - Swiping back or tapping back during a push reverses it from where it is.
   - No route ignores input while it animates, unlike Flutter's ~700 ms after predictive back (#153577).
   - Measure: ms of blocked input after each navigation; target 0.
3. **P3: route activity states** (Nav3 lifecycle capping). *Built: `RouteActivity`.*
   - A screen can tell whether it is entering, active, covered or leaving, and put off heavy work until its transition settles.
   - Measure: build p90 of transition frames on a page that loads data.
4. **P4: release covered routes.** *Built (`NavController(releaseCovered: true)`), opt-in.*
   - The top two pages stay built, so predictive back can show the one below.
   - Deeper pages let go of their widgets until they are about to show again.
   - Scroll positions survive (the route's page storage); the rest of a page's widget state does not, which is tested. Keep what matters in models.
   - Pages that host tabs or flows, and routes registered with `keepBuilt: true`, are never released.
   - Prior art: fragments' `onDestroyView`, react-freeze.
   - Measure: pages built, and the cost of returning to a released page.
5. **P5: route data loaders started on intent** (PALOMA, APPx, Remix).
   - A route declares its load; the load starts at prefetch or push, with a freshness policy.
   - Measure: time until content shows.
6. **P6: gestures and motion detail.**
   - Swipe back from anywhere in the content, giving way to scrolling (iOS 26).
   - Springs keep the finger's velocity.
   - Material's predictive back numbers.
   - M3 Expressive spring tokens as presets.
7. **P7: monitor metrics.** Hitch-time ratio (ms/s, Apple's thresholds), worst-5% frame rate (CHI 2023), and tap-to-first-motion against the 100 ms budget.
8. **P8: sheet detents** (G4).
