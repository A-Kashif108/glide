## 0.1.2

* A slow start is only taken out of a transition's clock when about as much real time passed as the clock jumped. On a busy machine, a widget test's `pump(duration)` right after a push could otherwise see the transition held at its start.

## 0.1.1

* `RouteCovered`: marks the routes below as covered (their pages read `RouteActivity.covered`, and back and predictive back pass them by) independently of their tickers, for containers that show more than the selected page, such as a swipeable tab bar mid-drag.

## 0.1.0

First release.

* `RouteTransition`: one definition for the incoming page and the page it covers, driven by time, a spring, a finger or Android predictive back. Compose with `+`, `interval`, `withTiming`, `withSpring`, `withGestures`; reduced motion falls back to a cross-fade.
* Presets (`RouteTransitions`): Material 3 patterns (`adaptive`, `fadeForwards`, `lateral`, `fadeThrough`, `sharedAxis`), platform styles (`parallax`, `zoom`, `slide`, `modal`), reveals that grow out of the tapped widget (`containerTransform`, `blob`, `morph`, `circularReveal`, `liquidSwipe`, `drip`, `liquidFill`, `shapeReveal`) and expressive ones (`cube`, `flip`, `door`, `carousel`, `wipe`, `depth`, `blurScrim`).
* Routes for any Navigator: `TransitionPageRoute` (`Navigator.push`) and `TransitionPage` (Pages API, go_router's `pageBuilder`).
* Presentations: sheets (stacked, drag to dismiss with scroll hand-over), dialogs, side panels, popovers and covers, all routes with typed results.
* `BackGesture`: edge swipe, full-page swipe, drag to dismiss; predictive back routed to the right navigator, never to a page under a sheet or dialog.
* Navigation never blocks input: a back gesture can catch a page mid-push; the page underneath takes taps as soon as a back gesture is let go.
* A slow first frame doesn't jump the transition ahead (`RouteTransition.skipSlowFirstFrame`).
* `SharedElement`: flights across nested navigators, morphing size, radius and colour, driven by gestures too.
* `TransitionReaction`: the page underneath reacts to what covers it.
* `RouteActivity`: whether a page is entering, active, covered or leaving.
* `NavigationMonitor`: navigation events, pop causes, transition timing and per-transition frame reports.
