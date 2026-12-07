import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:glide_router/glide_router.dart';

import 'helpers.dart';

class _ShellRoute extends NavRoute<void> {
  const _ShellRoute();
}

class _TabA extends NavRoute<void> {
  const _TabA();
}

class _TabB extends NavRoute<void> {
  const _TabB();
}

class _InnerRoute extends NavRoute<void> {
  const _InnerRoute(this.label);
  final String label;
}

/// Records whether its tickers run.
class _Tab extends StatelessWidget {
  const _Tab(this.label);
  final String label;

  static final Map<String, bool> tickers = {};

  @override
  Widget build(BuildContext context) {
    // Deprecated after Flutter 3.35 for valuesOf, which 3.35 lacks.
    // ignore: deprecated_member_use
    tickers[label] = TickerMode.of(context);
    return Material(child: Center(child: Text(label)));
  }
}

NavTabsState? _tabs;
int _shellBuilds = 0;

class _Module extends NavModule {
  const _Module();

  @override
  void register(NavRegistry routes) => routes
    ..addTabs<_ShellRoute>(
      tabs: (_) => const [_TabA(), _TabB()],
      // A custom container: both tabs side by side, as a swipeable pager
      // would show them mid-drag.
      builder: (context, route, tabs) {
        _tabs = tabs;
        _shellBuilds++;
        return Row(
          children: [
            Expanded(child: tabs.viewOf(0)),
            Expanded(child: tabs.viewOf(1)),
          ],
        );
      },
    )
    ..add<_TabA>((context, _) => const _Tab('tab a'))
    ..add<_TabB>((context, _) => const _Tab('tab b'))
    ..add<_InnerRoute>(
      (context, route) => _Tab(route.label),
      transition: RouteTransitions.fade(),
    );
}

Future<NavController> _pump(WidgetTester tester) async {
  _Tab.tickers.clear();
  _shellBuilds = 0;
  final NavController nav = NavController(
    modules: const [_Module()],
    initial: const _ShellRoute(),
  );
  addTearDown(nav.dispose);
  await tester.pumpWidget(MaterialApp.router(routerConfig: nav.routerConfig));
  await tester.pumpAndSettle();
  return nav;
}

RouteActivity _activity(WidgetTester tester, String text) =>
    RouteActivity.listenableOf(
      tester.element(find.text(text, skipOffstage: false)),
    ).value;

void main() {
  testWidgets('viewOf: every tab built; only the selected one is in use', (
    tester,
  ) async {
    await _pump(tester);
    expect(find.text('tab a'), findsOneWidget);
    expect(find.text('tab b'), findsOneWidget, reason: 'built ahead');
    expect(_activity(tester, 'tab a'), RouteActivity.active);
    expect(_activity(tester, 'tab b'), RouteActivity.covered);
    expect(_Tab.tickers['tab b'], isFalse);
  });

  testWidgets('select(animate: false) switches at once; the builder rebuilds '
      'on every select', (tester) async {
    await _pump(tester);
    final int builds = _shellBuilds;
    unawaited(_tabs!.select(1, animate: false));
    await tester.pump();
    expect(_tabs!.index, 1);
    expect(_shellBuilds, greaterThan(builds));
    await tester.pump();
    expect(_activity(tester, 'tab b'), RouteActivity.active);
    expect(_activity(tester, 'tab a'), RouteActivity.covered);
    expect(SchedulerBinding.instance.transientCallbackCount, 0);
  });

  testWidgets('setOnScreen keeps a neighbour animating while it stays '
      'covered', (tester) async {
    await _pump(tester);
    _tabs!.setOnScreen({1});
    await tester.pump();
    await tester.pump();
    expect(_Tab.tickers['tab b'], isTrue);
    expect(_activity(tester, 'tab b'), RouteActivity.covered);
    _tabs!.setOnScreen(const {});
    await tester.pump();
    expect(_Tab.tickers['tab b'], isFalse);
  });

  testWidgets('predictive back goes to the selected tab only, even with its '
      'neighbour on screen', (tester) async {
    await _pump(tester);
    final NavStack a = _tabs!.stackOf(0);
    final NavStack b = _tabs!.stackOf(1);
    unawaited(_StackPush.push(b, const _InnerRoute('inner b')));
    unawaited(_StackPush.push(a, const _InnerRoute('inner a')));
    await tester.pumpAndSettle();
    _tabs!.setOnScreen({1});
    await tester.pump();
    await sendBackGesture(tester, 'startBackGesture');
    await sendBackGesture(tester, 'commitBackGesture');
    await tester.pumpAndSettle();
    expect(find.text('inner a'), findsNothing);
    expect(find.text('inner b'), findsOneWidget);
  }, variant: TargetPlatformVariant.only(TargetPlatform.android));

  testWidgets('stackOf: canPop is false at the root and notifies on change', (
    tester,
  ) async {
    await _pump(tester);
    final NavStack a = _tabs!.stackOf(0);
    expect(a.canPop, isFalse);
    int changes = 0;
    a.addListener(() => changes++);
    unawaited(_StackPush.push(a, const _InnerRoute('inner a')));
    await tester.pumpAndSettle();
    expect(a.canPop, isTrue);
    expect(changes, greaterThan(0));
  });
}

/// Pushes onto a specific tab's stack, through a screen's Nav in it.
abstract final class _StackPush {
  static Future<void> push(NavStack stack, NavRoute<void> route) {
    final Element root = find
        .text(
          stack == _tabs!.stackOf(0) ? 'tab a' : 'tab b',
          skipOffstage: false,
        )
        .evaluate()
        .first;
    return root.nav.push(route);
  }
}
