// Pushes are deliberately not awaited: tests pump frames while they run.
// ignore_for_file: unawaited_futures

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:glide_transitions/glide_transitions.dart';

import 'helpers.dart';

/// Records its page's activity (without rebuilding) and its builds.
class _Probe extends StatefulWidget {
  const _Probe(this.label, {this.rebuildOnChange = false});

  final String label;

  /// Use [RouteActivity.of], which rebuilds, instead of listening.
  final bool rebuildOnChange;

  static final Map<String, RouteActivity> now = {};
  static final Map<String, List<RouteActivity>> history = {};
  static final Map<String, int> builds = {};

  @override
  State<_Probe> createState() => _ProbeState();
}

class _ProbeState extends State<_Probe> {
  ValueListenable<RouteActivity>? _activity;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (widget.rebuildOnChange) return;
    _activity?.removeListener(_record);
    _activity = RouteActivity.listenableOf(context)..addListener(_record);
    _record();
  }

  void _record() {
    final RouteActivity value = _activity!.value;
    _Probe.now[widget.label] = value;
    final List<RouteActivity> seen = _Probe.history.putIfAbsent(
      widget.label,
      () => [],
    );
    if (seen.isEmpty || seen.last != value) seen.add(value);
  }

  @override
  void dispose() {
    _activity?.removeListener(_record);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    _Probe.builds.update(widget.label, (n) => n + 1, ifAbsent: () => 1);
    if (widget.rebuildOnChange) {
      _Probe.now[widget.label] = RouteActivity.of(context);
    }
    return ColoredBox(
      color: Colors.white,
      child: Center(child: Text(widget.label)),
    );
  }
}

RouteTransition _linear() => RouteTransitions.fade().withTiming(
  duration: const Duration(milliseconds: 300),
  curve: Curves.linear,
);

Future<GlobalKey<NavigatorState>> _pumpHome(
  WidgetTester tester, {
  bool rebuildOnChange = false,
}) async {
  final GlobalKey<NavigatorState> nav = GlobalKey<NavigatorState>();
  await tester.pumpWidget(
    MaterialApp(
      navigatorKey: nav,
      onGenerateRoute: (_) => TransitionPageRoute<void>(
        transition: _linear(),
        builder: (_) => _Probe('home', rebuildOnChange: rebuildOnChange),
      ),
    ),
  );
  await tester.pumpAndSettle();
  return nav;
}

TransitionPageRoute<void> _route(
  String label, {
  RoutePresentation presentation = const PagePresentation(),
  RouteTransition? transition,
}) => TransitionPageRoute<void>(
  transition: transition ?? _linear(),
  presentation: presentation,
  builder: (_) => _Probe(label),
);

