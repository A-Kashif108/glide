import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:glide_router/glide_router.dart';

import 'helpers.dart';

class _ListRoute extends NavRoute<void> {
  const _ListRoute(this.id);
  final int id;
}

class _KeptRoute extends NavRoute<void> {
  const _KeptRoute();
}

/// A scrolling page with a counter in its state.
class _ListPage extends StatefulWidget {
  const _ListPage(this.id);
  final int id;

  static final Map<int, int> builds = {};

  @override
  State<_ListPage> createState() => _ListPageState();
}

class _ListPageState extends State<_ListPage> {
  int taps = 0;

  @override
  Widget build(BuildContext context) {
    _ListPage.builds.update(widget.id, (n) => n + 1, ifAbsent: () => 1);
    return Material(
      child: ListView.builder(
        itemExtent: 50,
        itemCount: 100,
        itemBuilder: (context, i) => i == 0
            ? TextButton(
                onPressed: () => setState(() => taps++),
                child: Text('list ${widget.id} taps $taps'),
              )
            : Text('list ${widget.id} row $i'),
      ),
    );
  }
}

class _ListModule extends NavModule {
  const _ListModule();

  static int exits = 0;

  @override
  void onExit() => exits++;

  @override
  void register(NavRegistry routes) => routes
    ..add<_ListRoute>((context, route) => _ListPage(route.id))
    ..add<_KeptRoute>((context, _) => const _ListPage(99), keepBuilt: true);
}

Future<NavController> _pump(WidgetTester tester, {bool release = true}) async {
  final NavController nav = NavController(
    modules: const [TestModule(), _ListModule()],
    initial: const HomeRoute(),
    releaseCovered: release,
  );
  addTearDown(nav.dispose);
  await tester.pumpWidget(MaterialApp.router(routerConfig: nav.routerConfig));
  return nav;
}

/// Lets transitions and the release check (after 100 ms) settle.
Future<void> _settle(WidgetTester tester) async {
  await tester.pumpAndSettle();
  await tester.pump(const Duration(milliseconds: 150));
  await tester.pumpAndSettle();
  await tester.pump(const Duration(milliseconds: 150));
  await tester.pumpAndSettle();
}

void main() {
  setUp(() {
    _ListPage.builds.clear();
    _ListModule.exits = 0;
  });

  testWidgets('only the top two pages stay built', (tester) async {
    final NavController nav = await _pump(tester);
    for (int i = 1; i <= 5; i++) {
      unawaited(nav.push(_ListRoute(i)));
      await _settle(tester);
    }
    expect(nav.root.routes, hasLength(6));
    expect(nav.root.debugBuiltPages, 2);
  });

  testWidgets('off by default: every page stays built', (tester) async {
    final NavController nav = await _pump(tester, release: false);
    for (int i = 1; i <= 5; i++) {
      unawaited(nav.push(_ListRoute(i)));
      await _settle(tester);
    }
    expect(nav.root.debugBuiltPages, 6);
  });

  testWidgets('a released page comes back with its scroll position, but '
      'not the rest of its state', (tester) async {
    final NavController nav = await _pump(tester);
    unawaited(nav.push(const _ListRoute(1)));
    await _settle(tester);
    await tester.tap(find.text('list 1 taps 0'));
    await tester.pump();
    expect(find.text('list 1 taps 1'), findsOneWidget);
    await tester.drag(find.byType(ListView), const Offset(0, -500));
    await tester.pumpAndSettle();
    expect(find.text('list 1 row 10'), findsOneWidget);

    unawaited(nav.push(const _ListRoute(2)));
    await _settle(tester);
    unawaited(nav.push(const _ListRoute(3)));
    await _settle(tester);
    expect(
      find.text('list 1 row 10', skipOffstage: false),
      findsNothing,
      reason: 'released',
    );

    nav.pop();
    await _settle(tester);
    nav.pop();
    await _settle(tester);
    expect(find.text('list 1 row 10'), findsOneWidget, reason: 'scroll kept');
    // Scrolled back to the top to check the counter.
    await tester.drag(find.byType(ListView), const Offset(0, 600));
    await tester.pumpAndSettle();
    expect(find.text('list 1 taps 0'), findsOneWidget, reason: 'state not');
  });

  testWidgets('a released page is not a module leaving; closing it is', (
    tester,
  ) async {
    final NavController nav = await _pump(tester);
    for (int i = 1; i <= 4; i++) {
      unawaited(nav.push(_ListRoute(i)));
      await _settle(tester);
    }
    expect(nav.root.debugBuiltPages, 2);
    expect(_ListModule.exits, 0);
    nav.popUntil((route) => route is HomeRoute);
    await _settle(tester);
    expect(nav.root.routes, hasLength(1));
    expect(_ListModule.exits, 1);
  });

  testWidgets('popping straight back to a released page builds it again', (
    tester,
  ) async {
    final NavController nav = await _pump(tester);
    for (int i = 1; i <= 4; i++) {
      unawaited(nav.push(_ListRoute(i)));
      await _settle(tester);
    }
    final int builds = _ListPage.builds[1]!;
    nav.popUntil((route) => route is _ListRoute && route.id == 1);
    await _settle(tester);
    expect(find.text('list 1 taps 0'), findsOneWidget);
    expect(_ListPage.builds[1], greaterThan(builds));
  });

  testWidgets('keepBuilt routes are never released', (tester) async {
    final NavController nav = await _pump(tester);
    unawaited(nav.push(const _KeptRoute()));
    await _settle(tester);
    for (int i = 1; i <= 3; i++) {
      unawaited(nav.push(_ListRoute(i)));
      await _settle(tester);
    }
    expect(
      find.text('list 99 taps 0', skipOffstage: false),
      findsOneWidget,
      reason: 'still built',
    );
    expect(nav.root.debugBuiltPages, 3);
  });
}
