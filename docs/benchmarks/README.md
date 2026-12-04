# Transition benchmarks

Milestone 1, exit criterion 8: frame times for every preset's push, pop and swipe-back on a deliberately heavy page (400 tiles with gradients and shadows).

## Running

Profile mode on a **real device** (simulators and emulators don't give meaningful frame times). `--no-dds` is required: without it the harness can't connect to the VM service and every test fails.

```sh
cd example/app
flutter drive --profile \
  --driver=test_driver/perf_driver.dart \
  --target=integration_test/transition_perf_test.dart \
  --no-dds \
  -d <device-id>
```

Each preset writes `example/app/build/transition_<preset>.json`. In each file, the numbers to record are `90th_percentile_frame_build_time_millis`, `99th_percentile_frame_build_time_millis`, `90th_percentile_frame_rasterizer_time_millis`, `99th_percentile_frame_rasterizer_time_millis` and `missed_frame_build_budget_count`.

## Baseline devices

| Device | Role |
|---|---|
| iPhone (120 Hz) | High end, 8.3 ms frame budget |
| moto g06 power (Android 15, 60 Hz) | Low end, 16.7 ms frame budget. Its panel supports 90 Hz and Flutter reports 90, but the system holds it at 60; `NavigationMonitor` measures the real period from vsync times. |

## Router comparison (M5), 2026-12-04

`benchmark/compare_app` holds the same 500 routes (`/r<k>/:id`) and the same page on **glide_router**, **go_router 17.2.3** and **auto_route 11.1.0** (11.2 needs a newer Flutter than 3.35). One profile build runs each router three times, in a rotating order. glide_router's routes are split across 50 modules.

All three sit on Flutter's Navigator and Pages API, so the expectation was that they would come out close. They did.

How each number is measured:

- **Setup:** constructing the router with its 500 routes.
- **Start:** from `runApp` until the home page has been built.
- **Push, pop, link:** from the call until the frame in which the page is built (or the old one disposed). These run with no animation, so they time the router's own work plus building the page. Each is the median of the three runs' p50s.
  - On a **heavy** page (a list of cards), building the page dominates.
  - On a **light** page (one text), the router's work and the wait for the next frame dominate.
- **Link:** opening `/r<k>/<id>`, which replaces the stack with home and the page on top. That is glide_router's `openLink`, go_router's `go` and auto_route's `navigatePath` with prefix matches.
- **Animated build/raster p90:** frames while pushing and popping with each router's default transition. These are not the same transitions (glide_router's adaptive preset; Material's for the others), so read them as "no router adds frame cost", not as a contest.

Times in ms.

| Phone | Router | Setup | Start | Push (heavy) | Push (light) | Pop (light) | Link (light) | Animated build p90 | Animated raster p90 |
|---|---|---|---|---|---|---|---|---|---|
| iPhone 16 Pro (120 Hz) | glide_router | 3.8 | 3.6 | 10.2 | 5.3 | 3.8 | 4.5 | 0.6 | 0.8 |
| | go_router | 4.3 | 3.4 | 17.5 | 5.2 | 3.7 | 4.5 | 0.5 | 0.7 |
| | auto_route | 2.3 | 12.2 | 10.8 | 5.2 | 3.8 | 4.5 | 0.5 | 0.7 |
| moto g06 power (60 Hz) | glide_router | 14.5 | 10.9 | 52.2 | 24.3 | 19.5 | 21.8 | 4.4 | 5.8 |
| | go_router | 19.8 | 11.1 | 53.1 | 25.2 | 18.9 | 21.8 | 3.8 | 4.8 |
| | auto_route | 7.3 | 29.2 | 56.0 | 24.6 | 19.2 | 21.7 | 3.7 | 4.7 |

**Result: no measurable difference in navigation speed.**

- On light pages, a push, pop or link takes the same time with every router on each phone, within 1 ms. Most of that time is waiting for the next frame.
- The heavy-page push is the time to build the page. On the iPhone its p50 lands on either the first or the second frame (10 or 17 ms), whichever router does the push.
- The one difference is at start: auto_route's first page takes longer to appear (12 and 29 ms against 3–11 ms). glide_router's setup, with 50 modules and 500 routes, is 4 ms on the iPhone and 15 ms on the Moto.

The case for glide_router is its features (typed results, modules, flows, transitions, gestures), not raw speed. The router costs no more than the others.

Raw lines: rerun the app (see its README).

### Smooth start (same app, 2026-12-04)

How far the transition had got on its first moving frame, in ms of the transition. One frame period (16.7 ms on the Moto, 8.3 ms on the iPhone) means the motion started smoothly; more means the page's build was counted as animation time, so it appeared part-way in. Pushes onto the heavy page; median p50 / p90 of three runs. "Same transition" runs glide_transitions' adaptive preset on all three routers, so go_router and auto_route get the fix too; "without the fix" sets `RouteTransition.skipSlowFirstFrame = false`.

| Phone | Router | Its default transition | Same transition | Same, without the fix |
|---|---|---|---|---|
| moto g06 power | glide_router | **11 / 11** | 11 / 11 | 50 / 67 |
| | go_router | 50 / 67 | 11 / 11 | 50 / 67 |
| | auto_route | 50 / 67 | 11 / 11 | 50 / 67 |
| iPhone 16 Pro | glide_router | **8 / 8** | 8 / 8 | 8 / 25 |
| | go_router | 8 / 25 | 8 / 8 | 17 / 25 |
| | auto_route | 25 / 25 | 8 / 8 | 17 / 25 |

Pages pushed through the Pages API start their animation in the middle of a frame. The ticker then counts from that frame, and the page is built in that same frame (about 40 ms on the Moto), so without the fix the first moving frame is already 50 ms in. The Moto's first step reads 11 ms rather than 16.7 because the fix takes its frame period from the refresh rate the phone reports (90 Hz), not the 60 Hz it actually runs at.

### Building the page while the finger is down (glide_router, 2026-12-04)

`NavLink` / `nav.prefetch` push the route held: built and laid out offstage on pointer-down, started on the tap. Measured by pushing the heavy page with glide_router's transition plainly, then prefetched 100 ms before the push (a touch-down's head start), ten pushes each, three runs. Times in ms, moto g06 power.

