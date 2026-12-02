# waypoint_transitions (working name)

Navigation transitions for Flutter that work with any Navigator: plain `Navigator.push`, the Pages API, or go_router's `pageBuilder`.

- **Both pages animate.** A transition describes the incoming page *and* the page it covers, even when that page is a plain `MaterialPageRoute`.
- **Every transition is interactive.** Edge swipe, full-page swipe, drag-to-dismiss and Android predictive back drive any transition, including ones you write yourself.
- **Composable.** Combine presets with `+`, play them over part of the progress with `interval`, retime them, or put them on a spring.
- **Respects reduced motion.** It falls back to a cross-fade when the platform asks for less motion.

> Status: pre-alpha (milestone 1). See [`docs/IDEATION.md`](../../docs/IDEATION.md).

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

### Presets

`fade`, `slide`, `parallax` (iOS style), `scale`, `zoom` (Android style), `fadeThrough`, `sharedAxis` (horizontal / vertical / scaled), `modal`, `adaptive` (parallax on Apple platforms, zoom elsewhere), `none`.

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

### Gestures and timing

```dart
RouteTransitions.slide()
    .withGestures(const [BackGesture.edge(), BackGesture.dragToDismiss()])
    .withSpring();
```

The defaults are platform-native: an edge swipe on iOS and macOS, nothing on other platforms. Android predictive back is on everywhere unless you pass `copyWith(predictiveBack: false)`. Predictive back also needs `android:enableOnBackInvokedCallback="true"` on the `<application>` in your `AndroidManifest.xml`.

## Known limits

- A full-page swipe or drag-to-dismiss loses to a scrollable inside the page on the same axis.
- A non-package route underneath only animates out if its result type is compatible with the incoming route's (Flutter's own check).
- `fullscreenDialog: true` turns off the exit half, swipe gestures and predictive back for that route, matching Flutter's own routes.
