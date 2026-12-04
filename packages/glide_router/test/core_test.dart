// Pushes are deliberately not awaited: tests pump frames while they run.
// ignore_for_file: unawaited_futures

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:glide_router/glide_router.dart';

import 'helpers.dart';

/// Pushes a detail route from home and returns its result future.
Future<Future<bool?>> pushDetail(WidgetTester tester) async {
  final Future<bool?> result = navOf(tester, 'home').push(const DetailRoute(1));
  await tester.pumpAndSettle();
  expect(find.text('detail 1'), findsOneWidget);
  return result;
}

/// Records how many times, and with what, [future] completes.
List<Object?> watch<T>(Future<T> future) {
  final List<Object?> values = [];
  future.then(values.add);
  return values;
}

void main() {
  group('a push completes exactly once', () {
    testWidgets('pop with a value', (tester) async {
      await pumpNav(tester);
      final results = watch(await pushDetail(tester));
      navOf(tester, 'detail 1').pop(true);
      await tester.pumpAndSettle();
      expect(results, [true]);
      expect(find.text('home'), findsOneWidget);
    });

    testWidgets('Navigator.pop from inside the screen', (tester) async {
      await pumpNav(tester);
      final results = watch(await pushDetail(tester));
      Navigator.of(tester.element(find.text('detail 1'))).pop(false);
      await tester.pumpAndSettle();
      expect(results, [false]);
    });

    testWidgets('the system back button', (tester) async {
      await pumpNav(tester);
      final results = watch(await pushDetail(tester));
      await pressBack(tester);
      expect(results, [null]);
      expect(find.text('home'), findsOneWidget);
    });

    testWidgets('a back swipe', (tester) async {
      await pumpNav(tester);
      final results = watch(await pushDetail(tester));
      await tester.timedDragFrom(
        const Offset(5, 300),
        const Offset(600, 0),
        const Duration(milliseconds: 500),
      );
      await tester.pumpAndSettle();
      expect(results, [null]);
      expect(find.text('detail 1'), findsNothing);
    }, variant: TargetPlatformVariant.only(TargetPlatform.iOS));

    testWidgets(
      'predictive back',
      (tester) async {
        await pumpNav(tester);
        final results = watch(await pushDetail(tester));
        await sendBackGesture(tester, 'startBackGesture');
        await sendBackGesture(tester, 'updateBackGestureProgress', 0.5);
        await tester.pump();
        await sendBackGesture(tester, 'commitBackGesture');
        await tester.pumpAndSettle();
        expect(results, [null]);
        expect(find.text('detail 1'), findsNothing);
      },
      variant: TargetPlatformVariant.only(TargetPlatform.android),
    );

    testWidgets('a barrier tap', (tester) async {
      await pumpNav(tester);
      final results = watch(navOf(tester, 'home').push(const SheetRoute()));
      await tester.pumpAndSettle();
      await tester.tapAt(const Offset(400, 20));
      await tester.pumpAndSettle();
      expect(results, [null]);
      expect(find.text('sheet'), findsNothing);
    });

    testWidgets('replaced', (tester) async {
      await pumpNav(tester);
      final results = watch(await pushDetail(tester));
      final replacement = watch(
        navOf(tester, 'detail 1').replace(const DetailRoute(2)),
      );
      await tester.pumpAndSettle();
      expect(results, [null]);
      expect(find.text('detail 2'), findsOneWidget);
      navOf(tester, 'detail 2').pop(true);
      await tester.pumpAndSettle();
      expect(replacement, [true]);
      expect(results, [null]);
    });

    testWidgets('popUntil', (tester) async {
      await pumpNav(tester);
      final first = watch(await pushDetail(tester));
      final second = watch(
        navOf(tester, 'detail 1').push(const DetailRoute(2)),
      );
      await tester.pumpAndSettle();
      navOf(tester, 'detail 2').popUntil((route) => route is HomeRoute);
      await tester.pumpAndSettle();
      expect(first, [null]);
      expect(second, [null]);
      expect(find.text('home'), findsOneWidget);
    });

    testWidgets('the controller is disposed', (tester) async {
      final NavController nav = await pumpNav(tester);
      final results = watch(await pushDetail(tester));
      await tester.pumpWidget(const SizedBox());
      nav.dispose();
      await tester.pump();
      expect(results, [null]);
    });

    testWidgets('a pop then another pop does not complete twice', (
      tester,
    ) async {
      await pumpNav(tester);
      final results = watch(await pushDetail(tester));
      final Nav detail = navOf(tester, 'detail 1');
      detail.pop(true);
      detail.pop(false); // the route is already leaving
      await tester.pumpAndSettle();
      expect(results, [true]);
      expect(find.text('home'), findsOneWidget);
    });
  });

  testWidgets('popping with the wrong type fails clearly and harmlessly', (
    tester,
  ) async {
    await pumpNav(tester);
    final results = watch(await pushDetail(tester));
    final Nav detail = navOf(tester, 'detail 1');
    expect(
      () => detail.pop('yes'),
      throwsA(
        isA<ArgumentError>().having(
          (e) => e.message,
          'message',
          'DetailRoute returns bool?, not String',
        ),
      ),
    );
    // Nothing broke: the right type still pops.
    detail.pop(true);
    await tester.pumpAndSettle();
    expect(results, [true]);
  });

  testWidgets('pushing an unregistered route names it and says what to do', (
    tester,
  ) async {
    await pumpNav(tester);
    expect(
      () => navOf(tester, 'home').push(const UnregisteredRoute()),
      throwsA(
        isA<StateError>().having(
          (e) => e.message,
          'message',
          allOf(
            contains('UnregisteredRoute'),
            contains('routes.add<UnregisteredRoute>'),
          ),
        ),
      ),
    );
  });

  test('registering a route twice names both modules', () {
    expect(
      () => NavController(
        modules: const [TestModule(), TestModule()],
        initial: const HomeRoute(),
      ),
      throwsA(
        isA<StateError>().having(
          (e) => e.message,
          'message',
          contains(
            'HomeRoute is registered twice: by TestModule and by '
            'TestModule',
          ),
        ),
      ),
    );
  });

  testWidgets('pushing and popping does not rebuild the screens underneath', (
    tester,
  ) async {
    await pumpNav(tester);
    expect(builds['home'], 1);
    await pushDetail(tester);
    navOf(tester, 'detail 1').push(const DetailRoute(2));
    await tester.pumpAndSettle();
    navOf(tester, 'detail 2').pop();
    await tester.pumpAndSettle();
    navOf(tester, 'detail 1').pop();
    await tester.pumpAndSettle();
    expect(builds['home'], 1);
    expect(builds['detail 1'], 1);
  });

  testWidgets('without a context, the controller pushes on the visible stack', (
    tester,
  ) async {
    final NavController nav = await pumpNav(tester);
    final results = watch(nav.push(const DetailRoute(7)));
    await tester.pumpAndSettle();
    expect(find.text('detail 7'), findsOneWidget);
    expect(nav.routes.last, isA<DetailRoute>());
    nav.pop(true);
    await tester.pumpAndSettle();
    expect(results, [true]);
  });

  testWidgets('the system back button at the root leaves it to the system', (
    tester,
  ) async {
    final NavController nav = await pumpNav(tester);
    expect(await nav.maybePop(), isFalse);
    expect(find.text('home'), findsOneWidget);
  });

  testWidgets('navigation events name routes by type, never by arguments', (
    tester,
  ) async {
    final List<NavigationEvent> events = [];
    addTearDown(NavigationMonitor.listen(events.add));
    await pumpNav(tester);
    await pushDetail(tester);
    final RouteChanged push = events.whereType<RouteChanged>().lastWhere(
      (e) => e.action == NavigationAction.push,
    );
    expect(push.route.name, 'DetailRoute');
    expect(push.route.widget, 'Screen');
    expect(push.route.navigator!.name, 'root');
  });
}
