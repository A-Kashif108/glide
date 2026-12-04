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
// - deep: stacks of 1, 5 and 10 heavy pages, counting how often the
//   pages underneath are built again by a push and pop;
// - first step: how far the transition had got on its first moving frame
//   (one frame period when the motion starts smoothly).
//
// `--dart-define=PARTS=animated` runs only the animated passes, and
// `PARTS=trace` also logs each push's first frames.
//
// Results are `BENCH {json}` lines in the log (logcat on Android) and in
// compare.log in the app's temporary directory:
//
//   flutter build apk --profile && adb install -r build/app/outputs/flutter-apk/app-profile.apk
//   adb shell am start -n dev.example.compare_app/.MainActivity && adb logcat -s flutter

import 'dart:async';
import 'dart:convert';
import 'dart:io' show Directory, File, ProcessInfo, stderr;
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

/// `--dart-define=PARTS=animated` runs only the animated passes.
const String _parts = String.fromEnvironment('PARTS');

/// Navigations per measurement.
const int _count = 30;

/// Push and pop pairs with animation.
const int _animatedCount = 10;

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
  motion = Motion.none;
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

  const bool all =
      _parts != 'animated' && _parts != 'trace' && _parts != 'prefetch';
  const bool animatedPasses = _parts != 'prefetch';

  // Without animation, on heavy pages and then on light ones.
  lightPages = false;
  final Map<String, Object?> heavy = all ? await _still(subject, round) : {};
  lightPages = true;
  final Map<String, Object?> light = all ? await _still(subject, round) : {};
  lightPages = false;

  // Deep stacks: does a push or pop rebuild the pages underneath?
  final Map<String, Object?> deep = all ? await _deep(subject) : {};

  // With each router's default animation, then all with the same one.
  final Map<String, Object?> platform = !animatedPasses
      ? {}
      : await _animated(subject, round, Motion.platform);
  final Map<String, Object?> same = !animatedPasses
      ? {}
      : await _animated(subject, round, Motion.same);
  // The same again without keeping a slow first frame out of the clock,
  // to see what that does.
  RouteTransition.skipSlowFirstFrame = false;
  final Map<String, Object?> sameNoCatchUp = !animatedPasses
      ? {}
      : await _animated(subject, round, Motion.same);
  RouteTransition.skipSlowFirstFrame = true;

  // glide_router only: the same heavy page pushed plainly, and built ahead
  // (prefetched 100 ms before the push, as a finger's touch-down would).
  final Map<String, Object?> prefetch = subject is _Glide
      ? await _prefetchPass(subject, round)
      : {};

  _log({
    'router': name,
    'round': round,
    if (prefetch.isNotEmpty) 'prefetch': prefetch,
    'setup_ms': _round(setup.elapsedMicroseconds / 1000),
    'start_ms': _round(start.elapsedMicroseconds / 1000),
    'heavy': heavy,
    'light': light,
    'deep': deep,
    'platform': platform,
    'same': same,
    'same_no_catch_up': sameNoCatchUp,
  });

  runApp(const SizedBox());
  await _wait(300);
  subject.dispose();
  await _wait(500);
}

/// Stacks of 1, 5 and 10 heavy pages, then ten pushes and pops of one
/// more: the time to the new page built, the frames' build times, how many
/// times the pages underneath were built again, and the memory the stack
/// holds.
Future<Map<String, Object?>> _deep(_Subject subject) async {
  final Map<String, Object?> out = {};
  for (final int depth in [1, 5, 10]) {
    subject.open('/');
    await _wait(400);
    final int rssHome = ProcessInfo.currentRss;
    for (int j = 0; j < depth; j++) {
      final int id = 10000 + depth * 100 + j;
      await _time(
        () => subject.push(j * 13 % 500, id),
        shown: (j * 13 % 500, id),
      );
      await _wait(60);
    }
    await _wait(300);
    final int rssStack = ProcessInfo.currentRss;
    final List<double> push = [];
    final List<double> pop = [];
    int covered = 0;
    final int first = _frameNumber() + 1;
    for (int i = 0; i < 10; i++) {
      final int k = (i * 29 + 3) % 500;
      final int id = 20000 + depth * 100 + i;
      final int before = pageBuilds;
      final int ownBefore = buildsById[id] ?? 0;
      push.add(await _time(() => subject.push(k, id), shown: (k, id)));
      await _wait(60);
      pop.add(await _time(subject.pop, gone: (k, id)));
      await _wait(60);
      covered += pageBuilds - before - ((buildsById[id] ?? 0) - ownBefore);
    }
    final Map<String, Object?> frames = await _frames(first, budget: false);
    out['$depth'] = {
      'push_p50': _percentile(push, 0.5),
      'pop_p50': _percentile(pop, 0.5),
      'build_p50': frames['build_p50'],
      'build_p90': frames['build_p90'],
      'covered_builds': covered / 10,
      'stack_mb': _round((rssStack - rssHome) / (1024 * 1024)),
    };
  }
  subject.open('/');
  await _wait(500);
  return out;
}

