import 'dart:async';
import 'dart:collection';
import 'dart:developer' as developer;
import 'dart:ui' show FramePhase;

import 'package:flutter/foundation.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/widgets.dart';

/// What happened to a route.
enum NavigationAction {
  /// Pushed with a transition.
  push,

  /// Added without a transition: an initial route, or a page that appeared
  /// in a Pages API stack (deep links, `go`).
  add,

  /// Popped. The route animates out, then is removed.
  pop,

  /// Put in place of another route without a transition.
  replace,

  /// Removed without being popped, for example when a router rebuilds the
  /// stack or `pushReplacement` drops the route underneath.
  remove,
}

/// Why a route was popped.
enum PopCause {
  /// Code asked for it: a back button, `Navigator.pop`, a router, or the
  /// system back button without the predictive gesture.
  code,

  /// A finger gesture on the page (edge swipe, drag to dismiss).
  swipe,

  /// Android's predictive back gesture.
  predictiveBack,

  /// A tap on the barrier around a sheet, dialog or other overlay.
  barrier,
}

/// What moved a transition.
enum TransitionDriver {
  /// A duration and curve.
  curve,

  /// A spring simulation.
  spring,

  /// A finger on the page.
  gesture,

  /// Android's predictive back gesture.
  predictiveBack,
}

/// A navigator, as it appears in navigation events.
@immutable
class NavigatorInfo {
  /// Describes a navigator.
  const NavigatorInfo({required this.name, required this.depth});

  /// Its name: the one given with [NavigationMonitor.nameNavigator], else
  /// its `GlobalKey`'s debug label, else `root` or `nested-<depth>`.
  final String name;

  /// How many navigators enclose it. The app's root navigator is 0.
  final int depth;

  @override
  String toString() => name;
}

/// A route, as it appears in navigation events. Holds only descriptions,
/// never the route or its arguments, so events are safe to keep and send.
@immutable
class RouteInfo {
  /// Describes a route.
  const RouteInfo({
    required this.id,
    required this.kind,
    this.name,
    this.widget,
    this.transition,
    this.navigator,
  });

  /// Unique per route object for the life of the app, so events about the
  /// same route can be matched up.
  final int id;

  /// `RouteSettings.name`: with go_router, the name or path the page was
  /// given in `pageBuilder`.
  final String? name;

  /// The type of the page's widget, when known (for example
  /// `ProfileScreen`).
  final String? widget;

  /// How the route is presented (`page`, `sheet`, `dialog`, ...), or the
  /// route's class for routes from outside this package.
  final String kind;

  /// The transition's name, for routes of this package.
  final String? transition;

  /// The navigator the route is in.
  final NavigatorInfo? navigator;

  /// The most readable identifier available: [name], else [widget], else
  /// [kind].
  String get label => name ?? widget ?? kind;

  @override
  String toString() => label;
}

/// Something that happened in navigation. See [NavigationMonitor].
///
/// Subclasses: [RouteChanged], [TransitionStarted], [TransitionEnded] and
/// [TransitionFrames]. The router adds its own.
@immutable
abstract class NavigationEvent {
  /// Creates an event.
  const NavigationEvent({required this.time, required this.route});

  /// When it happened.
  final DateTime time;

  /// The route it happened to.
  final RouteInfo route;

  /// One line, for logs.
  String describe();

  @override
  String toString() => describe();
}

/// A route was pushed, added, popped, replaced or removed.
class RouteChanged extends NavigationEvent {
  /// Creates the event.
  const RouteChanged({
    required super.time,
    required super.route,
    required this.action,
    this.other,
    this.cause,
  });

  /// What happened.
  final NavigationAction action;

  /// The route underneath for a push or pop (what was covered or revealed),
  /// or the route replaced.
  final RouteInfo? other;

  /// For a pop: why.
  final PopCause? cause;

  @override
  String describe() {
    final StringBuffer line = StringBuffer()
      ..write(action.name.padRight(7))
      ..write(route.label);
    final List<String> details = [
      if (route.label != route.widget && route.widget != null) route.widget!,
      if (route.kind != 'page' && route.kind != route.label) route.kind,
      if (route.transition != null) route.transition!,
      if (cause != null && cause != PopCause.code) 'by ${cause!.name}',
    ];
    if (details.isNotEmpty) line.write(' (${details.join(', ')})');
    if (route.navigator != null) line.write(' on ${route.navigator}');
    if (other != null) {
      line.write(switch (action) {
        NavigationAction.push || NavigationAction.add => ', over $other',
        NavigationAction.pop => ', back to $other',
        NavigationAction.replace => ', replacing $other',
        NavigationAction.remove => '',
      });
    }
    return line.toString();
  }
}

