# Research: how native and web navigation get their speed and feel

Collected 2026-12-04 to decide how glide can beat go_router and auto_route on overall performance and feel, not only raw speed. These are sources and findings, not decisions; the plan that follows from them is in `IDEATION.md` §11.

## What the measurements already say (`benchmark/compare_app`, both phones)

- All three routers navigate at the same speed on light pages: every router sits on Flutter's Navigator.
- **The dominant cost of a push is building the new page in its first frame.**
- **go_router rebuilds every page in the stack on every navigation**, because it rebuilds every `Page` (flutter/flutter #144511, closed as working as intended; #156551). On the iPhone, with 10 pages stacked, it did about 18 extra page builds per push and pop. A pop took 26 ms against 7 ms, and the push frame's build took 15 ms against 1.7 ms. glide and auto_route stay flat with depth.
- Code size: glide's packages are 110 KB and add 635 bytes per route. go_router is 76 KB plus 312 bytes per route, auto_route 85 KB plus 1,740 bytes per route (generated code).

## iOS (UIKit, SwiftUI)

- **Transitions that can always be interrupted** (iOS 18 zoom; from iOS 26 the standard push). A push can be swiped back mid-flight, and Back can be tapped repeatedly. An interrupted push completes its lifecycle and immediately becomes a pop, and input is never dropped. Flutter refuses the back swipe during an animation, ignores pointers on a popping route and cancels pointers on push. Sources: WWDC24 10145 and WWDC25 284 (developer.apple.com/videos/play/wwdc2024/10145, …/wwdc2025/284).
- **Swipe back from anywhere in the content** (iOS 26). It defers to competing gestures such as swipe actions and horizontal scrolls. Flutter's swipe is edge only. Source: WWDC25 284.
- **Springs that keep velocity across retargeting.** Apple describes springs by a perceptual duration plus bounce: 0 by default, about 0.15 brisk, about 0.3 bouncy. Overshoot is used only when a gesture had momentum. Sources: WWDC23 10158, WWDC18 803 "Designing Fluid Interfaces".
- **Animations run in the render server**, so a slow app frame doesn't stall them. Flutter can't do this; glide's slow-first-frame catch-up is the nearest we can get. Source: WWDC14 419; tech talk 10855.
- **Hitch-time ratio** in ms of hitches per second: under 5 is good, 5–10 should be investigated, over 10 is bad. Source: tech talk 10855.
- **Preparing ahead in idle time.** Cell prefetching uses spare frame time and gives "up to twice the time to prepare each cell". `prepareForDisplay` decodes images off the main thread, and `loadViewIfNeeded` loads a view early. Source: WWDC21 10252.
- **Sheets.** Detents; scroll-to-resize handoff at the scroll edge; non-dimmed detents for non-modal sheets; `animateChanges` for programmatic detent changes; sizing that stops the sheet resizing too often; sheets zoom out of their source button (iOS 26). Sources: WWDC21 10063, WWDC25 284.

## Android (Jetpack Navigation 3, Compose)

- **Nav3 (stable since November 2025): the app owns the back stack** as a list of serializable keys. Entry decorators scope saved state, a ViewModel store and results to each entry. Source: android-developers.googleblog.com/2025/05/announcing-jetpack-navigation-3-for-compose.html.
- **Lifecycle capping during transitions.** An entry is only RESUMED once its transition settles. It is capped at STARTED while animating or covered, and at CREATED while animating out, so screen work stays out of transition frames. Source: developer.android.com/guide/navigation/navigation-3/basics.
- **Off-screen destinations release their UI but keep state.** Fragments destroy their view after the exit animation and keep state, and NavDisplay shows only the top entry. Flutter keeps every covered route built (`maintainState`). Sources: developer.android.com/guide/fragments/lifecycle; api.flutter.dev OverlayEntry.maintainState.
- **Pausable composition.** Compose can build UI across several frames, pausing "when the start of the next frame is near", and the result is applied only when complete. It is used for lazy-list prefetch, not for navigation. Flutter has no equivalent. Source: developer.android.com/reference/kotlin/androidx/compose/runtime/PausableComposition.
- **Predictive back.** The event carries progress, touch position, edge (`EDGE_NONE` when it comes from a long-pressed 3-button Back), and frame time. Android 16 enables it by default. Material's in-app spec for pages: the exit page scales 100→90%, the entering page 110→100%, with a fade-through at 35% and curve (.1,.1,0,1). For shared-element surfaces: scale to 90% with a maximum shift of (w/20−8) dp. Sources: developer.android.com/design/ui/mobile/guides/patterns/predictive-back; material-components-android PredictiveBack.md. Open Flutter issues: #153577 (the post-commit animation can't be matched, and input is blocked about 700 ms), #152323, #184653.
- **Material 3 Expressive springs** (stiffness/damping). Spatial springs may overshoot; effects springs never do.

  | Scheme | Default | Fast | Slow |
  |---|---|---|---|
  | Expressive, spatial | 380/0.8 | 800/0.6 | 200/0.8 |
  | Standard, spatial | 700/0.9 | 1400/0.9 | 300/0.9 |
  | Effects (both schemes) | 1600/1.0 | 3800/1.0 | 800/1.0 |

  Source: developer.android.com/reference/kotlin/androidx/compose/material3/MotionScheme.
