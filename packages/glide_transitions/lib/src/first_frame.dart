import 'package:flutter/scheduler.dart';

import 'route_transition.dart';

/// A ticker provider for a route's animation controller that keeps a slow
/// first frame from eating into the animation.
///
/// When a route starts animating, its first frame usually builds the
/// whole new page, at progress 0. On a heavy page that frame can take
/// several frame periods. A ticker measures time from its first frame, so
/// the next frame would jump ahead by the whole stall: the page appears
/// already part-way in. When that first frame really took longer than
/// one and a half frame periods (wall time), this provider takes the stall
/// out of the clock, so the motion starts from the beginning, one frame
/// period at a time. Internal.
class FirstFrameCatchUp implements TickerProvider {
  /// Wraps [vsync], usually the navigator.
  FirstFrameCatchUp(this.vsync);

  /// The real ticker provider.
  final TickerProvider vsync;

  @override
  Ticker createTicker(TickerCallback onTick) {
    Duration shift = Duration.zero;
    int ticks = 0;
    // How long the run's first frame really took to build, lay out and
    // paint: wall time, so a test's fake clock jumping ahead isn't a stall.
    final Stopwatch firstFrame = Stopwatch();
    return vsync.createTicker((Duration elapsed) {
      if (elapsed == Duration.zero) {
        // A new run (a ticker starts its clock at its first frame).
        shift = Duration.zero;
        ticks = 0;
        firstFrame
          ..reset()
          ..start();
        SchedulerBinding.instance.addPostFrameCallback(
          (_) => firstFrame.stop(),
        );
      }
      ticks++;
      if (ticks == 2 && RouteTransition.skipSlowFirstFrame) {
        final Duration period = _framePeriod();
        if (firstFrame.elapsed > period * 1.5 && elapsed > period) {
          shift = elapsed - period;
        }
      }
      onTick(elapsed - shift);
    });
  }

  static Duration _framePeriod() {
    final double hz =
        SchedulerBinding
            .instance
            .platformDispatcher
            .implicitView
            ?.display
            .refreshRate ??
        60;
    return Duration(microseconds: (1e6 / (hz > 0 ? hz : 60)).round());
  }
}
