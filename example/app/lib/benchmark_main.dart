// Frame-time benchmark that runs inside the app, with no test harness.
//
// The same scenarios as integration_test/transition_perf_test.dart, for
// devices `flutter drive` can't attach to (iOS 27 with Flutter 3.35). The
// app drives itself (router pushes and pops, synthetic finger swipes),
// collects the engine's frame timings, and prints one `BENCH {json}` line
// per scenario. NavigationMonitor's own per-transition frame reports print
// alongside, as `[nav]` lines.
//
//   flutter build ios --profile -t lib/benchmark_main.dart
//   xcrun devicectl device install app --device <id> build/ios/iphoneos/Runner.app
//   xcrun devicectl device process launch --device <id> --console \
//     --terminate-existing <bundle id>
//
// See docs/benchmarks/README.md.

import 'dart:async';
import 'dart:convert';
import 'dart:io' show Directory, File, FileMode, stderr;
import 'dart:math' as math;
import 'dart:ui' show FramePhase;

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:glide_router/glide_router.dart';
import 'package:glide_shaders/glide_shaders.dart';
import 'package:profile_api/profile_api.dart';

import 'gallery/catalog.dart';
import 'gallery/demo_options.dart';
import 'heavy/heavy_screen.dart';
import 'main.dart';
import 'routes.dart';

const int rounds = 3;

/// Comma-separated scenario names to run, from
/// `--dart-define=BENCH_ONLY=sheet,blob`. Empty runs them all.
const String _only = String.fromEnvironment('BENCH_ONLY');

bool _wanted(String name) => _only.isEmpty || _only.split(',').contains(name);

void main() {
  // stderr, not print: on iOS, `devicectl --console` sees the process's
  // standard streams but not the system log, where print goes.
  NavigationMonitor.logToConsole(printer: _out);
  // Shader transitions fade until their shaders have loaded.
  unawaited(ShaderTransitions.load());
  _log({'event': 'launched'});
  _writeFile();
  runApp(ExampleApp(nav: _nav));
  SchedulerBinding.instance.addPostFrameCallback((_) {
    // Let the first screen settle before measuring anything.
    Timer(const Duration(seconds: 2), () => unawaited(_run()));
  });
}

final List<FrameTiming> _timings = [];
final NavController _nav = createNav();