| Run | Tap to first motion, plain | ... prefetched | Slowest build in the push, plain | ... prefetched |
|---|---|---|---|---|
| 1 | 41 | **23** | 28 | **4** |
| 2 | 65 | **34** | 46 | **8** |
| 3 | 66 | **29** | 44 | **6** |

iPhone 16 Pro (120 Hz), same method:

| Run | Tap to first motion, plain | ... prefetched | Slowest build in the push, plain | ... prefetched |
|---|---|---|---|---|
| 1 | 29 | **17** | 8.5 | **2.9** |
| 2 | 30 | **17** | 8.9 | **2.9** |
| 3 | 30 | **17** | 8.9 | **2.8** |

On the iPhone the plain push's build (about 9 ms) already fits in about one frame, and prefetching takes the motion from the fourth frame after the tap to the second. On the Moto it removes a 30–45 ms build stall.

The page's build moves out of the push into the press; the push itself only paints. How much head start a real tap gives depends on the user; `NavLink` uses whatever it gets, and still works (as a plain push) with none.

### Deep stacks (same app, 2026-12-04)

The pages underneath are the same heavy, non-const page as the one pushed (go_router builds each page from its path parameters, so its builders can't be const). For stacks of 1, 5 and 10 pages, ten pushes and pops of one more page were timed. "Rebuilds" counts how often the pages underneath were built again per push and pop. Medians of three runs; times in ms.

| Phone | Router | Depth | Push | Pop | Push frame build p50 | Rebuilds of pages underneath |
|---|---|---|---|---|---|---|
| moto g06 power | glide_router | 1 / 5 / 10 | 48 / 53 / 53 | 22 / 25 / 27 | 2.8 / 3.0 / 3.4 | 0 / 0 / 0 |
| | go_router | 1 / 5 / 10 | 58 / 63 / **81** | 28 / 45 / **62** | 6.8 / 21.9 / **33.2** | 2 / 10 / **20** |
| | auto_route | 1 / 5 / 10 | 55 / 53 / 56 | 25 / 25 / 25 | 3.0 / 3.6 / 3.3 | 0 / 0 / 0 |
| iPhone 16 Pro | glide_router | 1 / 5 / 10 | 18 / 18 / 19 | 7 / 8 / 7 | 1.6 / 1.5 / 1.7 | — |
| | go_router | 1 / 5 / 10 | 18 / 24 / **24** | 8 / 17 / **26** | 2.6 / 8.2 / **14.8** | 0 / 8 / **18** |
| | auto_route | 1 / 5 / 10 | 11 / 18 / 18 | 8 / 8 / 7 | 1.4 / 1.4 / 1.5 | — |

go_router calls every page's builder on each navigation (it rebuilds its `Page` list), so each screen in the stack is built again; Flutter closed this as working as intended (flutter/flutter #144511). glide_router keeps each route's page, and so does auto_route: their cost doesn't grow with depth. (—: the iPhone run's rebuild count had a bug, since fixed, that made these two read negative. The Moto run used the fixed count; their flat build times on the iPhone show the same.)