/// A route's transition began moving.
class TransitionStarted extends NavigationEvent {
  /// Creates the event.
  const TransitionStarted({
    required super.time,
    required super.route,
    required this.forward,
    required this.driver,
  });

  /// True when the route is arriving, false when leaving.
  final bool forward;

  /// What moves it.
  final TransitionDriver driver;

  @override
  String describe() =>
      '${forward ? 'enter' : 'exit'} started ${route.label} '
      '(${driver.name})';
}

/// A route's transition came to rest.
class TransitionEnded extends NavigationEvent {
  /// Creates the event.
  const TransitionEnded({
    required super.time,
    required super.route,
    required this.forward,
    required this.driver,
    required this.completed,
    required this.elapsed,
  });

  /// Which way it was going. See [TransitionStarted.forward].
  final bool forward;

  /// What moved it.
  final TransitionDriver driver;

  /// False when it went back instead, for example a back swipe released
  /// before the threshold, or a push interrupted by a pop.
  final bool completed;

  /// How long it took.
  final Duration elapsed;

  @override
  String describe() =>
      '${forward ? 'enter' : 'exit'} ${completed ? 'done' : 'cancelled'} '
      '${route.label} in ${elapsed.inMilliseconds}ms (${driver.name})';
}

/// Frame times measured during one transition. Arrives shortly after the
/// matching [TransitionEnded], since the engine reports frame times in
/// batches. Only sent when [NavigationMonitor.measureFrames] is on, and
/// never in widget tests (which have no engine frames).
class TransitionFrames extends NavigationEvent {
  /// Creates the event.
  const TransitionFrames({
    required super.time,
    required super.route,
    required this.forward,
    required this.frames,
    required this.slowFrames,
    required this.firstFrameBuild,
    required this.worstBuild,
    required this.worstRaster,
    required this.budget,
  });

  /// Which way the transition went.
  final bool forward;

  /// Frames drawn.
  final int frames;

  /// Frames whose build or raster time went over [budget].
  final int slowFrames;

  /// UI-thread time of the first frame: usually the most expensive, since
  /// it builds the new page.
  final Duration firstFrameBuild;

  /// Longest UI-thread (build) time of any frame.
  final Duration worstBuild;

  /// Longest raster-thread time of any frame.
  final Duration worstRaster;

  /// Time per frame at the display's refresh rate.
  final Duration budget;

  static String _ms(Duration d) => (d.inMicroseconds / 1000).toStringAsFixed(1);

  @override
  String describe() =>
      'frames ${forward ? 'enter' : 'exit'} ${route.label}: $frames frames, '
      '$slowFrames over ${_ms(budget)}ms; first build ${_ms(firstFrameBuild)}'
      'ms, worst build ${_ms(worstBuild)}ms, worst raster '
      '${_ms(worstRaster)}ms';
}

/// Receives navigation events.
typedef NavigationListener = void Function(NavigationEvent event);

/// Where navigation goes, as a stream of [NavigationEvent]s: every push,
/// pop, replace and removal, which navigator it happened in, why a route
/// was popped, how long each transition took, and (optionally) its frame
/// times.
///
/// Routes of this package report on their own, in every navigator, with no
/// setup. Other routes (`MaterialPageRoute`, `showDialog`) are reported by
/// adding [observer] to a navigator's observers.
///
/// Costs nothing until something listens.
///
/// ```dart
/// void main() {
///   if (!kReleaseMode) NavigationMonitor.logToConsole();
///   NavigationMonitor.listen((event) {
///     if (event is RouteChanged) crashReporter.breadcrumb('$event');
///   });
///   runApp(const App());
/// }
/// ```
abstract final class NavigationMonitor {
  static final List<NavigationListener> _listeners = [];

  /// Whether anything is listening. Routes skip all bookkeeping otherwise.
  static bool get isEnabled => _listeners.isNotEmpty;

  /// Calls [listener] with every event from now on. Returns a function that
  /// stops it.
  static VoidCallback listen(NavigationListener listener) {
    _listeners.add(listener);
    return () => _listeners.remove(listener);
  }

