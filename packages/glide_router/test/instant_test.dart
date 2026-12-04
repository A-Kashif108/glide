import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:glide_router/glide_router.dart';

import 'helpers.dart';

class _InstantRoute extends NavRoute<void> {
  const _InstantRoute(this.id);
  final int id;
}

final Set<int> _alive = {};

class _Page extends StatefulWidget {
  const _Page(this.id);
  final int id;
  @override
  State<_Page> createState() => _PageState();
}

class _PageState extends State<_Page> {
  @override
  void initState() {
    super.initState();
    _alive.add(widget.id);
  }

  @override
  void dispose() {
    _alive.remove(widget.id);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Text('page ${widget.id}');
}

class _InstantModule extends NavModule {
  const _InstantModule();
  @override
  void register(NavRegistry routes) => routes.add<_InstantRoute>(
    (context, route) => _Page(route.id),
    transition: RouteTransitions.none(),
  );
}

void main() {
  testWidgets('instant pushes and pops dispose every page, one frame each', (
    tester,
  ) async {
    final NavController nav = await pumpNav(
      tester,
      modules: const [TestModule(), _InstantModule()],
    );
    for (int i = 0; i < 30; i++) {
      unawaited(nav.push(_InstantRoute(i)));
      await tester.pump();
      expect(_alive, {i}, reason: 'push $i shows in one frame');
      nav.pop();
      await tester.pump();
      expect(_alive, isEmpty, reason: 'pop $i disposes in one frame');
    }
  });

  testWidgets('router screens know their activity', (tester) async {
    final NavController nav = await pumpNav(tester);
    RouteActivity of(String text) => RouteActivity.listenableOf(
      tester.element(find.text(text, skipOffstage: false)),
    ).value;
    expect(of('home'), RouteActivity.active);
    unawaited(nav.push(const DetailRoute(1)));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 50));
    expect(of('detail 1'), RouteActivity.entering);
    expect(of('home'), RouteActivity.covered);
    await tester.pumpAndSettle();
    expect(of('detail 1'), RouteActivity.active);
    nav.pop();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 50));
    expect(of('detail 1'), RouteActivity.leaving);
    await tester.pumpAndSettle();
    expect(of('home'), RouteActivity.active);
  });
}