## Results

### moto g06 power, 2026-12-02 (commit `bbdfb55`)

Each preset: 3 rounds of (push → programmatic pop, push → finger swipe-back), all onto the heavy page. Times in ms; budget 16.7 ms.

| Preset | Frames | Build p90 | Build p99 | Raster p90 | Raster p99 | Missed (build) | Missed (raster) |
|---|---|---|---|---|---|---|---|
| cube | 393 | 1.8 | 21.4 | 6.9 | 11.8 | 6 | 0 |
| fade | 256 | 0.9 | 12.3 | 4.8 | 7.1 | 1 | 0 |
| fadeScale | 266 | 2.1 | 20.9 | 7.1 | 9.7 | 6 | 0 |
| fadeThrough | 277 | 2.0 | 20.0 | 6.8 | 10.1 | 6 | 0 |
| modal | 353 | 1.6 | 22.6 | 4.7 | 5.5 | 6 | 0 |
| parallax | 346 | 1.0 | 12.9 | 4.4 | 5.8 | 0 | 0 |
| scale | 269 | 1.5 | 12.5 | 8.1 | 9.8 | 0 | 0 |
| sharedX | 252 | 2.0 | 22.9 | 5.0 | 5.8 | 6 | 0 |
| sharedY | 255 | 1.9 | 21.0 | 5.0 | 5.8 | 6 | 0 |
| sharedZ | 261 | 2.2 | 20.2 | 6.9 | 11.1 | 6 | 0 |
| slide | 268 | 0.9 | 12.5 | 4.5 | 5.5 | 0 | 0 |
| slideUp | 260 | 1.0 | 12.5 | 4.4 | 5.4 | 0 | 0 |
| staggered | 256 | 2.1 | 20.7 | 5.4 | 7.8 | 6 | 0 |
| zoom | 257 | 2.2 | 20.7 | 7.6 | 13.1 | 6 | 0 |

**Reading it:**
- **During the animation every frame is well inside budget.** Build p90 is at most 2.2 ms and raster p90 at most 8.1 ms. No frame missed the raster budget.
- **All the missed frames are the first frame of a push.** That is the frame that builds the 400-tile destination page, at 17–27 ms, which is at most one per push (6 pushes per preset). The transition itself doesn't cause them. Some presets kept that frame just under budget (around 12–13 ms) and others went over; the run doesn't explain why. Possible causes are noise or CPU frequency, so read the 0-vs-6 split with caution.
- **Worth trying later:** spreading that first-frame build cost, for example by building the page one frame before the animation starts. This is a page-build problem rather than a transition one.

### iPhone 16 Pro (iOS 27, 120 Hz), 2026-12-03

