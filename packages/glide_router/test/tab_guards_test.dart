import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:glide_router/glide_router.dart';

class _ShellRoute extends NavRoute<void> {
  const _ShellRoute();
}

class _HomeTab extends NavRoute<void> {
  const _HomeTab();
}

class _CardsTab extends NavRoute<void> {
  const _CardsTab();
}

class _CardRoute extends NavRoute<void> {
  const _CardRoute(this.id);
  final int id;
}

class _DetailRoute extends NavRoute<void> {
  const _DetailRoute();
}

class _LockRoute extends NavRoute<void> {
  const _LockRoute();
}

enum _Lock { open, block, redirect }

/// How the cards tab's guard answers.
_Lock _lock = _Lock.open;

/// When set, the cards tab's guard waits for it before answering.
Completer<void>? _slow;

NavTabsState? _tabs;

class _Module extends NavModule {
  const _Module();

  @override
  void register(NavRegistry routes) => routes
    ..addTabs<_ShellRoute>(
      tabs: (_) => const [_HomeTab(), _CardsTab()],
      builder: (context, route, tabs) {
        _tabs = tabs;
        return Column(
          children: [
            Expanded(child: tabs.view),
            Row(
              children: [
                TextButton(
                  onPressed: () => tabs.select(0),
                  child: const Text('Home'),
                ),
                TextButton(
                  onPressed: () => tabs.select(1),
                  child: const Text('Cards'),
                ),
              ],
            ),
          ],
        );
      },
    )
    ..add<_HomeTab>((context, _) => const Text('home tab'))
    ..add<_CardsTab>(
      (context, _) => const Text('cards tab'),
      link: RouteLink('/cards', decode: (_) => const _CardsTab()),
      guards: [
        (request) async {
          await _slow?.future;
          return switch (_lock) {
            _Lock.open => const GuardResult.allow(),
            _Lock.block => const GuardResult.block(),
            _Lock.redirect => const GuardResult.redirect(_LockRoute()),
          };
        },
      ],
    )
    ..add<_CardRoute>(
      (context, route) => Text('card ${route.id}'),
      link: RouteLink(
        '/cards/:id',
        decode: (args) => _CardRoute(args.integer('id')),
        parent: (_) => const _CardsTab(),
      ),
    )
    ..add<_DetailRoute>(
      (context, _) => const Text('detail'),
      level: NavLevel.root,
    )
    ..add<_LockRoute>((context, _) => const Text('lock'), level: NavLevel.root);
}

/// Guards that answer at once, unless [_slow] is set: the guard above is
/// async, so make synchronous answers synchronous by not awaiting when
/// there is nothing to wait for.
Future<NavController> _pump(WidgetTester tester) async {
  final NavController nav = NavController(
    modules: const [_Module()],
    initial: const _ShellRoute(),
  );
  addTearDown(nav.dispose);
  await tester.pumpWidget(MaterialApp.router(routerConfig: nav.routerConfig));
  await tester.pumpAndSettle();
  return nav;
}

