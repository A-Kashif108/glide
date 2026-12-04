# glide_transitions

Navigation transitions for Flutter that work with any Navigator: plain `Navigator.push`, the Pages API, or go_router's `pageBuilder`.

- **Both pages animate.** A transition describes the incoming page *and* the page it covers, even when that page is a plain `MaterialPageRoute`.
- **Every transition is interactive.** Edge swipe, full-page swipe, drag-to-dismiss and Android predictive back drive any transition, including ones you write yourself.
- **Composable.** Combine presets with `+`, play them over part of the progress with `interval`, retime them, or put them on a spring.
- **Respects reduced motion.** It falls back to a cross-fade when the platform asks for less motion.
- **Sheets, dialogs and panels are routes.** They push, pop, return results and close with back like pages, and can be router pages.
- **Observable.** One stream of events says where navigation went, why each route closed, and how each transition performed.

> Status: 0.1, early: the API may still change. Design notes, measurements and the research behind them: [design](https://github.com/A-Kashif108/glide/blob/main/docs/IDEATION.md), [benchmarks](https://github.com/A-Kashif108/glide/blob/main/docs/benchmarks/README.md), [research](https://github.com/A-Kashif108/glide/blob/main/docs/RESEARCH.md).

Part of **glide**: [`glide_router`](https://pub.dev/packages/glide_router) builds a typed, multi-module router on it, and [`glide_shaders`](https://pub.dev/packages/glide_shaders) adds shader transitions.

## Usage

```dart
// Navigator.push
Navigator.of(context).push(
  TransitionPageRoute(
    transition: RouteTransitions.parallax(),
    builder: (context) => const DetailScreen(),
  ),
);

// go_router
GoRoute(
  path: '/detail',
  pageBuilder: (context, state) => TransitionPage(
    key: state.pageKey,
    transition: RouteTransitions.sharedAxis(SharedAxis.horizontal),
    child: const DetailScreen(),
  ),
);
```

### Following Material 3

The defaults follow Material 3's transition patterns: `adaptive()` is M3's forward and backward pattern (`fadeForwards()` on Android, parallax on iOS), `lateral()` is for peers such as tabs and carousels, `fadeThrough()` is for top-level destinations, and shared elements are the container transform. Dialogs and menus open the way each platform does. Fades are clean (old content out before new in), and elements behind a container transform recede as one group. Details in the [design notes](https://github.com/A-Kashif108/glide/blob/main/docs/IDEATION.md).

### Presets

Everyday navigation:

- `adaptive()`: the platform's own (parallax on Apple platforms, `fadeForwards()` elsewhere). The default for pages.
- `fadeForwards()` (Material 3, Android), `parallax()` (iOS), `lateral()` (between peers: tabs, carousels), `fadeThrough()` (top-level destinations), `sharedAxis()` (horizontal / vertical / scaled), `slide()`, `fade()`, `scale()`, `zoom()`, `modal()`, `none()`.

Grow out of what was tapped: `containerTransform()` (Material's container transform; the tapped card becomes the page, sheet or dialog), `blob()`, `morph()`, `circularReveal()`, `liquidSwipe()`, `drip()`, `liquidFill()`, and `shapeReveal()` for your own shape.

Expressive, for moments that should stand out: `cube()`, `flip()`, `door()`, `carousel()`, `wipe()`, `depth()`, and `blurScrim()` to add to another transition. Shader effects (dissolve, ripple, pixelate, glitch, page curl) are in [`glide_shaders`](https://pub.dev/packages/glide_shaders).

Growing out of the tapped widget:

```dart
Builder(
  builder: (buttonContext) => FilledButton(
    onPressed: () => Navigator.of(buttonContext).push(TransitionPageRoute(
      // A liquid blob in the button's colour that swells into the page.
      transition: RouteTransitions.blob(
        origin: TransitionOrigin.of(buttonContext),
        color: Colors.pink,
      ),
      builder: (_) => const DetailScreen(),
    )),
    child: const Text('Send'),
  ),
)
```

More fluid presets:

| Preset | What it does |
|---|---|
| `blob` | The tapped button morphs into a wobbling blob in its colour and swells into the page. |
| `morph` | Container transform: the tapped card's rounded rect stretches into the page. |
| `liquidSwipe` | Onboarding-style liquid bulge that pushes in from any edge, centred on the tapped widget. |
| `drip` | The page pours down from the top with dripping edges. |
| `liquidFill` | The page rises from the bottom like water under a moving wave. |
| `circularReveal` | A clean circle growing from the tap point. |

All of them play in reverse on pop, swipe-back and predictive back.

Write your own with `shapeReveal`: return the visible region for each progress value.

```dart
RouteTransitions.shapeReveal(
  path: (size, origin, t) => Path()
    ..addOval(Rect.fromCircle(center: origin.center, radius: size.longestSide * t)),
);
```

### Shared elements

Wrap a widget in `SharedElement(tag: ...)` on both pages, and it flies from one to the other on push and back on pop, following the transition's progress, so a swipe-back or predictive back can carry it half way and back. It flies across navigators (a tab's page to a page above the tabs, a page to a sheet), morphing size, corner radius (`borderRadius`) and colour (`color`). Unlike `Hero`, which is one per navigator, it works across nested navigators and routers.

```dart
// list
SharedElement(tag: 'avatar-${user.id}', borderRadius: 20, child: Avatar(user))
// profile
SharedElement(tag: 'avatar-${user.id}', borderRadius: 48, child: Avatar(user, size: 96))
```

### Make the rest of the screen react

Wrap elements in `TransitionReaction` (or call `.reactToTransitions()`), and the whole screen moves with the navigation instead of cutting:

- **When something opens from this page,** elements ripple away from the tapped widget, nearest first, shrinking slightly while the page dims. The tapped widget stays visible until the new page's shape fully covers it, then hides underneath it.
- **When this page opens,** its elements rise and fade in top to bottom, after the container has opened.

How elements move depends on the transition that covers the page:

| Covering transition | Elements on the page underneath |
|---|---|
| `blob`, `morph`, `circularReveal`, `shapeReveal` | Ripple away from the tapped widget, nearest first; the tapped widget hides under the shape. |
| `liquidSwipe` | Pushed away from the entering edge, in a wave spreading from where the bulge starts. |
| `drip` / `liquidFill` | Pressed down, top first / lifted up, bottom first. |
| `slide`, `parallax`, `modal`, `sharedAxis` (horizontal, vertical) | Drift away from the incoming edge, nearest that edge first. |
| `zoom`, `scale`, `sharedAxis` (scaled) | Spread outward from the centre. |
| `fade`, `fadeThrough` | Settle back slightly, all together. |

Custom transitions choose with `reaction: ReactionField.radial()`, `.fromEdge(edge)` or `.settle()`.

Both follow the transition's own progress, so they run in reverse on back, swipe-back and predictive back. The easing uses Material 3's standard and emphasized-decelerate curves.

```dart
Column(children: [
  SendButton().reactToTransitions(),
  BalanceCard().reactToTransitions(exit: const ElementMotion.scatter()),
  Header().reactToTransitions(enter: const ElementMotion.fade()),
]);
```

### Build your own

```dart
final RouteTransition flip = RouteTransition(
  duration: const Duration(milliseconds: 500),
  // The incoming page; animation runs 0 → 1 on push.
  enter: (context, animation, child) => FadeTransition(opacity: animation, child: child),
  // The page underneath; animation runs 0 → 1 as it gets covered.
  exit: (context, animation, child) => ScaleTransition(
    scale: animation.drive(Tween(begin: 1.0, end: 0.9)),
    child: child,
  ),
);
```

Builders run on every animation frame. Derive animations with `animation.drive(...)` rather than creating a `CurvedAnimation`, which needs disposing.

### Where a page is: `RouteActivity`

A page can tell whether it is `entering`, `active`, `covered` (by a page, sheet or dialog, or in a hidden tab) or `leaving`, and keep heavy work out of transitions:

```dart
@override
void initState() {
  super.initState();
  // Load once the page has arrived, not during its transition.
  RouteActivity.whenActive(context).then((shown) {
    if (shown && mounted) _load();
  });
}
```

`RouteActivity.listenableOf(context)` listens without rebuilding anything; `RouteActivity.of(context)` rebuilds the caller when it changes.

### Gestures and timing

```dart
RouteTransitions.slide()
    .withGestures(const [BackGesture.edge(), BackGesture.dragToDismiss()])
    .withSpring();
```

The defaults are platform-native: an edge swipe on iOS and macOS, nothing on other platforms.

Navigation never blocks input. A back swipe or predictive back can catch a page while it is still arriving and send it back from where it is. Once a back gesture is let go, the rest of the app takes taps at once, while the page finishes leaving. And when a page's first frame is slow to build, the transition starts from the beginning instead of jumping ahead by the stall (`RouteTransition.skipSlowFirstFrame`). Android predictive back is on everywhere unless you pass `copyWith(predictiveBack: false)`. Predictive back also needs `android:enableOnBackInvokedCallback="true"` on the `<application>` in your `AndroidManifest.xml`.

### Sheets, dialogs, side panels, popovers, covers

A `RoutePresentation` decides what a route is on screen. Because they are routes, they go through push and pop like pages: they return typed results, close with the back button and predictive back, show up in navigation events, and can be declared as router pages, so a deep link can open a sheet.

```dart
final String? sort = await Navigator.of(context).push(
  TransitionPageRoute<String>(
    presentation: const SheetPresentation(),
    builder: (context) => const SortOptions(), // Navigator.pop(context, 'Newest')
  ),
);

// go_router: /profile/edit is a sheet over the profile page.
GoRoute(
  path: 'edit',
  pageBuilder: (context, state) => TransitionPage<bool>(
    key: state.pageKey,
    presentation: const SheetPresentation(stacked: true),
    child: const EditProfileSheet(),
  ),
);
```

| Presentation | What it is |
|---|---|
| `SheetPresentation` | Anchored to the bottom, sized to its content (or a fixed share of the screen), above the keyboard. Drag down or tap outside to close; pulling down on a list that is at the top closes it too. `stacked: true` shrinks the page behind, iOS style. |
| `DialogPresentation` | Centred, grows in slightly while fading in. |
| `SidePanelPresentation` | Full height at the start or end edge; swipe it back to close. |
| `PopoverPresentation` | Attached to a widget (`anchor: TransitionOrigin.of(context)`), opening below or above it. |
| `CoverPresentation` | Full screen, for flows you finish or cancel. |
| `PagePresentation` | The default. |

Each has a default transition and gesture, and any transition or gesture can replace them: they then act on the sheet or dialog rather than the whole screen. The page underneath follows the presentation, not the transition: it stays still (or shrinks back under a stacked sheet), since it is still in view. The content should bring its own `Material` if its widgets need one.

### See where navigation goes

```dart
void main() {
  NavigationMonitor.logToConsole();
  runApp(const App());
}
```

(From the example app's benchmark on an iPhone 16 Pro. `MaterialPageRoute` is go_router's page for the tab shell.)

```
[nav] push   /profile (ProfileScreen, blob) on root, over MaterialPageRoute
[nav]   enter done /profile in 649ms (curve)
[nav]   frames enter /profile: 77 frames, 1 over 8.3ms; first build 7.6ms, worst build 7.6ms, worst raster 8.4ms
[nav] pop    bench-sheet (Material, sheet, sheet (stacked), by swipe) on root, back to MaterialPageRoute
[nav]   exit done bench-sheet in 937ms (gesture)
```

`NavigationMonitor.listen` gives the same events as objects (`RouteChanged`, `TransitionStarted`, `TransitionEnded`, `TransitionFrames`) for analytics or crash-report breadcrumbs, and `NavigationMonitor.history` keeps the latest ones. Events describe routes (name, widget type, presentation, transition, navigator) and never carry their arguments.

Routes of this package report themselves in every navigator. To include other routes (`MaterialPageRoute`, `showDialog`), add an observer to each navigator: `GoRouter(observers: [NavigationMonitor.observer()])`, and one per `StatefulShellBranch`. Give navigator keys a debug label (`GlobalKey(debugLabel: 'home-tab')`) to name them in events. Nothing is recorded until something listens; frame times are measured only when `measureFrames` is on (`logToConsole` turns it on).

## Known limits

- A full-page swipe or drag-to-dismiss gives way to a scrollable inside the page on the same axis until it reaches its edge. Explicit `ClampingScrollPhysics` or `BouncingScrollPhysics` on that scrollable skip the hand-over's physics, so the scrollable isn't held still while the page is pulled.
- Popover anchors are in global coordinates, so push popovers on a navigator that fills the screen.
- No sheet detents (half / full snap points) yet.
- Reveal transitions (`blob`, `morph`, `circularReveal`, ...) on a sheet, dialog or popover are clipped to that surface. To grow a widget into a sheet or dialog, use `containerTransform`.
- Shared elements don't fly between tabs when switching tabs.
- A non-package route underneath only animates out if its result type is compatible with the incoming route's (Flutter's own check).
- `fullscreenDialog: true` turns off the exit half, swipe gestures and predictive back for that route, matching Flutter's own routes.
