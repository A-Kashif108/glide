import 'package:flutter/animation.dart';
import 'package:flutter/scheduler.dart';

import 'route_transition.dart';

/// An animation controller for a route that keeps a slow start out of the
/// animation's clock.
///
/// A route usually starts animating while a frame is being built, and the
/// new page is then built (and first painted) in that same frame. A ticker
/// started mid-frame counts from that frame's time, so on a heavy page its
/// first callback can already read several frame periods: the page appears
/// part-way in. When one of a run's first two steps is longer than two
/// frame periods, and that much time really passed (wall time, so a test's
/// fake clock jumping ahead doesn't count), this controller takes the
/// excess out of the clock: the motion starts from the beginning, one
/// frame period at a time. Internal.
class CatchUpAnimationController extends AnimationController {
  /// Creates the controller; [vsync] is usually the navigator.
  CatchUpAnimationController({
    required TickerProvider vsync,
    Duration? duration,
    Duration? reverseDuration,
    String? debugLabel,
  }) : this._(_CatchUpClock(), vsync, duration, reverseDuration, debugLabel);

  CatchUpAnimationController._(
    this._clock,
    TickerProvider vsync,
    Duration? duration,
    Duration? reverseDuration,
    String? debugLabel,
  ) : super(
        vsync: _CatchUpTickerProvider(vsync, _clock),
        duration: duration,
        reverseDuration: reverseDuration,
        debugLabel: debugLabel,
      );

  final _CatchUpClock _clock;

  @override
  TickerFuture forward({double? from}) {
    _clock.start();
    return super.forward(from: from);
  }

  @override
  TickerFuture reverse({double? from}) {
    _clock.start();
    return super.reverse(from: from);
  }

  @override
  TickerFuture animateTo(
    double target, {
    Duration? duration,
    Curve curve = Curves.linear,
  }) {
    _clock.start();
    return super.animateTo(target, duration: duration, curve: curve);
  }

  @override
  TickerFuture animateBack(
    double target, {
    Duration? duration,
    Curve curve = Curves.linear,
  }) {
    _clock.start();
    return super.animateBack(target, duration: duration, curve: curve);
  }

  @override
  TickerFuture animateWith(Simulation simulation) {
    _clock.start();
    return super.animateWith(simulation);
  }

  @override
  TickerFuture fling({
    double velocity = 1.0,
    SpringDescription? springDescription,
    AnimationBehavior? animationBehavior,
  }) {
    _clock.start();
    return super.fling(
      velocity: velocity,
      springDescription: springDescription,
      animationBehavior: animationBehavior,
    );
  }
}

/// The clock correction for one controller's runs.
class _CatchUpClock {
  Duration _shift = Duration.zero;
  Duration _previous = Duration.zero;
  int _steps = 2; // nothing to correct until a run starts
  final Stopwatch _wall = Stopwatch();

  /// A run is starting: its first two steps are checked.
  void start() {
    _shift = Duration.zero;
    _previous = Duration.zero;
    _steps = 0;
    _wall
      ..reset()
      ..start();
  }

  Duration adjust(Duration elapsed) {
    if (elapsed < _previous) start(); // a run we didn't see start
    if (_steps < 2) {
      _steps++;
      final Duration step = elapsed - _previous;
      final Duration wall = _wall.elapsed;
      _wall
        ..reset()
        ..start();
      final Duration period = _framePeriod();
      // A real stall: the clock jumped more than two frames, and about as
      // much time really passed. A test's fake clock jumps far further
      // than the little wall time its frame took, even on a slow machine.
      if (RouteTransition.skipSlowFirstFrame &&
          step > period * 2 &&
          wall > period * 1.5 &&
          wall * 2 >= step) {
        _shift += step - period;
      }
    }
    _previous = elapsed;
    return elapsed - _shift;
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

class _CatchUpTickerProvider implements TickerProvider {
  _CatchUpTickerProvider(this.vsync, this.clock);

  final TickerProvider vsync;
  final _CatchUpClock clock;

  @override
  Ticker createTicker(TickerCallback onTick) =>
      vsync.createTicker((Duration elapsed) => onTick(clock.adjust(elapsed)));
}
