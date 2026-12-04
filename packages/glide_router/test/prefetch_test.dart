import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:glide_router/glide_router.dart';

import 'helpers.dart';

class _PageRoute extends NavRoute<String> {
  const _PageRoute();
}

class _LockedRoute extends NavRoute<void> {
  const _LockedRoute();
}

/// Counts its builds and initStates.
class _Counted extends StatefulWidget {
  const _Counted();

  static int builds = 0;
  static int inits = 0;

  @override
  State<_Counted> createState() => _CountedState();
}

class _CountedState extends State<_Counted> {
  @override
  void initState() {
    super.initState();
    _Counted.inits++;
  }

  @override
  Widget build(BuildContext context) {
    _Counted.builds++;
    return const Material(child: Center(child: Text('prefetched page')));
  }
}

bool _locked = false;

class _PrefetchModule extends NavModule {
  const _PrefetchModule();

  @override
  void register(NavRegistry routes) => routes
    ..add<_PageRoute>(
      (context, _) => const _Counted(),
      transition: RouteTransitions.fade(),
    )
    ..add<_LockedRoute>(
      (context, _) => const Text('locked'),
      guards: [
        (request) => _locked
            ? const GuardResult.redirect(DetailRoute(7))
            : const GuardResult.allow(),
      ],
    );
}

Future<NavController> _pump(WidgetTester tester) async {
  final NavController nav = NavController(
    modules: const [TestModule(), _PrefetchModule()],
    initial: const HomeRoute(),
  );
  addTearDown(nav.dispose);
  await tester.pumpWidget(MaterialApp.router(routerConfig: nav.routerConfig));
  return nav;
}

final Finder _page = find.text('prefetched page');
final Finder _pageAnywhere = find.text('prefetched page', skipOffstage: false);

