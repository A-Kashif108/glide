import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/widgets.dart';

/// Where a route's page is in its life on screen, so a screen can keep
/// heavy work (loading data, decoding images, starting animations or video)
/// out of transition frames and pause it while it isn't the one in use.
///
/// Read it with [RouteActivity.listenableOf] (no rebuilds) or
/// [RouteActivity.of] (rebuilds the caller when it changes), or wait for
/// [RouteActivity.whenActive]. Pages of routes from this package have it;
/// elsewhere it reads [active].
enum RouteActivity {
  /// Arriving: the page is animating in (or being uncovered as the route
  /// above it leaves), and hasn't settled yet.
  entering,

  /// On top and settled: the page the user is using. Stays [active] while
  /// a finger drags it back, until the user lets go and it leaves.
  active,

  /// Something is on top of it (a page, sheet or dialog, even while that
  /// is still animating in), or it is in a tab that isn't showing.
  covered,

  /// Closing: popped or removed, animating out or about to go.
  leaving;

  /// Whether the page is settled on top.
  bool get isActive => this == active;

  /// The activity of the page enclosing [context], rebuilding [context]
  /// whenever it changes.
  static RouteActivity of(BuildContext context) =>
      context
          .dependOnInheritedWidgetOfExactType<_RouteActivityScope>()
          ?.notifier
          ?.value ??
      active;

  /// The activity of the page enclosing [context], to listen to without
  /// rebuilding anything.
  static ValueListenable<RouteActivity> listenableOf(BuildContext context) =>
      context.getInheritedWidgetOfExactType<_RouteActivityScope>()?.notifier ??
      _alwaysActive;

  /// Completes with true once the page enclosing [context] is [active]
  /// (at once if it already is), or with false if it starts leaving first.
  ///
  /// ```dart
  /// @override
  /// void initState() {
  ///   super.initState();
  ///   // Load after the page has arrived, not during its transition.
  ///   RouteActivity.whenActive(context).then((shown) {
  ///     if (shown && mounted) _load();
  ///   });
  /// }
  /// ```
  static Future<bool> whenActive(BuildContext context) {
    final ValueListenable<RouteActivity> activity = listenableOf(context);
    if (activity.value == active) return SynchronousFuture<bool>(true);
    if (activity.value == leaving) return SynchronousFuture<bool>(false);
    final Completer<bool> done = Completer<bool>();
    void check() {
      final RouteActivity now = activity.value;
      if (now != active && now != leaving) return;
      activity.removeListener(check);
      done.complete(now == active);
    }

    activity.addListener(check);
    return done.future;
  }

  static final ValueListenable<RouteActivity> _alwaysActive =
      ValueNotifier<RouteActivity>(active);
}

/// Marks the routes below as covered while [covered] is true, whatever
/// their own state: their pages read [RouteActivity.covered], and back
/// and predictive back pass them by.
///
/// For containers that show more than the selected page: a swipeable tab
/// bar keeps a neighbouring tab's tickers running while it is dragged into
/// view, but it isn't the tab in use until it is selected.
class RouteCovered extends InheritedWidget {
  /// Marks [child]'s routes as covered while [covered].
  const RouteCovered({required this.covered, required super.child, super.key});

  /// Whether the routes below are covered.
  final bool covered;

  /// Whether a [RouteCovered] above [context] says covered.
  static bool of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<RouteCovered>()?.covered ??
      false;

  /// The same, without depending on it (for event handlers).
  static bool peek(BuildContext context) {
    bool covered = false;
    context.visitAncestorElements((Element element) {
      final Widget widget = element.widget;
      if (widget is RouteCovered && widget.covered) {
        covered = true;
        return false;
      }
      return true;
    });
    return covered;
  }

  @override
  bool updateShouldNotify(RouteCovered oldWidget) =>
      covered != oldWidget.covered;
}

/// Provides a route's [RouteActivity] to its page, combining what the
/// route reports with whether its tickers run (a hidden tab's pages are
/// [RouteActivity.covered]). Internal.
class RouteActivityHost extends StatefulWidget {
  /// Provides [activity] to [child].
  const RouteActivityHost({
    required this.activity,
    required this.child,
    super.key,
  });

  /// What the route reports.
  final ValueListenable<RouteActivity> activity;

  /// The page.
  final Widget child;

  @override
  State<RouteActivityHost> createState() => _RouteActivityHostState();
}

class _RouteActivityHostState extends State<RouteActivityHost> {
  late final ValueNotifier<RouteActivity> _value = ValueNotifier<RouteActivity>(
    widget.activity.value,
  );
  ValueListenable<bool>? _tickers;

  @override
  void initState() {
    super.initState();
    widget.activity.addListener(_changed);
  }

  bool _covered = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final bool covered = RouteCovered.of(context);
    final bool coverChanged = covered != _covered;
    _covered = covered;
    // Deprecated after Flutter 3.35 for getValuesNotifier, which 3.35
    // doesn't have yet; glide supports both.
    // ignore: deprecated_member_use
    final ValueListenable<bool> tickers = TickerMode.getNotifier(context);
    if (!identical(tickers, _tickers)) {
      final bool first = _tickers == null;
      _tickers?.removeListener(_changed);
      _tickers = tickers..addListener(_changed);
      // Before the first build nothing listens yet: set it right away.
      first ? _apply() : _changed();
    } else if (coverChanged) {
      _changed();
    }
  }

  @override
  void didUpdateWidget(RouteActivityHost oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!identical(oldWidget.activity, widget.activity)) {
      oldWidget.activity.removeListener(_changed);
      widget.activity.addListener(_changed);
      _changed();
    }
  }

  @override
  void dispose() {
    widget.activity.removeListener(_changed);
    _tickers?.removeListener(_changed);
    _value.dispose();
    super.dispose();
  }

  bool _pending = false;

  void _changed() {
    // Routes and tickers change during builds; listeners may rebuild, so
    // settle after the frame's build instead.
    if (SchedulerBinding.instance.schedulerPhase ==
        SchedulerPhase.persistentCallbacks) {
      if (_pending) return;
      _pending = true;
      SchedulerBinding.instance
        ..addPostFrameCallback((_) {
          _pending = false;
          if (mounted) _apply();
        })
        ..ensureVisualUpdate();
      return;
    }
    _apply();
  }

  void _apply() {
    final RouteActivity reported = widget.activity.value;
    final bool showing = (_tickers?.value ?? true) && !_covered;
    _value.value = !showing && reported != RouteActivity.leaving
        ? RouteActivity.covered
        : reported;
  }

  @override
  Widget build(BuildContext context) =>
      _RouteActivityScope(notifier: _value, child: widget.child);
}

class _RouteActivityScope
    extends InheritedNotifier<ValueNotifier<RouteActivity>> {
  const _RouteActivityScope({required super.notifier, required super.child});
}