`flutter drive` can't drive iOS 27 with Flutter 3.35, so this run uses `lib/benchmark_main.dart`: the app drives itself (router pushes and pops, synthetic finger swipes at 120 Hz) and collects the engine's frame timings, with no test harness. Same scenarios as the Moto run: each preset, 3 rounds of (push → programmatic pop, push → finger swipe-back) onto the heavy page. Times in ms; budget 8.3 ms.

```sh
cd example/app
flutter build ios --profile -t lib/benchmark_main.dart   # --dart-define=BENCH_ONLY=sheet,blob for a subset
xcrun devicectl device install app --device <id> build/ios/iphoneos/Runner.app
xcrun devicectl device process launch --device <id> --terminate-existing dev.example.exampleApp
# when it's done (about 5 minutes):
xcrun devicectl device copy from --device <id> --domain-type appDataContainer \
  --domain-identifier dev.example.exampleApp --source tmp/bench.log --destination bench.log
```

| Preset | Frames | Build p90 | Build p99 | Raster p90 | Raster p99 | Missed (build) | Missed (raster) |
|---|---|---|---|---|---|---|---|
| fade | 516 | 1.1 | 7.8 | 2.8 | 8.8 | 5 | 11 |
| slide | 520 | 1.0 | 7.1 | 1.7 | 6.2 | 5 | 0 |
| slideUp | 517 | 1.0 | 8.7 | 1.5 | 4.5 | 6 | 3 |
| parallax | 640 | 1.1 | 4.6 | 2.1 | 6.5 | 5 | 4 |
| scale | 517 | 1.1 | 8.0 | 3.6 | 5.4 | 5 | 0 |
| zoom | 519 | 1.4 | 8.6 | 2.6 | 5.0 | 6 | 0 |
| fadeThrough | 520 | 0.9 | 8.5 | 2.4 | 5.7 | 6 | 1 |
| sharedX | 517 | 1.0 | 8.8 | 1.2 | 2.4 | 6 | 0 |
| sharedY | 518 | 0.9 | 8.2 | 1.2 | 2.6 | 3 | 0 |
| sharedZ | 519 | 1.0 | 8.2 | 2.5 | 6.9 | 5 | 3 |
| modal | 580 | 1.0 | 9.0 | 1.2 | 1.9 | 6 | 0 |
| fadeScale | 518 | 1.3 | 8.8 | 2.7 | 6.0 | 6 | 0 |
| staggered | 520 | 1.0 | 6.1 | 1.2 | 1.8 | 3 | 0 |
| cube | 761 | 1.0 | 4.1 | 1.4 | 2.5 | 4 | 0 |
| sheet (stacked, over the heavy grid; closed by code and by dragging the grid down) | 1055 | 1.0 | 4.6 | 2.4 | 7.5 | 1 | 8 |
| blob (home tile → Profile, through go_router) | 868 | 1.5 | 4.0 | 1.5 | 4.5 | 1 | 1 |

**Reading it:**
- **During the animation every frame fits a 120 Hz budget.** Build p90 is at most 1.5 ms and raster p90 at most 3.6 ms.
- **The missed build frames are again the first frame of a push,** building the 400-tile page at 10–11 ms: just over the 8.3 ms budget at 120 Hz (the Moto took 17–27 ms for the same frame at 60 Hz). Same open item as on the Moto.
- **Raster misses come from first times.** fade ran first and holds the run's worst raster frame (43 ms), which is one-time GPU setup. In the sheet scenario, the misses are all in the first open, the first close and the first drag-close; every later sheet transition had none (the per-transition `[nav] frames` lines show it). The blob's 15 misses in an earlier run were caused by the benchmark leaving stacked sheets underneath; on its own it misses 1 frame in 868.
- **The sheet's drag-to-dismiss hand-over works on the device:** the drag starts on the heavy grid, which is at its top, and the sheet closes (`pop ... by swipe` in the log).

**iOS 27 needs the UIScene lifecycle.** Without a scene manifest in `Info.plist`, iOS 27 stops the app at launch (`_UIApplicationEvaluateRuntimeIssueForNoSceneLifecycleAdoption`, SIGTRAP). That is probably what kept `flutter drive` waiting earlier (not retried since). The example app now declares Flutter's `FlutterSceneDelegate` in its scene manifest.

