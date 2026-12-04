// Compares glide_router, go_router and auto_route on the same 500 routes
// and the same page, in one profile build on a device. Each router runs
// three times, in a rotating order (later runs find fonts and shaders
// warm), and each run measures:
//
// - setup: constructing the router with 500 routes;
// - start: runApp to the home page built;
// - push / pop: the call to the new page built (or the old one gone),
//   with no animation, so it is the router's own work plus the page; on
//   heavy pages (a list of cards) and on light ones (one text), where the
//   router's work is most of it;
// - link: opening `/r<k>/<id>` to the page built (home underneath);
// - frames: build and raster times of every frame, without and with each
//   router's default animation.
//
// Results are `BENCH {json}` lines in the log (logcat on Android) and in
// compare.log in the app's temporary directory:
//
//   flutter build apk --profile && adb install -r build/app/outputs/flutter-apk/app-profile.apk
//   adb shell am start -n dev.example.compare_app/.MainActivity && adb logcat -s flutter

import 'dart:async';
import 'dart:convert';
import 'dart:io' show Directory, File, stderr;
import 'dart:math' as math;
import 'dart:ui' show FramePhase, FrameTiming;

import 'package:auto_route/auto_route.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:glide_router/glide_router.dart';
import 'package:go_router/go_router.dart';

import 'generated/auto_router.dart';
import 'generated/glide_routes.dart';
import 'generated/go_routes.dart';
import 'src/bench_page.dart';
import 'src/settings.dart';

/// Navigations per measurement.
const int _count = 40;

/// Push and pop pairs with animation.
const int _animated = 10;

/// The routers, in the order of the first round.
const List<String> _routers = ['glide_router', 'go_router', 'auto_route'];

/// One router under test, behind the same small interface.
abstract class _Subject {
  RouterConfig<Object> get config;
  void push(int k, int id);
  void pop();
  void open(String path);
  void dispose();
}

class _Glide implements _Subject {
  final NavController nav = NavController(
    modules: glideModules,
    initial: const HomeR(),
  );

  @override
  RouterConfig<Object> get config => nav.routerConfig;
  @override
  void push(int k, int id) => unawaited(nav.push(glideRoute(k, id)));
  @override
  void pop() => nav.pop();
  @override
  void open(String path) => unawaited(nav.openLink(Uri.parse(path)));
  @override
  void dispose() => nav.dispose();
}

class _Go implements _Subject {
  final GoRouter router = GoRouter(routes: goRoutes);

  @override
  RouterConfig<Object> get config => router;
  @override
  void push(int k, int id) => unawaited(router.push<void>('/r$k/$id'));
  @override
  void pop() => router.pop();
  @override
  void open(String path) => router.go(path);
  @override
  void dispose() => router.dispose();
}

class _Auto implements _Subject {
  final AutoBenchRouter router = AutoBenchRouter();
  late final RouterConfig<UrlState> _config = router.config();

  @override
  RouterConfig<Object> get config => _config;
  @override
  void push(int k, int id) => unawaited(router.push(autoRoute(k, id)));
  @override
  void pop() => router.pop();
  @override
  void open(String path) =>
      unawaited(router.navigatePath(path, includePrefixMatches: true));
  @override
  void dispose() => router.dispose();
}

_Subject _make(String name) => switch (name) {
  'glide_router' => _Glide(),
  'go_router' => _Go(),
  _ => _Auto(),
};

final List<FrameTiming> _timings = [];

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SchedulerBinding.instance.addTimingsCallback(_timings.addAll);
  onPageShown = _shown;
  onPageGone = _gone;
  onHomeShown = () {
    if (_home case final Completer<void> home when !home.isCompleted) {
      home.complete();
    }
  };
  _log({
    'event': 'start',
    'platform': defaultTargetPlatform.name,
    'refreshRate': _refreshRate(),
    'routes': 500,
  });
  await _wait(1000);
  for (int round = 0; round < 3; round++) {
    for (int i = 0; i < _routers.length; i++) {
      final String name = _routers[(i + round) % _routers.length];
      try {
        await _run(name, round);
      } catch (error, stack) {
        _log({
          'router': name,
          'round': round,
          'error': '$error',
          'stack': '$stack',
        });
      }
    }
  }
  _log({'event': 'done'});
}

Future<void> _run(String name, int round) async {
  animate = false;
  final Stopwatch setup = Stopwatch()..start();
  final _Subject subject = _make(name);
  final RouterConfig<Object> config = subject.config;
  setup.stop();

  final Stopwatch start = Stopwatch()..start();
  _home = Completer<void>();
  runApp(
    MaterialApp.router(
      key: UniqueKey(),
      routerConfig: config,
      theme: ThemeData(colorSchemeSeed: Colors.indigo),
    ),
  );
  await _home!.future.timeout(const Duration(seconds: 5));
  start.stop();
  await _wait(500);

  // Without animation, on heavy pages and then on light ones.
  lightPages = false;
  final Map<String, Object?> heavy = await _still(subject, round);
  lightPages = true;
  final Map<String, Object?> light = await _still(subject, round);
  lightPages = false;

  // With each router's default animation.
  animate = true;
  final int first = _frameNumber() + 1;
  for (int i = 0; i < _animated; i++) {
    final int k = (i * 41 + round * 5) % 500;
    await _time(() => subject.push(k, i), shown: (k, i));
    await _wait(600);
    // Gone once its exit animation has finished.
    await _time(subject.pop, gone: (k, i));
    await _wait(300);
  }
  final Map<String, Object?> animatedFrames = await _frames(first);
  animate = false;

  _log({
    'router': name,
    'round': round,
    'setup_ms': _round(setup.elapsedMicroseconds / 1000),
    'start_ms': _round(start.elapsedMicroseconds / 1000),
    'heavy': heavy,
    'light': light,
    'animated': animatedFrames,
  });

  runApp(const SizedBox());
  await _wait(300);
  subject.dispose();
  await _wait(500);
}