void main() {
  setUp(() {
    _Counted.builds = 0;
    _Counted.inits = 0;
    _locked = false;
  });

  testWidgets('a prefetch builds the page, hidden; it is not open yet', (
    tester,
  ) async {
    final NavController nav = await _pump(tester);
    final NavPrefetch<String> prefetch = nav.prefetch(const _PageRoute());
    await tester.pump();
    expect(_Counted.builds, 1, reason: 'built ahead');
    expect(_pageAnywhere, findsOneWidget);
    expect(_page, findsNothing, reason: 'hidden');
    expect(prefetch.isPending, isTrue);
    expect(nav.routes, [const HomeRoute()]);
    expect(nav.canPop, isFalse);
    expect(
      RouteActivity.listenableOf(tester.element(find.text('home'))).value,
      RouteActivity.active,
      reason: 'the page in use is still in use',
    );
  });

  testWidgets('pushing it starts the transition without building the page '
      'again, and returns its result', (tester) async {
    final NavController nav = await _pump(tester);
    final NavPrefetch<String> prefetch = nav.prefetch(const _PageRoute());
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    String? result;
    unawaited(prefetch.push().then((value) => result = value));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 50));
    expect(_page, findsOneWidget, reason: 'showing');
    final ModalRoute<Object?> route = ModalRoute.of(tester.element(_page))!;
    expect(route.animation!.value, inExclusiveRange(0, 1), reason: 'started');
    await tester.pumpAndSettle();
    expect(_Counted.builds, 1, reason: 'built once, ahead');
    expect(_Counted.inits, 1);
    expect(nav.routes.last, const _PageRoute());
    nav.pop('done');
    await tester.pumpAndSettle();
    expect(result, 'done');
  });

  testWidgets('pushing the same route opens the prefetch', (tester) async {
    final NavController nav = await _pump(tester);
    const _PageRoute route = _PageRoute();
    nav.prefetch(route);
    await tester.pump();
    unawaited(nav.push(route));
    await tester.pumpAndSettle();
    expect(_page, findsOneWidget);
    expect(_Counted.inits, 1);
    expect(nav.routes, [const HomeRoute(), route]);
  });

  testWidgets('cancel drops it unseen, with no push reported', (tester) async {
    final List<NavigationEvent> events = [];
    final VoidCallback stop = NavigationMonitor.listen(events.add);
    addTearDown(stop);
    final NavController nav = await _pump(tester);
    final NavPrefetch<String> prefetch = nav.prefetch(const _PageRoute());
    await tester.pump();
    prefetch.cancel();
    await tester.pumpAndSettle();
    expect(_pageAnywhere, findsNothing);
    expect(prefetch.isPending, isFalse);
    expect(nav.routes, [const HomeRoute()]);
    expect(
      events.whereType<RouteChanged>().where(
        (e) => e.route.name == '_PageRoute',
      ),
      isEmpty,
    );
  });

  testWidgets('another push drops a waiting prefetch', (tester) async {
    final NavController nav = await _pump(tester);
    final NavPrefetch<String> prefetch = nav.prefetch(const _PageRoute());
    await tester.pump();
    unawaited(nav.push(const DetailRoute(1)));
    await tester.pumpAndSettle();
    expect(prefetch.isPending, isFalse);
    expect(_pageAnywhere, findsNothing);
    expect(nav.routes, [const HomeRoute(), isA<DetailRoute>()]);
  });

  testWidgets('back drops a waiting prefetch, then goes back as usual', (
    tester,
  ) async {
    final NavController nav = await _pump(tester);
    unawaited(nav.push(const DetailRoute(1)));
    await tester.pumpAndSettle();
    nav.prefetch(const _PageRoute());
    await tester.pump();
    final Future<bool> back = nav.maybePop();
    await tester.pump(); // the frame the back press waits for
    await tester.pumpAndSettle();
    expect(await back, isTrue);
    expect(_pageAnywhere, findsNothing);
    expect(nav.routes, [const HomeRoute()]);
  });

  testWidgets('guards run at the push: a redirect drops the built page', (
    tester,
  ) async {
    final NavController nav = await _pump(tester);
    final NavPrefetch<void> prefetch = nav.prefetch(const _LockedRoute());
    await tester.pump();
    _locked = true;
    unawaited(prefetch.push());
    await tester.pumpAndSettle();
    expect(find.text('locked', skipOffstage: false), findsNothing);
    expect(find.text('detail 7'), findsOneWidget);
  });

  testWidgets('NavLink opens on tap, building the page on pointer down', (
    tester,
  ) async {
    final NavController nav = NavController(
      modules: [const TestModule(), const _PrefetchModule(), _LinkHome()],
      initial: const _LinkHomeRoute(),
    );
    addTearDown(nav.dispose);
    await tester.pumpWidget(MaterialApp.router(routerConfig: nav.routerConfig));
    final TestGesture gesture = await tester.startGesture(
      tester.getCenter(find.text('open')),
    );
    await tester.pump();
    expect(_Counted.inits, 1, reason: 'built on pointer down');
    expect(_page, findsNothing);
    await gesture.up();
    await tester.pumpAndSettle();
    expect(_page, findsOneWidget);
    expect(_Counted.inits, 1);
  });

  testWidgets('NavLink drops the page when the touch becomes a drag', (
    tester,
  ) async {
    final NavController nav = NavController(
      modules: [const TestModule(), const _PrefetchModule(), _LinkHome()],
      initial: const _LinkHomeRoute(),
    );
    addTearDown(nav.dispose);
    await tester.pumpWidget(MaterialApp.router(routerConfig: nav.routerConfig));
    final TestGesture gesture = await tester.startGesture(
      tester.getCenter(find.text('open')),
    );
    await tester.pump();
    expect(_Counted.inits, 1);
    await gesture.moveBy(const Offset(0, -200));
    await tester.pump();
    await gesture.up();
    await tester.pumpAndSettle();
    expect(_pageAnywhere, findsNothing);
    expect(nav.routes, [const _LinkHomeRoute()]);
  });

  testWidgets('a text field keeps its focus while a page is built ahead', (
    tester,
  ) async {
    final NavController nav = NavController(
      modules: [const TestModule(), const _PrefetchModule(), _LinkHome()],
      initial: const _LinkHomeRoute(),
    );
    addTearDown(nav.dispose);
    await tester.pumpWidget(MaterialApp.router(routerConfig: nav.routerConfig));
    await tester.tap(find.byType(TextField));
    await tester.pump();
    final FocusNode focus = tester
        .widget<EditableText>(find.byType(EditableText))
        .focusNode;
    expect(focus.hasFocus, isTrue);
    nav.prefetch(const _PageRoute());
    await tester.pump();
    await tester.pump();
    expect(focus.hasFocus, isTrue);
  });
}

class _LinkHomeRoute extends NavRoute<void> {
  const _LinkHomeRoute();
}

class _LinkHome extends NavModule {
  @override
  void register(NavRegistry routes) => routes.add<_LinkHomeRoute>(
    (context, _) => Material(
      child: ListView(
        children: [
          const TextField(),
          const NavLink<String>(
            route: _PageRoute(),
            child: SizedBox(height: 60, child: Text('open')),
          ),
          for (int i = 0; i < 30; i++)
            SizedBox(height: 60, child: Text('row $i')),
        ],
      ),
    ),
  );
}