### Router check (M2), moto g06 power, 2026-12-03

The benchmark now drives the glide router (`DemoRoute`, `ProfileRoute` with an origin). To check the router adds no cost, the same subset (`BENCH_ONLY=slide,blob`) ran on the same phone, minutes apart, on the M1 go_router build and on the M2 router build:

| Scenario | Build | Raster p90 | Raster p99 | Build p90 |
|---|---|---|---|---|
| slide | M1, go_router | 12.4 | 18.4 | 3.4 |
| slide | M2, glide router | 13.1 | 19.7 | 3.0 |
| blob | M1, go_router | 8.9 | 15.6 | 4.4 |
| blob | M2, glide router | 9.0 | 16.1 | 3.8 |

Within run-to-run noise: no router cost. Both are well above the 2026-12-02 `flutter drive` numbers for the same presets, so the difference comes from the measuring method (in-app synthetic swipes vs flutter_driver) or the phone's state that day, not the code. Compare runs only within one method and one session. (These two runs also used the reported 90 Hz for the budget; `benchmark_main.dart` now measures the real 60 Hz period, as `NavigationMonitor` does.)

### Shared element flight cost, iPhone 16 Pro, 2026-12-03

`BENCH_ONLY=flight,noflight`: the same page pushed from home six times and popped, with a fade, once with its header a shared element matching home's first activity card (so the card flies) and once without. Times in ms; budget 8.3 ms.

| Scenario | Frames | Build p90 | Build p99 | Raster p90 | Raster p99 | Missed (build) | Missed (raster) |
|---|---|---|---|---|---|---|---|
| flight | 459 | 1.1 | 3.2 | 1.2 | 7.5 | 0 | 3 |
| noflight | 456 | 0.8 | 3.0 | 0.9 | 1.3 | 0 | 0 |