  /// How many recent events [history] keeps.
  static int historyLength = 100;

  static final Queue<NavigationEvent> _history = Queue();

  /// The most recent events, oldest first, recorded while something
  /// listens. Handy for attaching to a crash report.
  static List<NavigationEvent> get history => List.unmodifiable(_history);

  static bool _measureFrames = false;

  /// Whether to report [TransitionFrames] for each transition. Off by
  /// default; [logToConsole] turns it on.
  static bool get measureFrames => _measureFrames;
  static set measureFrames(bool value) {
    if (value == _measureFrames) return;
    _measureFrames = value;
    _FrameMeter.instance.enabled = value;
  }

  /// A [NavigatorObserver] that reports routes from outside this package.
  /// Each navigator needs its own: a navigator can't share an observer.
  ///
  /// With go_router, pass one to `GoRouter(observers: [...])` and one to
  /// each `ShellRoute` or `StatefulShellBranch` whose routes you want to
  /// see.
  static NavigatorObserver observer() => _MonitorObserver();

  static final Expando<String> _navigatorNames = Expando();

  /// Names the navigator that uses [key] in events, instead of its key's
  /// debug label or `root` / `nested-<depth>`.
  static void nameNavigator(GlobalKey<NavigatorState> key, String name) {
    _navigatorNames[key] = name;
  }

  /// Prints every event with [printer] (`debugPrint` by default), each line
  /// starting with [prefix], and turns on [measureFrames] unless [frames]
  /// is false. Returns a function that stops logging.
  ///
  /// [TransitionStarted] events are left out unless [verbose].
  static VoidCallback logToConsole({
    bool frames = true,
    bool verbose = false,
    String prefix = '[nav] ',
    void Function(String line)? printer,
  }) {
    if (frames) measureFrames = true;
    final void Function(String) print = printer ?? debugPrint;
    return listen((NavigationEvent event) {
      if (event is TransitionStarted && !verbose) return;
      final bool detail = event is! RouteChanged;
      print('$prefix${detail ? '  ' : ''}${event.describe()}');
    });
  }

  /// Describes [route] the way events do, for events sent with [report].
  static RouteInfo describe(Route<dynamic> route) =>
      MonitorHooks.infoOf(route)!;

  /// Sends an event from outside this package, such as a router's tab
  /// switches or redirects. [build] runs after the current frame; nothing
  /// happens while no one listens.
  static void report(NavigationEvent Function(DateTime time) build) =>
      _emit(build);

  // --------------------------------------------------------------- internal

  static final List<(DateTime, NavigationEvent? Function(DateTime))> _pending =
      [];
  static bool _flushScheduled = false;

  /// Queues an event. [build] runs after the current frame, once the
  /// route's page has been built and its name and widget are known.
  static void _emit(NavigationEvent? Function(DateTime time) build) {
    if (!isEnabled) return;
    _pending.add((DateTime.now(), build));
    if (_flushScheduled) return;
    _flushScheduled = true;
    // A microtask first: an app may navigate in `main` before `runApp` has
    // created the binding (building its router, for example).
    scheduleMicrotask(() {
      final SchedulerBinding binding;
      try {
        binding = SchedulerBinding.instance;
      } on FlutterError {
        _flush(); // still no binding: deliver now, without waiting a frame
        return;
      }
      binding
        ..addPostFrameCallback((_) => _flush())
        ..ensureVisualUpdate();
    });
  }

  static void _flush() {
    _flushScheduled = false;
    final List<(DateTime, NavigationEvent? Function(DateTime))> batch = [
      ..._pending,
    ];
    _pending.clear();
    for (final (DateTime time, NavigationEvent? Function(DateTime) build)
        in batch) {
      final NavigationEvent? event = build(time);
      if (event != null) _deliver(event);
    }
  }

  static void _deliver(NavigationEvent event) {
    if (!isEnabled) return;
    _history.addLast(event);
    while (_history.length > historyLength) {
      _history.removeFirst();
    }
    for (final NavigationListener listener in [..._listeners]) {
      try {
        listener(event);
      } catch (error, stack) {
        FlutterError.reportError(
          FlutterErrorDetails(
            exception: error,
            stack: stack,
            library: 'waypoint_transitions',
            context: ErrorDescription('while reporting a navigation event'),
          ),
        );
      }
    }
  }