- **Measuring jank.** JankStats tags frames with app state and counts a frame as jank above twice the budget. Macrobenchmark reports frame overrun at P50 to P99. Source: developer.android.com/topic/performance/jankstats.

## Web and React Native

- **Speculation Rules.** The `conservative` level prerenders on pointer or touch down. Ray-Ban cut mobile LCP 43% (4.69 → 2.66 s). Shopify prefetches on pointer-down only, because prerendering runs analytics early, and saves about 180 ms on mobile. Sources: developer.chrome.com/docs/web-platform/prerender-pages; web.dev/case-studies/rayban-speculation-rules; performance.shopify.com/blogs/blog/speculation-rules-at-shopify.
- **Next.js and Remix** prefetch on viewport or intent (hover, focus). Their docs warn that prefetch runs side effects early. Sources: nextjs.org/docs/app/guides/prefetching; remix.run/docs/en/v1/components/link.
- **React Navigation 7 `preload`** renders a screen off-screen before it is opened, and Expo Router `<Link prefetch>` does the same. Expensify hit stale preloaded screens after logout. Sources: reactnavigation.org/blog/2024/11/06/react-navigation-7.0; github.com/Expensify/App/pull/66890.
- **react-freeze** stops hidden screens re-rendering but keeps their state; the top two screens are never frozen, so swipe-back still works. Source: github.com/software-mansion/react-freeze.
- **View Transitions (cross-document)** take a snapshot of the old page, render the new one, then animate between them; they are meant to be paired with prerender. Source: developer.chrome.com/docs/web-platform/view-transitions/cross-document.

## Papers

| Paper | Finding | Relevance |
|---|---|---|
| MAPP, Wang et al., IWQoS 2025 (par.nsf.gov/biblio/10598216) | Predicts the next views and builds them ahead: response time −59.84%, 92.55% hit rate within the top 3 | Building the likely next route ahead of time |
| PALOMA, Zhao et al., ICSE 2018 (arxiv.org/abs/1810.08862) | Prefetching an app's HTTP requests saves several hundred ms per request | Route data loaders started on intent |
| APPx, Choi et al., CoNEXT 2018 | Prefetching cut median perceived latency by up to 64% | Same |
| Zhao et al., ASE 2018 (arxiv.org/abs/1810.08861) | Stale prefetched data breaks behaviour | Loaders need a freshness policy |
| PredicTaps, Nishida et al., PACM HCI 2023 (arxiv.org/abs/2408.02525) | Deciding single or double tap at touch-down cuts tap latency from 150–500 ms to 17.6 ms | Don't wait for a double-tap timeout (flutter/flutter #106170) |
| Huhtala et al., CHI 2010 | "Bringing up the next image earlier dominates the perception of a fast transition" | Start motion and show content early |
| Liu, Claypool et al., CHI 2023 (doi.org/10.1145/3544548.3580665) | The worst 5% of frame rates predicts experience best; the average predicts it poorly | Monitor metric: worst-5% frame rate |
| Miller 1968; Card et al. 1991 (nngroup.com/articles/response-times-3-important-limits) | 0.1 s feels instantaneous | 100 ms budget from tap to first motion |
