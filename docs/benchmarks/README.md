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
| moto g06 power (Android 15, 60 Hz) | Low end, 16.7 ms frame budget |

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

### iPhone (iOS 27)

Not run. The app installed, but `flutter drive` could not connect to it: the app sat on its launch screen and the VM service was never discovered. Likely cause: Flutter 3.35 tooling with iOS 27 (not yet confirmed).

### Fluid showcase (blob + reacting elements), moto g06 power

`integration_test/fluid_perf_test.dart` opens and closes Send and Rewards three times each.

Findings that changed the code:
- **Full-screen fades cost a layer every frame.** The page-underneath dim and the incoming page's fade-in now paint a translucent colour instead.
- **The M3 emphasized curve finished the visible part of a reveal in about 180 ms** of a 600 ms transition, which read as a jump. Reveals now use a symmetric ease-in-out, so visible motion spans about 470 ms.
- **The first frame after a push leaked onto the page underneath** (the offstage measuring frame at full progress), so the page jumped to fully covered for one frame. Fixed and tested.

Still open:
- **The first frame after the tap builds the new page,** at 20–35 ms build time: one dropped frame.
- **The first open of a screen drops a few more raster frames (18–27 ms)** than later opens. This looks like one-time GPU setup, but it isn't confirmed.