  static final Expando<int> _ids = Expando();
  static int _nextId = 1;

  static int _idOf(Route<dynamic> route) => _ids[route] ??= _nextId++;

  static final Expando<NavigatorInfo> _navigatorInfos = Expando();

  static NavigatorInfo? _navigatorInfoOf(NavigatorState? navigator) {
    if (navigator == null) return null;
    return _navigatorInfos[navigator] ??= () {
      int depth = 0;
      if (navigator.mounted) {
        NavigatorState? parent = navigator.context
            .findAncestorStateOfType<NavigatorState>();
        while (parent != null) {
          depth++;
          parent = parent.context.findAncestorStateOfType<NavigatorState>();
        }
      }
      final Key? key = navigator.widget.key;
      final String name =
          (key is GlobalKey ? _navigatorNames[key] : null) ??
          _debugLabelOf(key) ??
          (depth == 0 ? 'root' : 'nested-$depth');
      return NavigatorInfo(name: name, depth: depth);
    }();
  }

  /// A `GlobalKey(debugLabel: 'home')` prints as `[GlobalKey#1a2b3 home]`.
  static final RegExp _labelled = RegExp(r'#[0-9a-f]{5} (.+)\]$');

  static String? _debugLabelOf(Key? key) {
    if (key is! GlobalKey) return null;
    return _labelled.firstMatch(key.toString())?.group(1);
  }

  /// A route's class name without type arguments or the private
  /// page-based wrapper: `_PageBasedMaterialPageRoute<void>` reads as
  /// `MaterialPageRoute`.
  static String _typeName(Route<dynamic> route) {
    String type = route.runtimeType.toString();
    final int generic = type.indexOf('<');
    if (generic >= 0) type = type.substring(0, generic);
    type = type.replaceFirst(RegExp('^_+'), '');
    return type.startsWith('PageBased') && type.length > 9
        ? type.substring(9)
        : type;
  }

  /// Describes a route from outside this package.
  static RouteInfo _foreignInfo(Route<dynamic> route, {NavigatorInfo? on}) {
    return RouteInfo(
      id: _idOf(route),
      name: route.settings.name,
      kind: _typeName(route),
      navigator: on ?? _navigatorInfoOf(route.navigator),
    );
  }
}

/// A page's content that wraps the real screen (a router's scope widget,
/// for example) and names it for navigation events.
abstract interface class MonitorDescribed {
  /// The type of the widget it shows, once known.
  String? get monitorWidget;
}

/// How routes of this package describe themselves to the monitor.
/// Internal to the package.
abstract interface class MonitoredRoute {
  /// The route's description at this moment.
  RouteInfo describeForMonitor();
}

/// Hooks for this package's routes. Internal to the package.
abstract final class MonitorHooks {
  /// Whether events should be produced at all.
  static bool get enabled => NavigationMonitor.isEnabled;

  /// A stable id for [route].
  static int idOf(Route<dynamic> route) => NavigationMonitor._idOf(route);

  /// Describes [navigator].
  static NavigatorInfo? navigatorInfo(NavigatorState? navigator) =>
      NavigationMonitor._navigatorInfoOf(navigator);

  /// Describes any route.
  static RouteInfo? infoOf(Route<dynamic>? route) => switch (route) {
    null => null,
    final MonitoredRoute ours => ours.describeForMonitor(),
    _ => NavigationMonitor._foreignInfo(route),
  };

  /// Queues an event built after the frame.
  static void emit(NavigationEvent? Function(DateTime time) build) =>
      NavigationMonitor._emit(build);

  /// Starts timing a transition: a timeline span for DevTools and, when
  /// [NavigationMonitor.measureFrames] is on, a frame meter.
  static TransitionRun startRun({
    required bool forward,
    required TransitionDriver driver,
    required String label,
  }) => TransitionRun._(forward, driver, label);
}

/// One transition being timed. Internal to the package.
class TransitionRun {
  TransitionRun._(this.forward, this.driver, String label)
    : _task = kReleaseMode
          ? null
          : (developer.TimelineTask(filterKey: 'waypoint')
              ..start('${forward ? 'enter' : 'exit'} $label')),
      _frames = NavigationMonitor.measureFrames
          ? _FrameMeter.instance.open()
          : null;

  /// Which way it goes.
  final bool forward;