/// Ten pushes and pops with [mode]'s animation: frame times, and how far
/// the first moving frame had got (milliseconds of the transition).
Future<Map<String, Object?>> _animated(
  _Subject subject,
  int round,
  Motion mode,
) async {
  motion = mode;
  final List<double> steps = [];
  onFirstStep = steps.add;
  final List<String> traces = [];
  if (_parts == 'trace') onFrameTrace = traces.add;
  final int first = _frameNumber() + 1;
  for (int i = 0; i < _animatedCount; i++) {
    final int k = (i * 41 + round * 5) % 500;
    final int id = 30000 + mode.index * 100 + i;
    await _time(() => subject.push(k, id), shown: (k, id));
    await _wait(600);
    // Gone once its exit animation has finished.
    await _time(subject.pop, gone: (k, id));
    await _wait(300);
  }
  final Map<String, Object?> frames = await _frames(first);
  onFirstStep = null;
  onFrameTrace = null;
  motion = Motion.none;
  return {
    if (traces.isNotEmpty) 'traces': traces.take(4).toList(),
    ...frames,
    'first_step_p50': _percentile(steps, 0.5),
    'first_step_p90': _percentile(steps, 0.9),
  };
}

/// Pushes onto the heavy page with glide_router's transition, plainly and
/// prefetched: time from the push to the first moving frame, how far that
/// frame had got, and the slowest frame build in the push's first 300 ms.
Future<Map<String, Object?>> _prefetchPass(_Glide glide, int round) async {
  motion = Motion.platform;
  lightPages = false;
  final Map<String, Object?> out = {};
  for (final bool ahead in [false, true]) {
    final List<double> toMotion = [];
    final List<double> steps = [];
    final List<double> worst = [];
    onFirstStep = steps.add;
    onFirstMotion = toMotion.add;
    for (int i = 0; i < _animatedCount; i++) {
      final int k = (i * 43 + round * 3) % 500;
      final int id = 40000 + (ahead ? 100 : 0) + i;
      NavPrefetch<void>? waiting;
      if (ahead) {
        waiting = glide.nav.prefetch(glideRoute(k, id));
        await _wait(100);
      }
      final int first = _frameNumber() + 1;
      pushClock
        ..reset()
        ..start();
      if (waiting != null) {
        unawaited(waiting.push());
      } else {
        glide.push(k, id);
      }
      await _wait(300);
      final int last = _frameNumber();
      await _wait(600);
      worst.add(_worstBuild(first, last));
      await _time(glide.pop, gone: (k, id));
      await _wait(300);
    }
    await _wait(1500);
    _timings.clear();
    out[ahead ? 'ahead' : 'plain'] = {
      'to_motion_p50': _percentile(toMotion, 0.5),
      'to_motion_p90': _percentile(toMotion, 0.9),
      'first_step_p50': _percentile(steps, 0.5),
      'worst_build_p50': _percentile(worst, 0.5),
      'worst_build_p90': _percentile(worst, 0.9),
    };
  }
  onFirstStep = null;
  onFirstMotion = null;
  motion = Motion.none;
  return out;
}

double _worstBuild(int first, int last) {
  double worst = 0;
  for (final FrameTiming t in _timings) {
    if (t.frameNumber < first || t.frameNumber > last) continue;
    worst = math.max(worst, t.buildDuration.inMicroseconds / 1000);
  }
  return worst;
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
  // Android's log cuts lines at about 1000 characters: print long ones in
  // pieces, each continuing piece starting with `BENCH+ `.
  for (int i = 0; i < line.length; i += 900) {
    final String piece = line.substring(i, math.min(i + 900, line.length));
    debugPrint(i == 0 ? piece : 'BENCH+ $piece');
  }
  try {
    stderr.writeln(line);
  } on Object {
    // Not every platform gives an app a usable stderr.
  }
  File(
    '${Directory.systemTemp.path}/compare.log',
  ).writeAsStringSync('${_lines.join('\n')}\n');
}