Future<void> _run() async {
  SchedulerBinding.instance.addTimingsCallback(_timings.addAll);
  final NavigatorState root = _rootNavigator();
  final Size size = root.context.size!;

  _log({
    'event': 'start',
    'refreshRate': _refreshRate(),
    'size': '${size.width.round()}x${size.height.round()}',
  });

  for (final CatalogEntry entry in catalog) {
    if (!_wanted(entry.id)) continue;
    final DemoRoute demo = DemoRoute(
      DemoOptions(
        preset: entry.id,
        heavy: true,
        gesture: GestureChoice.anywhere,
      ),
    );
    await _scenario(entry.id, () async {
      for (int i = 0; i < rounds; i++) {
        unawaited(_nav.push(demo));
        await _wait(1200);
        _nav.pop();
        await _wait(1000);
        unawaited(_nav.push(demo));
        await _wait(1200);
        await _swipe(
          Offset(size.width * 0.2, size.height / 2),
          Offset(size.width * 0.9, size.height / 2),
          const Duration(milliseconds: 400),
        );
        await _wait(1000);
      }
    });
  }

  // A stacked sheet over the heavy page's worth of content, dismissed by
  // code and by dragging it down.
  if (_wanted('sheet')) {
    await _scenario('sheet', () async {
      for (int i = 0; i < rounds; i++) {
        for (final bool drag in [false, true]) {
          unawaited(
            root.push(
              TransitionPageRoute<void>(
                settings: const RouteSettings(name: 'bench-sheet'),
                presentation: const SheetPresentation(
                  stacked: true,
                  heightFactor: 0.85,
                ),
                builder: (_) => const Material(child: HeavyGrid()),
              ),
            ),
          );
          await _wait(1000);
          if (drag) {
            // From inside the sheet (it covers the bottom 85%), down: the
            // heavy grid is at its top, so the drag hands over to the sheet.
            await _swipe(
              Offset(size.width / 2, size.height * 0.4),
              Offset(size.width / 2, size.height * 0.95),
              const Duration(milliseconds: 300),
            );
          } else {
            root.pop();
          }
          await _wait(1000);
        }
      }
    });
  }

  // The blob from the home tile into Profile, through the router.
  // Leave nothing from earlier scenarios underneath.
  root.popUntil((route) => route.settings.name != 'bench-sheet');
  await _wait(800);

  // The same page pushed from home with and without a shared element
  // flight (home's first activity card into the page's header), to see
  // what a flight costs.
  for (final bool flight in [true, false]) {
    final String name = flight ? 'flight' : 'noflight';
    if (!_wanted(name)) continue;
    _nav.popUntil((_) => false);
    await _wait(800);
    await _scenario(name, () async {
      for (int i = 0; i < rounds * 2; i++) {
        unawaited(
          root.push(
            TransitionPageRoute<void>(
              settings: RouteSettings(name: 'bench-$name'),
              transition: RouteTransitions.fade(),
              builder: (_) => _FlightPage(shared: flight),
            ),
          ),
        );
        await _wait(1000);
        root.pop();
        await _wait(1000);
      }
    });
  }

  if (_wanted('blob')) {
    await _scenario('blob', () async {
      _nav.popUntil((_) => false);
      await _wait(800);
      for (int i = 0; i < rounds * 2; i++) {
        unawaited(
          _nav.push(
            const ProfileRoute(),
            origin: Rect.fromLTWH(
              20,
              size.height * 0.35,
              size.width / 2 - 26,
              110,
            ),
          ),
        );
        await _wait(1200);
        _nav.pop();
        await _wait(1000);
      }
    });
  }

  _log({'event': 'done'});
  _writeFile();
}

Future<void> _scenario(String name, Future<void> Function() body) async {
  final int first = _frameNumber() + 1;
  await body();
  final int last = _frameNumber();
  // Timings arrive in batches; give the last ones time to land.
  await _wait(1500);
  final List<FrameTiming> frames = _timings
      .where((t) => t.frameNumber >= first && t.frameNumber <= last)
      .toList();
  _timings.removeWhere((t) => t.frameNumber <= last);
  final double budget = _budgetMs(frames);
  List<double> ms(Duration Function(FrameTiming) of) =>
      frames.map((t) => of(t).inMicroseconds / 1000).toList()..sort();
  final List<double> build = ms((t) => t.buildDuration);
  final List<double> raster = ms((t) => t.rasterDuration);
  _log({
    'scenario': name,
    'frames': frames.length,
    'budget': _round(budget),
    'build_p90': _percentile(build, 0.9),
    'build_p99': _percentile(build, 0.99),
    'build_worst': build.isEmpty ? 0 : _round(build.last),
    'raster_p90': _percentile(raster, 0.9),
    'raster_p99': _percentile(raster, 0.99),
    'raster_worst': raster.isEmpty ? 0 : _round(raster.last),
    'missed_build': build.where((v) => v > budget).length,
    'missed_raster': raster.where((v) => v > budget).length,
  });
  _writeFile();
}

/// The display's real frame period, from vsync gaps between consecutive
/// frames (lower quartile), as NavigationMonitor measures it: the reported
/// refresh rate can be wrong (the Moto reports 90 Hz and runs at 60).
double _budgetMs(List<FrameTiming> frames) {
  final List<FrameTiming> sorted = [...frames]
    ..sort((a, b) => a.frameNumber - b.frameNumber);
  final List<int> gaps = [
    for (int i = 1; i < sorted.length; i++)
      if (sorted[i].frameNumber == sorted[i - 1].frameNumber + 1)
        sorted[i].timestampInMicroseconds(FramePhase.vsyncStart) -
            sorted[i - 1].timestampInMicroseconds(FramePhase.vsyncStart),
  ]..removeWhere((gap) => gap < 4000);
  if (gaps.length < 4) return 1000 / _refreshRate();
  gaps.sort();
  return gaps[gaps.length ~/ 4] / 1000;
}