void main() {
  setUp(() {
    _lock = _Lock.open;
    _slow = null;
    _tabs = null;
  });

  testWidgets('select: allowed switches and completes with true', (
    tester,
  ) async {
    await _pump(tester);
    bool? switched;
    unawaited(_tabs!.select(1).then((value) => switched = value));
    await tester.pumpAndSettle();
    expect(switched, isTrue);
    expect(_tabs!.index, 1);
    expect(find.text('cards tab'), findsOneWidget);
  });

  testWidgets('select: blocked changes nothing and completes with false; '
      'the guard is reported', (tester) async {
    final List<NavigationEvent> events = [];
    final VoidCallback stop = NavigationMonitor.listen(events.add);
    addTearDown(stop);
    await _pump(tester);
    _lock = _Lock.block;
    bool? switched;
    unawaited(_tabs!.select(1).then((value) => switched = value));
    await tester.pumpAndSettle();
    expect(switched, isFalse);
    expect(_tabs!.index, 0);
    expect(find.text('home tab'), findsOneWidget);
    expect(events.whereType<GuardDecided>(), isNotEmpty);
  });

  testWidgets('select: redirected opens the redirect target, the tab stays', (
    tester,
  ) async {
    final NavController nav = await _pump(tester);
    _lock = _Lock.redirect;
    bool? switched;
    unawaited(_tabs!.select(1).then((value) => switched = value));
    await tester.pumpAndSettle();
    expect(switched, isFalse);
    expect(_tabs!.index, 0);
    expect(find.text('lock'), findsOneWidget);
    expect(nav.root.routes.last, const _LockRoute());
  });

  testWidgets('a tap on a tab bar button goes through the same guards', (
    tester,
  ) async {
    await _pump(tester);
    _lock = _Lock.block;
    await tester.tap(find.text('Cards'));
    await tester.pumpAndSettle();
    expect(_tabs!.index, 0);
    _lock = _Lock.open;
    await tester.tap(find.text('Cards'));
    await tester.pumpAndSettle();
    expect(_tabs!.index, 1);
  });

  testWidgets('an async guard on a tab switch: it switches once the guard '
      'allows it, and a newer select wins over a waiting one', (tester) async {
    await _pump(tester);
    _slow = Completer<void>();
    bool? first;
    unawaited(_tabs!.select(1).then((value) => first = value));
    await tester.pump();
    expect(_tabs!.index, 0, reason: 'waiting on the guard');
    _slow!.complete();
    await tester.pumpAndSettle();
    expect(first, isTrue);
    expect(_tabs!.index, 1);

    // Back to home, then select cards (slow) and home again before the
    // guard answers: home wins.
    await _tabs!.select(0);
    await tester.pumpAndSettle();
    _slow = Completer<void>();
    bool? stale;
    unawaited(_tabs!.select(1).then((value) => stale = value));
    await tester.pump();
    unawaited(_tabs!.select(0));
    _slow!.complete();
    await tester.pumpAndSettle();
    expect(stale, isFalse);
    expect(_tabs!.index, 0);
  });

  testWidgets('back to the first tab passes its guards too', (tester) async {
    final NavController nav = await _pump(tester);
    await _tabs!.select(1);
    await tester.pumpAndSettle();
    expect(_tabs!.index, 1);
    // Home has no guard; back switches to it.
    expect(await nav.maybePop(), isTrue);
    await tester.pumpAndSettle();
    expect(_tabs!.index, 0);
  });

  testWidgets('a link naming a guarded tab: blocked, nothing changes at all', (
    tester,
  ) async {
    final NavController nav = await _pump(tester);
    unawaited(nav.push(const _DetailRoute()));
    await tester.pumpAndSettle();
    _lock = _Lock.block;
    await nav.openLink(Uri.parse('/cards/3'));
    await tester.pumpAndSettle();
    expect(nav.root.routes, [const _ShellRoute(), const _DetailRoute()]);
    expect(_tabs!.index, 0);
    expect(find.text('card 3'), findsNothing);
  });

  testWidgets('a link that first resets the root to the tabs host, then is '
      'redirected by the tab guard: the lock opens, nothing lands beneath it', (
    tester,
  ) async {
    final NavController nav = await _pump(tester);
    unawaited(nav.push(const _DetailRoute()));
    await tester.pumpAndSettle();
    _lock = _Lock.redirect;
    await nav.openLink(Uri.parse('/cards/3'));
    await tester.pumpAndSettle();
    expect(nav.root.routes, [const _ShellRoute(), const _LockRoute()]);
    expect(find.text('lock'), findsOneWidget);
    expect(find.text('card 3', skipOffstage: false), findsNothing);
    expect(_tabs!.index, 0, reason: 'the guarded tab was not selected');
  });

  testWidgets('a link naming a tab, with an async guard, opens once allowed', (
    tester,
  ) async {
    final NavController nav = await _pump(tester);
    _slow = Completer<void>();
    final Future<void> opening = nav.openLink(Uri.parse('/cards/3'));
    await tester.pump();
    expect(_tabs!.index, 0);
    _slow!.complete();
    await opening;
    await tester.pumpAndSettle();
    expect(_tabs!.index, 1);
    expect(find.text('card 3'), findsOneWidget);
  });
}
