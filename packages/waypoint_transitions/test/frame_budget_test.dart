import 'dart:ui' show FrameTiming;

import 'package:flutter_test/flutter_test.dart';
import 'package:waypoint_transitions/src/monitor.dart';

/// Frames starting [periodUs] apart, numbered from 1.
List<FrameTiming> frames(int count, int periodUs) => [
  for (int i = 0; i < count; i++)
    FrameTiming(
      vsyncStart: i * periodUs,
      buildStart: i * periodUs + 100,
      buildFinish: i * periodUs + 2000,
      rasterStart: i * periodUs + 2100,
      rasterFinish: i * periodUs + 5000,
      rasterFinishWallTime: i * periodUs + 5000,
      frameNumber: i + 1,
    ),
];

void main() {
  test('a 90 Hz panel held at 60 Hz gets a 60 Hz budget', () {
    expect(
      frameBudget(frames(30, 16667), 90),
      const Duration(microseconds: 16667),
    );
  });

  test('a 120 Hz display gets 8.3ms', () {
    expect(
      frameBudget(frames(30, 8333), 120),
      const Duration(microseconds: 8333),
    );
  });

  test('skipped vsyncs do not stretch the budget', () {
    final List<FrameTiming> timings = frames(30, 16667)
      ..removeWhere((t) => t.frameNumber.isEven);
    // No consecutive frames left: fall back to the reported rate.
    expect(frameBudget(timings, 60), const Duration(microseconds: 16667));
  });

  test('jitter and the odd dropped vsync do not move it', () {
    final List<FrameTiming> timings = [
      for (final (int i, int start) in const [
        (1, 0), (2, 16600), (3, 33400), (4, 50000), (5, 83400), // dropped one
        (6, 100000), (7, 116700), (8, 133250), (9, 150000),
      ])
        FrameTiming(
          vsyncStart: start,
          buildStart: start + 100,
          buildFinish: start + 2000,
          rasterStart: start + 2100,
          rasterFinish: start + 5000,
          rasterFinishWallTime: start + 5000,
          frameNumber: i,
        ),
    ];
    expect(
      frameBudget(timings, 90).inMicroseconds,
      inInclusiveRange(16500, 16800),
    );
  });

  test('too few frames: the reported rate', () {
    expect(
      frameBudget(frames(3, 16667), 90),
      const Duration(microseconds: 11111),
    );
  });
}