All three missed frames are in the first two flights (one-time setup of the flight's layers); flights 3 to 6 missed none, at about 1 ms raster, like the page without a flight.

### Expressive presets (M4), iPhone 16 Pro, 2026-12-04

Same method as the iPhone preset table (3 rounds of push → pop and push → swipe-back onto the heavy page). Times in ms; budget 8.3 ms. cube ran first, so its misses include one-time setup.

| Preset | Frames | Build p90 | Build p99 | Raster p90 | Raster p99 | Missed (build) | Missed (raster) |
|---|---|---|---|---|---|---|---|
| cube | 741 | 0.9 | 4.5 | 2.7 | 7.1 | 1 | 5 |
| flip | 813 | 0.9 | 3.5 | 2.1 | 5.7 | 2 | 2 |
| door | 748 | 0.9 | 4.8 | 1.8 | 3.4 | 1 | 0 |
| carousel | 814 | 0.9 | 4.2 | 3.8 | 8.5 | 4 | 9 |
| wipe | 695 | 0.9 | 2.6 | 1.2 | 2.1 | 2 | 0 |
| depth | 695 | 0.9 | 3.7 | 2.9 | 7.1 | 1 | 3 |
| parallax + blurScrim | 631 | 1.0 | 4.9 | 3.7 | 8.1 | 0 | 6 |

Carousel (two pages turned and scaled in 3D) and the blur (a full-page blur per frame, documented as expensive) cost the most; both stay mostly inside budget on this phone.

### Shader presets (M4, `glide_shaders`), iPhone 16 Pro, 2026-12-04

Same method; parallax and blurScrim ran first as a reference. Budget 8.3 ms.

| Preset | Frames | Build p90 | Build p99 | Raster p90 | Raster p99 | Missed (build) | Missed (raster) |
|---|---|---|---|---|---|---|---|
| parallax (reference) | 638 | 0.9 | 5.1 | 4.1 | 8.1 | 4 | 5 |
| parallax + blurScrim | 639 | 0.9 | 4.6 | 3.9 | 7.2 | 3 | 2 |
| dissolve | 872 | 1.0 | 2.7 | 4.1 | 6.3 | 2 | 2 |
| ripple | 994 | 1.1 | 2.3 | 2.2 | 3.0 | 1 | 0 |
| pixelate | 808 | 1.0 | 2.6 | 2.0 | 2.8 | 1 | 0 |
| glitch | 752 | 1.2 | 2.3 | 2.1 | 3.2 | 2 | 0 |
| pageCurl | 928 | 1.1 | 2.4 | 2.3 | 3.2 | 0 | 0 |

The shaders cost less than a blur. Only the filter changes each frame and the page's picture is reused, so build time stays at about 1 ms. The few missed builds are the first frame of a push, which builds the heavy page, as they are for every preset. Frames were also captured mid-transition on the phone (`lib/shader_check_main.dart`) to confirm each effect draws.

### M4 presets and flights, moto g06 power, 2026-12-04

Same method: expressive and shader presets with 3 rounds each onto the heavy page, then `flight` / `noflight`. Impeller on Vulkan; budget 16.7 ms (60 Hz measured; the phone reports 90). Times in ms.

| Scenario | Frames | Build p90 | Build p99 | Raster p90 | Raster p99 | Missed (build) | Missed (raster) |
|---|---|---|---|---|---|---|---|
| parallax (reference) | 341 | 2.7 | 22.1 | 11.4 | 18.4 | 6 | 6 |
| cube | 402 | 2.6 | 21.6 | 9.4 | 17.2 | 6 | 7 |
| flip | 429 | 5.5 | 37.0 | 8.5 | 15.2 | 9 | 3 |
| door | 406 | 5.9 | 35.5 | 9.0 | 10.9 | 7 | 0 |
| carousel | 435 | 5.7 | 37.3 | 13.5 | 21.6 | 7 | 15 |
| wipe | 381 | 5.5 | 36.1 | 8.3 | 10.1 | 6 | 0 |
| depth | 363 | 5.4 | 37.6 | 10.5 | 16.8 | 10 | 5 |
| parallax + blurScrim | 347 | 6.2 | 35.5 | 14.0 | 26.1 | 9 | 13 |
| dissolve | 467 | 5.5 | 35.7 | 10.0 | 15.7 | 6 | 3 |
| ripple | 521 | 5.3 | 22.1 | 9.2 | 14.1 | 6 | 1 |
| pixelate | 433 | 5.6 | 39.4 | 8.9 | 11.2 | 6 | 1 |
| glitch | 405 | 5.8 | 37.4 | 9.9 | 15.1 | 6 | 1 |
| pageCurl | 492 | 5.6 | 39.3 | 8.9 | 10.0 | 6 | 1 |
| flight | 235 | 6.6 | 15.6 | 7.2 | 15.3 | 1 | 2 |
| noflight | 235 | 4.7 | 15.3 | 5.6 | 7.8 | 0 | 0 |

The 6 or so missed builds in every preset row are the first frame of each of the 6 pushes, which builds the heavy page, the same for every preset. The shaders cost about what a plain parallax does. Carousel and the blur are the expensive ones on this phone, as on the iPhone, and miss frames while rastering: keep them for moments that should stand out. A shared-element flight adds about 1.5 ms of raster at p90; the missed frames are its first flight.

### Fluid showcase (blob + reacting elements), moto g06 power

`integration_test/fluid_perf_test.dart` opens and closes Send and Rewards three times each.

Findings that changed the code:
- **Full-screen fades cost a layer every frame.** The page-underneath dim and the incoming page's fade-in now paint a translucent colour instead.
- **The M3 emphasized curve finished the visible part of a reveal in about 180 ms** of a 600 ms transition, which read as a jump. Reveals now use a symmetric ease-in-out, so visible motion spans about 470 ms.
- **The first frame after a push leaked onto the page underneath** (the offstage measuring frame at full progress), so the page jumped to fully covered for one frame. Fixed and tested.

Still open:
- **The first frame after the tap builds the new page,** at 20–35 ms build time: one dropped frame.
- **The first open of a screen drops a few more raster frames (18–27 ms)** than later opens. This looks like one-time GPU setup, but it isn't confirmed.
