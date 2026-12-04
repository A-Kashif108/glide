// Pushes are deliberately not awaited: tests pump frames while they run.
// ignore_for_file: unawaited_futures

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:glide_transitions/glide_transitions.dart';

import 'helpers.dart';

final TargetPlatformVariant android = TargetPlatformVariant.only(
  TargetPlatform.android,
);

void main() {
  coveredByOuterRouteTests();
  testWidgets('progress drives any transition, commit pops without jumping '
      'back', (tester) async {
    final nav = await pumpApp(tester);
    final route = TransitionPageRoute<void>(
      transition: RouteTransitions.slide(),
      builder: (_) => const Screen(label: 'b'),
    );
    nav.currentState!.push(route);
    await tester.pumpAndSettle();
    final double rest = xOf(tester, 'b');

    await sendBackGesture(tester, 'startBackGesture');
    await sendBackGesture(tester, 'updateBackGestureProgress', 0.3);
    await tester.pump();
    expect(route.animation!.value, closeTo(0.7, 0.001));
    expect(xOf(tester, 'b') - rest, closeTo(240, 1)); // linear: 0.3 * 800

    await sendBackGesture(tester, 'commitBackGesture');
    double last = route.animation!.value;
    for (int i = 0; i < 30; i++) {
      await tester.pump(const Duration(milliseconds: 16));
      final double now = route.animation!.value;
      expect(now, lessThanOrEqualTo(last));
      last = now;
    }
    await tester.pumpAndSettle();
    expect(find.text('b'), findsNothing);
    expect(nav.currentState!.userGestureInProgress, isFalse);
  }, variant: android);

  testWidgets('cancel returns the page', (tester) async {
    final nav = await pumpApp(tester);
    final route = TransitionPageRoute<void>(
      transition: RouteTransitions.zoom(),
      builder: (_) => const Screen(label: 'b'),
    );
    nav.currentState!.push(route);
    await tester.pumpAndSettle();

    await sendBackGesture(tester, 'startBackGesture');
    await sendBackGesture(tester, 'updateBackGestureProgress', 0.6);
    await tester.pump();
    await sendBackGesture(tester, 'cancelBackGesture');
    await tester.pumpAndSettle();
    expect(route.isActive, isTrue);
    expect(route.animation!.value, 1);
    expect(nav.currentState!.userGestureInProgress, isFalse);
  }, variant: android);

  testWidgets('opting out leaves the gesture to the platform', (tester) async {
    final nav = await pumpApp(tester);
    final route = TransitionPageRoute<void>(
      transition: RouteTransitions.slide().copyWith(predictiveBack: false),
      builder: (_) => const Screen(label: 'b'),
    );
    nav.currentState!.push(route);
    await tester.pumpAndSettle();

    await sendBackGesture(tester, 'startBackGesture');
    await sendBackGesture(tester, 'updateBackGestureProgress', 0.5);
    await tester.pump();
    expect(route.animation!.value, 1);

    // Unclaimed gestures fall back to a normal back on commit.
    await sendBackGesture(tester, 'commitBackGesture');
    await tester.pumpAndSettle();
    expect(find.text('b'), findsNothing);
  }, variant: android);

  testWidgets('only the deepest navigator takes the gesture', (tester) async {
    final nav = await pumpApp(tester);
    final innerNav = GlobalKey<NavigatorState>();
    final outer = TransitionPageRoute<void>(
      transition: RouteTransitions.slide(),
      builder: (_) => Navigator(
        key: innerNav,
        onGenerateRoute: (_) => TransitionPageRoute<void>(
          builder: (_) => const Screen(label: 'inner 1'),
        ),
      ),
    );
    nav.currentState!.push(outer);
    await tester.pumpAndSettle();
    final inner = TransitionPageRoute<void>(
      transition: RouteTransitions.slide(),
      builder: (_) => const Screen(label: 'inner 2'),
    );
    innerNav.currentState!.push(inner);
    await tester.pumpAndSettle();

    await sendBackGesture(tester, 'startBackGesture');
    await sendBackGesture(tester, 'updateBackGestureProgress', 0.5);
    await tester.pump();
    expect(inner.animation!.value, closeTo(0.5, 0.001));
    expect(outer.animation!.value, 1);

    await sendBackGesture(tester, 'commitBackGesture');
    await tester.pumpAndSettle();
    expect(find.text('inner 2'), findsNothing);
    expect(find.text('inner 1'), findsOneWidget);
    expect(outer.isActive, isTrue);
  }, variant: android);

  testWidgets('a hidden tab never takes the gesture', (tester) async {
    // Two tab navigators, each with a page opened while its tab was shown;
    // then one is hidden (offstage, tickers off), as tab shells do on a
    // switch. Whichever registered first, the visible tab must take it.
    for (final int visible in [0, 1]) {
      final keys = [GlobalKey<NavigatorState>(), GlobalKey<NavigatorState>()];
      Widget tabs({int? only}) => MaterialApp(
        home: Stack(
          children: [
            for (int i = 0; i < 2; i++)
              Offstage(
                offstage: only != null && i != only,
                child: TickerMode(
                  enabled: only == null || i == only,
                  child: Navigator(
                    key: keys[i],
                    onGenerateRoute: (_) => TransitionPageRoute<void>(
                      builder: (_) => Screen(label: 'tab $i root'),
                    ),
                  ),
                ),
              ),
          ],
        ),
      );
      await tester.pumpWidget(tabs());
      final pushed = [
        for (int i = 0; i < 2; i++)
          TransitionPageRoute<void>(
            transition: RouteTransitions.slide(),
            builder: (_) => Screen(label: 'tab $i page'),
          ),
      ];
      for (int i = 0; i < 2; i++) {
        keys[i].currentState!.push(pushed[i]);
      }
      await tester.pumpAndSettle();
      await tester.pumpWidget(tabs(only: visible));

      await sendBackGesture(tester, 'startBackGesture');
      await sendBackGesture(tester, 'updateBackGestureProgress', 0.5);
      await tester.pump();
      expect(pushed[visible].animation!.value, closeTo(0.5, 0.001));
      expect(pushed[1 - visible].animation!.value, 1);
      await sendBackGesture(tester, 'commitBackGesture');
      await tester.pumpAndSettle();
      expect(pushed[visible].isActive, isFalse, reason: 'visible $visible');
      expect(pushed[1 - visible].isActive, isTrue, reason: 'visible $visible');
      await tester.pumpWidget(const SizedBox());
    }
  }, variant: android);

  testWidgets('removing the route mid-gesture releases the gesture flag', (
    tester,
  ) async {
    final nav = await pumpApp(tester);
    final route = TransitionPageRoute<void>(
      transition: RouteTransitions.slide(),
      builder: (_) => const Screen(label: 'b'),
    );
    nav.currentState!.push(route);
    await tester.pumpAndSettle();

    await sendBackGesture(tester, 'startBackGesture');
    await sendBackGesture(tester, 'updateBackGestureProgress', 0.4);
    await tester.pump();
    expect(nav.currentState!.userGestureInProgress, isTrue);

    nav.currentState!.removeRoute(route);
    await tester.pumpAndSettle();
    await sendBackGesture(tester, 'commitBackGesture');
    await tester.pumpAndSettle();
    expect(nav.currentState!.userGestureInProgress, isFalse);
    expect(find.text('home'), findsOneWidget);
    expect(tester.takeException(), isNull);
  }, variant: android);

  testWidgets('a push during the gesture leaves the page fully shown', (
    tester,
  ) async {
    final nav = await pumpApp(tester);
    final route = TransitionPageRoute<void>(
      transition: RouteTransitions.slide(),
      builder: (_) => const Screen(label: 'b'),
    );
    nav.currentState!.push(route);
    await tester.pumpAndSettle();

    await sendBackGesture(tester, 'startBackGesture');
    await sendBackGesture(tester, 'updateBackGestureProgress', 0.4);
    await tester.pump();
    nav.currentState!.push(
      TransitionPageRoute<void>(builder: (_) => const Screen(label: 'c')),
    );
    await tester.pump();
    await sendBackGesture(tester, 'commitBackGesture');
    await tester.pumpAndSettle();

    nav.currentState!.pop();
    await tester.pumpAndSettle();
    expect(route.isActive, isTrue);
    expect(route.animation!.value, 1);
    expect(nav.currentState!.userGestureInProgress, isFalse);
  }, variant: android);
}