  /// What moves it. A gesture that is let go keeps its driver.
  final TransitionDriver driver;

  final Stopwatch _watch = Stopwatch()..start();
  final developer.TimelineTask? _task;
  final _FrameWindow? _frames;

  /// Ends the run, queueing its [TransitionEnded] and, later, its
  /// [TransitionFrames].
  void end({required bool completed, required RouteInfo Function() info}) {
    _watch.stop();
    _task?.finish(arguments: {'completed': completed});
    final Duration elapsed = _watch.elapsed;
    MonitorHooks.emit(
      (time) => TransitionEnded(
        time: time,
        route: info(),
        forward: forward,
        driver: driver,
        completed: completed,
        elapsed: elapsed,
      ),
    );
    _frames?.close((_FrameStats stats) {
      NavigationMonitor._deliver(
        TransitionFrames(
          time: DateTime.now(),
          route: info(),
          forward: forward,
          frames: stats.frames,
          slowFrames: stats.slow,
          firstFrameBuild: stats.firstBuild,
          worstBuild: stats.worstBuild,
          worstRaster: stats.worstRaster,
          budget: stats.budget,
        ),
      );
    });
  }
}

/// The time per frame the display really gives, from the vsync times of
/// consecutive frames, falling back to [reportedHz].
///
/// The reported rate can be wrong: a panel that supports 90 Hz but that
/// the system holds at 60 reports 90. Consecutive frames start at least
/// one vsync apart, so the short gaps between them give the real period
/// (the lower quartile, to ride out timestamp jitter).
@visibleForTesting
Duration frameBudget(List<FrameTiming> timings, double reportedHz) {
  final Duration reported = Duration(
    microseconds: (1e6 / (reportedHz <= 0 ? 60 : reportedHz)).round(),
  );
  final List<FrameTiming> sorted = [...timings]
    ..sort((a, b) => a.frameNumber - b.frameNumber);
  final List<int> gaps = [];
  for (int i = 1; i < sorted.length; i++) {
    if (sorted[i].frameNumber != sorted[i - 1].frameNumber + 1) continue;
    final int gap =
        sorted[i].timestampInMicroseconds(FramePhase.vsyncStart) -
        sorted[i - 1].timestampInMicroseconds(FramePhase.vsyncStart);
    if (gap >= 4000) gaps.add(gap); // under 4ms: not a display period
  }
  // Too few frames to tell: trust the platform.
  if (gaps.length < 4) return reported;
  gaps.sort();
  return Duration(microseconds: gaps[gaps.length ~/ 4]);
}

class _FrameStats {
  _FrameStats(this.timings, this.budget);

  final List<FrameTiming> timings;
  final Duration budget;

  int get frames => timings.length;

  int get slow => timings
      .where((t) => t.buildDuration > budget || t.rasterDuration > budget)
      .length;

  Duration get firstBuild => timings.isEmpty
      ? Duration.zero
      : (timings.toList()..sort((a, b) => a.frameNumber - b.frameNumber))
            .first
            .buildDuration;

  Duration get worstBuild => timings.fold(
    Duration.zero,
    (Duration worst, FrameTiming t) =>
        t.buildDuration > worst ? t.buildDuration : worst,
  );

  Duration get worstRaster => timings.fold(
    Duration.zero,
    (Duration worst, FrameTiming t) =>
        t.rasterDuration > worst ? t.rasterDuration : worst,
  );
}

/// The frames drawn while one transition ran, matched to the engine's
/// frame timings by frame number.
class _FrameWindow {
  final Set<int> frameNumbers = {};
  final List<FrameTiming> timings = [];
  void Function(_FrameStats)? onDone;
  Timer? timeout;

  void close(void Function(_FrameStats) done) {
    onDone = done;
    _FrameMeter.instance._close(this);
  }
}

class _FrameMeter {
  _FrameMeter._();

  static final _FrameMeter instance = _FrameMeter._();

  final Set<_FrameWindow> _open = {};
  final List<_FrameWindow> _closed = [];
  bool _persistentAdded = false;
  bool _timingsAdded = false;
  bool _enabled = false;