double _percentile(List<double> sorted, double p) {
  if (sorted.isEmpty) return 0;
  final int index = math.min(sorted.length - 1, (sorted.length * p).floor());
  return _round(sorted[index]);
}

double _round(double v) => (v * 10).round() / 10;

double _refreshRate() =>
    SchedulerBinding
        .instance
        .platformDispatcher
        .implicitView
        ?.display
        .refreshRate ??
    60;

int _frameNumber() =>
    SchedulerBinding.instance.platformDispatcher.frameData.frameNumber;

void _log(Map<String, Object?> data) => _out('BENCH ${jsonEncode(data)}');

/// Also kept for `bench.log` in the app's temporary directory, since iOS
/// may forward neither stream. Written between scenarios, never during a
/// transition. Copy it with `xcrun devicectl device copy from
/// --domain-type appDataContainer` and `--source tmp/bench.log`.
final List<String> _pending = [];
bool _started = false;

void _out(String line) {
  _pending.add(line);
  debugPrint(line); // Android: logcat
  try {
    stderr.writeln(line);
  } on Object {
    // Not every platform gives an app a usable stderr.
  }
}

void _writeFile() {
  final File file = File('${Directory.systemTemp.path}/bench.log');
  file.writeAsStringSync(
    '${_pending.join('\n')}\n',
    mode: _started ? FileMode.append : FileMode.write,
  );
  _started = true;
  _pending.clear();
}

Future<void> _wait(int ms) => Future<void>.delayed(Duration(milliseconds: ms));

NavigatorState _rootNavigator() {
  NavigatorState? found;
  void visit(Element element) {
    if (found != null) return;
    if (element is StatefulElement && element.state is NavigatorState) {
      found = element.state as NavigatorState;
      return;
    }
    element.visitChildElements(visit);
  }

  WidgetsBinding.instance.rootElement!.visitChildElements(visit);
  return found!;
}

final Stopwatch _clock = Stopwatch()..start();
int _pointer = 1000;

/// A finger drag, delivered like real touch input at about 120 Hz.
Future<void> _swipe(Offset from, Offset to, Duration duration) async {
  final int pointer = ++_pointer;
  final int steps = math.max(1, duration.inMilliseconds ~/ 8);
  final Offset step = (to - from) / steps.toDouble();
  final GestureBinding gestures = GestureBinding.instance;
  Offset at = from;
  gestures.handlePointerEvent(
    PointerDownEvent(pointer: pointer, position: at, timeStamp: _clock.elapsed),
  );
  for (int i = 0; i < steps; i++) {
    await _wait(8);
    at += step;
    gestures.handlePointerEvent(
      PointerMoveEvent(
        pointer: pointer,
        position: at,
        delta: step,
        timeStamp: _clock.elapsed,
      ),
    );
  }
  gestures.handlePointerEvent(
    PointerUpEvent(pointer: pointer, position: at, timeStamp: _clock.elapsed),
  );
}

/// A detail page whose header is (or, for comparison, isn't) a shared
/// element matching home's first activity card.
class _FlightPage extends StatelessWidget {
  const _FlightPage({required this.shared});

  final bool shared;

  @override
  Widget build(BuildContext context) {
    final ColorScheme colors = Theme.of(context).colorScheme;
    final Widget header = SizedBox(
      height: 180,
      child: Center(
        child: Icon(
          Icons.receipt_long_rounded,
          size: 64,
          color: colors.onPrimaryContainer,
        ),
      ),
    );
    return Scaffold(
      appBar: AppBar(title: const Text('Activity 1')),
      body: ListView(
        children: [
          if (shared)
            SharedElement(
              tag: 'activity-0',
              color: colors.primaryContainer,
              child: header,
            )
          else
            ColoredBox(color: colors.primaryContainer, child: header),
          for (final String line in const ['Paid', 'Card ending 4242', 'Today'])
            ListTile(title: Text(line)),
        ],
      ),
    );
  }
}