// Appended: back with a sheet or dialog over a nested navigator's page.
void coveredByOuterRouteTests() {
  final TargetPlatformVariant android = TargetPlatformVariant.only(
    TargetPlatform.android,
  );

  /// An outer app whose home holds a nested navigator (like a tab) with
  /// two pages, 'inner root' and 'inner b' on top.
  Future<(GlobalKey<NavigatorState>, GlobalKey<NavigatorState>)> pumpNested(
    WidgetTester tester,
  ) async {
    final GlobalKey<NavigatorState> outer = GlobalKey<NavigatorState>();
    final GlobalKey<NavigatorState> inner = GlobalKey<NavigatorState>();
    await tester.pumpWidget(
      MaterialApp(
        navigatorKey: outer,
        home: Navigator(
          key: inner,
          onGenerateRoute: (_) => TransitionPageRoute<void>(
            builder: (_) => const Screen(label: 'inner root'),
          ),
        ),
      ),
    );
    inner.currentState!.push(
      TransitionPageRoute<void>(
        transition: RouteTransitions.slide(),
        builder: (_) => const Screen(label: 'inner b'),
      ),
    );
    await tester.pumpAndSettle();
    return (outer, inner);
  }

  testWidgets('back with a sheet over a nested page closes the sheet, not '
      'the page under it', (tester) async {
    final (outer, _) = await pumpNested(tester);
    outer.currentState!.push(
      TransitionPageRoute<void>(
        presentation: const SheetPresentation(),
        builder: (_) => const SizedBox(height: 200, child: Text('sheet')),
      ),
    );
    await tester.pumpAndSettle();
    await sendBackGesture(tester, 'startBackGesture');
    await sendBackGesture(tester, 'updateBackGestureProgress', 0.5);
    await sendBackGesture(tester, 'commitBackGesture');
    await tester.pumpAndSettle();
    expect(find.text('sheet'), findsNothing);
    expect(find.text('inner b'), findsOneWidget);
  }, variant: android);

  testWidgets('back with a dialog over a nested page closes the dialog', (
    tester,
  ) async {
    final (outer, _) = await pumpNested(tester);
    showDialog<void>(
      context: outer.currentContext!,
      builder: (_) => const AlertDialog(content: Text('dialog')),
    );
    await tester.pumpAndSettle();
    await sendBackGesture(tester, 'startBackGesture');
    await sendBackGesture(tester, 'commitBackGesture');
    await tester.pumpAndSettle();
    expect(find.text('dialog'), findsNothing);
    expect(find.text('inner b'), findsOneWidget);
  }, variant: android);

  testWidgets('with nothing over it, back still closes the nested page', (
    tester,
  ) async {
    await pumpNested(tester);
    await sendBackGesture(tester, 'startBackGesture');
    await sendBackGesture(tester, 'commitBackGesture');
    await tester.pumpAndSettle();
    expect(find.text('inner b'), findsNothing);
    expect(find.text('inner root'), findsOneWidget);
  }, variant: android);
}