  // Registration with the scheduler waits until a transition is measured:
  // monitoring is usually switched on in `main`, before `runApp` has
  // created the binding.
  set enabled(bool value) {
    if (value == _enabled) return;
    _enabled = value;
    if (!value) {
      if (_timingsAdded) {
        SchedulerBinding.instance.removeTimingsCallback(_onTimings);
        _timingsAdded = false;
      }
      _open.clear();
      _closed.clear();
    }
  }

  _FrameWindow open() {
    final _FrameWindow window = _FrameWindow();
    if (!_enabled) return window;
    if (!_timingsAdded) {
      _timingsAdded = true;
      SchedulerBinding.instance.addTimingsCallback(_onTimings);
    }
    if (!_persistentAdded) {
      _persistentAdded = true;
      SchedulerBinding.instance.addPersistentFrameCallback(_onFrame);
    }
    _open.add(window);
    return window;
  }

  void _onFrame(Duration _) {
    if (_open.isEmpty) return;
    final int number =
        SchedulerBinding.instance.platformDispatcher.frameData.frameNumber;
    if (number < 0) return; // widget tests: no engine frames
    for (final _FrameWindow window in _open) {
      window.frameNumbers.add(number);
    }
  }

  void _close(_FrameWindow window) {
    if (!_open.remove(window) || window.frameNumbers.isEmpty) return;
    _closed.add(window);
    // Timings normally arrive within a second; give up after a few.
    window.timeout = Timer(const Duration(seconds: 3), () => _finish(window));
    _check(window);
  }

  void _onTimings(List<FrameTiming> timings) {
    if (_open.isEmpty && _closed.isEmpty) return;
    for (final FrameTiming timing in timings) {
      for (final _FrameWindow window in _open) {
        if (window.frameNumbers.contains(timing.frameNumber)) {
          window.timings.add(timing);
        }
      }
      for (final _FrameWindow window in _closed) {
        if (window.frameNumbers.contains(timing.frameNumber)) {
          window.timings.add(timing);
        }
      }
    }
    for (final _FrameWindow window in [..._closed]) {
      _check(window);
    }
  }

  void _check(_FrameWindow window) {
    if (window.timings.length >= window.frameNumbers.length) _finish(window);
  }

  void _finish(_FrameWindow window) {
    if (!_closed.remove(window)) return;
    window.timeout?.cancel();
    if (window.timings.isEmpty) return;
    final double hz =
        SchedulerBinding
            .instance
            .platformDispatcher
            .implicitView
            ?.display
            .refreshRate ??
        60;
    window.onDone?.call(
      _FrameStats(window.timings, frameBudget(window.timings, hz)),
    );
  }
}

/// Reports routes from outside this package. Routes of this package report
/// themselves and are skipped here.
class _MonitorObserver extends NavigatorObserver {
  NavigatorInfo? get _on => NavigationMonitor._navigatorInfoOf(navigator);

  void _report(
    NavigationAction action,
    Route<dynamic>? route,
    Route<dynamic>? other,
  ) {
    if (route == null || route is MonitoredRoute || !MonitorHooks.enabled) {
      return;
    }
    final RouteInfo info = NavigationMonitor._foreignInfo(route, on: _on);
    final RouteInfo? otherInfo = MonitorHooks.infoOf(other);
    MonitorHooks.emit(
      (time) => RouteChanged(
        time: time,
        route: info,
        action: action,
        other: otherInfo,
        cause: action == NavigationAction.pop ? _popCause : null,
      ),
    );
  }

  PopCause _popCause = PopCause.code;

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) =>
      _report(NavigationAction.push, route, previousRoute);

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) {
    _report(NavigationAction.pop, route, previousRoute);
    _popCause = PopCause.code;
  }

  @override
  void didRemove(Route<dynamic> route, Route<dynamic>? previousRoute) =>
      _report(NavigationAction.remove, route, previousRoute);

  @override
  void didReplace({Route<dynamic>? newRoute, Route<dynamic>? oldRoute}) =>
      _report(NavigationAction.replace, newRoute, oldRoute);

  @override
  void didStartUserGesture(
    Route<dynamic> route,
    Route<dynamic>? previousRoute,
  ) {
    if (route is MonitoredRoute) return;
    // A foreign route's own back gesture; if it pops, that's why.
    _popCause = PopCause.swipe;
  }

  @override
  void didStopUserGesture() {
    // The pop, if any, is reported before the gesture flag drops.
    SchedulerBinding.instance.addPostFrameCallback(
      (_) => _popCause = PopCause.code,
    );
  }
}