/// Push, pop and link timings without animation, with the frames' build
/// and raster times.
Future<Map<String, Object?>> _still(_Subject subject, int round) async {
  final List<double> push = [];
  final List<double> pop = [];
  final int first = _frameNumber() + 1;
  for (int i = 0; i < _count; i++) {
    final int k = (i * 37 + round * 11) % 500;
    push.add(await _time(() => subject.push(k, i), shown: (k, i)));
    await _wait(60);
    pop.add(await _time(subject.pop, gone: (k, i)));
    await _wait(60);
  }
  final Map<String, Object?> frames = await _frames(first, budget: false);

  // Links: each replaces the stack with home and the route on top.
  final List<double> link = [];
  for (int i = 0; i < _count; i++) {
    final int k = (i * 53 + round * 7) % 500;
    final int id = 1000 + i;
    link.add(await _time(() => subject.open('/r$k/$id'), shown: (k, id)));
    await _wait(60);
  }
  subject.open('/');
  await _wait(500);
  return {
    'push_p50': _percentile(push, 0.5),
    'push_p90': _percentile(push, 0.9),
    'pop_p50': _percentile(pop, 0.5),
    'pop_p90': _percentile(pop, 0.9),
    'link_p50': _percentile(link, 0.5),
    'link_p90': _percentile(link, 0.9),
    'frames': frames,
  };
}

// ------------------------------------------------------------- waiting

Completer<void>? _home;
Completer<void>? _landed;
(int, int)? _wantShown;
(int, int)? _wantGone;

void _shown(int k, int id) {
  if (_wantShown == (k, id)) _land();
}

void _gone(int k, int id) {
  if (_wantGone == (k, id)) _land();
}

void _land() {
  if (_landed case final Completer<void> landed when !landed.isCompleted) {
    landed.complete();
  }
}

/// Runs [action] and returns the milliseconds until page [shown] has
/// been built (the frame after it appears) or page [gone] disposed.
Future<double> _time(
  void Function() action, {
  (int, int)? shown,
  (int, int)? gone,
}) async {
  _wantShown = shown;
  _wantGone = gone;
  final Completer<void> landed = _landed = Completer<void>();
  final Stopwatch clock = Stopwatch()..start();
  action();
  await landed.future.timeout(const Duration(seconds: 5));
  clock.stop();
  _wantShown = null;
  _wantGone = null;
  return clock.elapsedMicroseconds / 1000;
}

// --------------------------------------------------------------- frames

/// Frame times since frame [first]. [budget]: whether to count frames
/// over the display's frame period (only meaningful when frames run back
/// to back, as in an animation).
Future<Map<String, Object?>> _frames(int first, {bool budget = true}) async {
  final int last = _frameNumber();
  await _wait(1500); // timings arrive in batches
  final List<FrameTiming> frames = _timings
      .where((t) => t.frameNumber >= first && t.frameNumber <= last)
      .toList();
  _timings.removeWhere((t) => t.frameNumber <= last);
  final double period = _budgetMs(frames);
  List<double> ms(Duration Function(FrameTiming) of) =>
      frames.map((t) => of(t).inMicroseconds / 1000).toList()..sort();
  final List<double> build = ms((t) => t.buildDuration);
  final List<double> raster = ms((t) => t.rasterDuration);
  return {
    'frames': frames.length,
    if (budget) 'budget': _round(period),
    'build_p50': _percentile(build, 0.5),
    'build_p90': _percentile(build, 0.9),
    'build_worst': build.isEmpty ? 0 : _round(build.last),
    'raster_p90': _percentile(raster, 0.9),
    if (budget)
      'missed': frames
          .where(
            (t) =>
                t.buildDuration.inMicroseconds / 1000 > period ||
                t.rasterDuration.inMicroseconds / 1000 > period,
          )
          .length,
  };
}

/// The display's real frame period from vsync gaps (lower quartile), as
/// NavigationMonitor measures it.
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

double _percentile(List<double> values, double p) {
  if (values.isEmpty) return 0;
  final List<double> sorted = [...values]..sort();
  return _round(
    sorted[math.min(sorted.length - 1, (sorted.length * p).floor())],
  );
}

double _round(double v) => (v * 100).round() / 100;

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

Future<void> _wait(int ms) => Future<void>.delayed(Duration(milliseconds: ms));

// ------------------------------------------------------------------ log

final List<String> _lines = [];

void _log(Map<String, Object?> data) {
  final String line = 'BENCH ${jsonEncode(data)}';
  _lines.add(line);
  debugPrint(line);
  try {
    stderr.writeln(line);
  } on Object {
    // Not every platform gives an app a usable stderr.
  }
  File(
    '${Directory.systemTemp.path}/compare.log',
  ).writeAsStringSync('${_lines.join('\n')}\n');
}