void main() {
  setUp(() {
    _Probe.now.clear();
    _Probe.history.clear();
    _Probe.builds.clear();
  });

  testWidgets('push: the new page enters then is active; the old one is '
      'covered from the start', (tester) async {
    final nav = await _pumpHome(tester);
    expect(_Probe.now['home'], RouteActivity.active);
    nav.currentState!.push(_route('b'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    expect(_Probe.now['b'], RouteActivity.entering);
    expect(_Probe.now['home'], RouteActivity.covered);
    await tester.pumpAndSettle();
    expect(_Probe.now['b'], RouteActivity.active);
    expect(_Probe.now['home'], RouteActivity.covered);
    expect(_Probe.history['b'], [RouteActivity.entering, RouteActivity.active]);
  });

  testWidgets('pop: the page leaves; the one below is uncovered, then '
      'active', (tester) async {
    final nav = await _pumpHome(tester);
    nav.currentState!.push(_route('b'));
    await tester.pumpAndSettle();
    nav.currentState!.pop();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    expect(_Probe.now['b'], RouteActivity.leaving);
    expect(_Probe.now['home'], RouteActivity.entering);
    await tester.pumpAndSettle();
    expect(_Probe.now['home'], RouteActivity.active);
    expect(_Probe.history['home'], [
      RouteActivity.active,
      RouteActivity.covered,
      RouteActivity.entering,
      RouteActivity.active,
    ]);
  });

  testWidgets('a sheet covers the page under it', (tester) async {
    final nav = await _pumpHome(tester);
    nav.currentState!.push(
      _route('sheet', presentation: const SheetPresentation()),
    );
    await tester.pumpAndSettle();
    expect(_Probe.now['sheet'], RouteActivity.active);
    expect(_Probe.now['home'], RouteActivity.covered);
  });

  testWidgets('during a back swipe the page stays active until let go; '
      'released, it leaves', (tester) async {
    final nav = await _pumpHome(tester);
    nav.currentState!.push(_route('b', transition: RouteTransitions.slide()));
    await tester.pumpAndSettle();
    final TestGesture gesture = await tester.startGesture(const Offset(5, 300));
    for (int i = 0; i < 12; i++) {
      await gesture.moveBy(const Offset(40, 0));
      await tester.pump();
    }
    expect(_Probe.now['b'], RouteActivity.active);
    expect(_Probe.now['home'], RouteActivity.covered);
    await gesture.up();
    await tester.pump();
    await tester.pump();
    expect(_Probe.now['b'], RouteActivity.leaving);
    await tester.pumpAndSettle();
    expect(_Probe.now['home'], RouteActivity.active);
  }, variant: TargetPlatformVariant.only(TargetPlatform.iOS));

  testWidgets('a page in a hidden tab (tickers off) is covered', (
    tester,
  ) async {
    final ValueNotifier<bool> shown = ValueNotifier<bool>(true);
    await tester.pumpWidget(
      MaterialApp(
        home: ValueListenableBuilder<bool>(
          valueListenable: shown,
          builder: (context, on, child) =>
              TickerMode(enabled: on, child: child!),
          child: Navigator(
            onGenerateRoute: (_) => TransitionPageRoute<void>(
              transition: _linear(),
              builder: (_) => const _Probe('tab'),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(_Probe.now['tab'], RouteActivity.active);
    shown.value = false;
    await tester.pump();
    await tester.pump();
    expect(_Probe.now['tab'], RouteActivity.covered);
    shown.value = true;
    await tester.pump();
    await tester.pump();
    expect(_Probe.now['tab'], RouteActivity.active);
  });

  testWidgets('listening rebuilds nothing; RouteActivity.of rebuilds only '
      'its caller', (tester) async {
    final nav = await _pumpHome(tester);
    final int homeBuilds = _Probe.builds['home']!;
    nav.currentState!.push(_route('b'));
    await tester.pumpAndSettle();
    nav.currentState!.pop();
    await tester.pumpAndSettle();
    expect(_Probe.builds['home'], homeBuilds, reason: 'listening only');

    _Probe.builds.clear();
    final nav2 = await _pumpHome(tester, rebuildOnChange: true);
    final int before = _Probe.builds['home']!;
    nav2.currentState!.push(_route('c'));
    await tester.pumpAndSettle();
    expect(_Probe.now['home'], RouteActivity.covered);
    expect(_Probe.builds['home'], greaterThan(before));
  });

  testWidgets('whenActive waits for the page to arrive', (tester) async {
    final nav = await _pumpHome(tester);
    nav.currentState!.push(_route('b'));
    await tester.pump();
    bool? shown;
    RouteActivity.whenActive(
      tester.element(find.text('b', skipOffstage: false)),
    ).then((value) => shown = value);
    await tester.pump(const Duration(milliseconds: 100));
    expect(shown, isNull);
    await tester.pumpAndSettle();
    expect(shown, isTrue);
  });

  testWidgets('whenActive says false if the page leaves first', (tester) async {
    final nav = await _pumpHome(tester);
    nav.currentState!.push(_route('b'));
    await tester.pump();
    bool? shown;
    RouteActivity.whenActive(
      tester.element(find.text('b', skipOffstage: false)),
    ).then((value) => shown = value);
    await tester.pump(const Duration(milliseconds: 100));
    nav.currentState!.pop();
    await tester.pumpAndSettle();
    expect(shown, isFalse);
  });

  testWidgets('outside routes of this package it reads active', (tester) async {
    await pumpApp(tester, home: const _Probe('plain'));
    expect(_Probe.now['plain'], RouteActivity.active);
  });
}
