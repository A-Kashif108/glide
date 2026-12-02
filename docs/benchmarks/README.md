# Transition benchmarks

Milestone 1, exit criterion 8: frame times for every preset's push, pop and swipe-back on a deliberately heavy page (400 tiles with gradients and shadows).

## Running

Profile mode on a **real device** (simulators and emulators don't give meaningful frame times):

```sh
cd example/app
flutter drive --profile \
  --driver=test_driver/perf_driver.dart \
  --target=integration_test/transition_perf_test.dart \
  -d <device-id>
```

Each preset writes `example/app/build/transition_<preset>.json`. In each file, the numbers to record are `90th_percentile_frame_build_time_millis`, `99th_percentile_frame_build_time_millis`, `90th_percentile_frame_rasterizer_time_millis`, `99th_percentile_frame_rasterizer_time_millis` and `missed_frame_build_budget_count`.

## Baseline devices

| Device | Role |
|---|---|
| iPhone (120 Hz) | High end, 8.3 ms frame budget |
| Low-end Android | Still to be chosen (open question in IDEATION.md) |

## Results

_None recorded yet._
