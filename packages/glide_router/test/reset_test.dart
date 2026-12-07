import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:glide_router/glide_router.dart';
import 'package:glide_router/testing.dart';

class _SplashRoute extends NavRoute<void> {
  const _SplashRoute();
}

class _ShellRoute extends NavRoute<void> {
  const _ShellRoute();
}

class _HomeTab extends NavRoute<void> {
  const _HomeTab();
}

class _CardsTab extends NavRoute<void> {
  const _CardsTab();
}

class _DetailRoute extends NavRoute<String> {
  const _DetailRoute(this.id);
  final int id;
}

class _SheetRoute extends NavRoute<String> {
  const _SheetRoute();
}

class _LoginRoute extends NavRoute<void> {
  const _LoginRoute();
}

class _LockRoute extends NavRoute<void> {
  const _LockRoute();
}

class _FlowRoute extends NavRoute<String> {
  const _FlowRoute();
}

class _StepRoute extends NavRoute<void> {
  const _StepRoute();
}

/// When set, the shell redirects to the lock screen.
bool _locked = false;

/// When set, the shell's guard waits for it.
Completer<void>? _slowGuard;

class _Module extends NavModule {
  const _Module();

  @override
  void register(NavRegistry routes) => routes
    ..add<_SplashRoute>((context, _) => const Text('splash'))
    ..addTabs<_ShellRoute>(
      tabs: (_) => const [_HomeTab(), _CardsTab()],
      builder: (context, route, tabs) => Column(
        children: [
          Expanded(child: tabs.view),
          Text('tab ${tabs.index}'),
        ],
      ),
      link: RouteLink('/', decode: (_) => const _ShellRoute()),
      guards: [
        (request) async {
          await _slowGuard?.future;
          return _locked
              ? const GuardResult.redirect(_LockRoute())
              : const GuardResult.allow();
        },
      ],
    )
    ..add<_HomeTab>((context, _) => const Text('home tab'))
    ..add<_CardsTab>(
      (context, _) => const Text('cards tab'),
      link: RouteLink('/cards', decode: (_) => const _CardsTab()),
    )
    ..add<_DetailRoute>((context, route) => Text('detail ${route.id}'))
    ..add<_SheetRoute>(
      (context, _) => const SizedBox(height: 100, child: Text('sheet')),
      presentation: const SheetPresentation(),
    )
    ..add<_LoginRoute>(
      (context, _) => const Text('login'),
      transition: RouteTransitions.fade(),
    )
    ..add<_LockRoute>((context, _) => const Text('lock'))
    ..addFlow<_FlowRoute>((_) => const _StepRoute())
    ..add<_StepRoute>((context, _) => const Text('step'));
}

Future<NavController> _pump(
  WidgetTester tester, {
  NavRoute<Object?> initial = const _ShellRoute(),
}) async {
  final NavController nav = NavController(
    modules: const [_Module()],
    initial: initial,
  );
  addTearDown(nav.dispose);
  await tester.pumpWidget(MaterialApp.router(routerConfig: nav.routerConfig));
  await tester.pumpAndSettle();
  return nav;
}

Nav _navOf(WidgetTester tester, String text) =>
    tester.element(find.text(text)).nav;

void main() {
  setUp(() {
    _locked = false;
    _slowGuard = null;
  });

  testWidgets('from a page inside a tab, the root becomes exactly the new '
      'route; every closed push completes with null, once', (tester) async {
    final NavController nav = await _pump(tester);
    int completions = 0;
    String? result = 'unset';
    unawaited(
      _navOf(tester, 'home tab').push(const _DetailRoute(1)).then((value) {
        completions++;
        result = value;
      }),
    );
    await tester.pumpAndSettle();
    expect(find.text('detail 1'), findsOneWidget);

    await _navOf(tester, 'detail 1').resetTo(const _LoginRoute());
    await tester.pumpAndSettle();
    expect(nav.root.routes, [const _LoginRoute()]);
    expect(find.text('login'), findsOneWidget);
    expect(find.text('home tab'), findsNothing);
    expect(find.text('tab 0'), findsNothing, reason: 'the tabs host went');
    expect(completions, 1);
    expect(result, isNull);
  });

  testWidgets('from a sheet and from a flow', (tester) async {
    final NavController nav = await _pump(tester);
    unawaited(nav.push(const _SheetRoute()));
    await tester.pumpAndSettle();
    await _navOf(tester, 'sheet').resetTo(const _LoginRoute());
    await tester.pumpAndSettle();
    expect(nav.root.routes, [const _LoginRoute()]);

    await nav.resetTo(const _ShellRoute());
    await tester.pumpAndSettle();
    unawaited(nav.push(const _FlowRoute()));
    await tester.pumpAndSettle();
    await _navOf(tester, 'step').resetTo(const _LoginRoute());
    await tester.pumpAndSettle();
    expect(nav.root.routes, [const _LoginRoute()]);
    expect(find.text('step'), findsNothing);
  });

  testWidgets('splash to tabs: the new route hosts the tabs, so tab links '
      'work', (tester) async {
    final NavController nav = await _pump(
      tester,
      initial: const _SplashRoute(),
    );
    expect(find.text('splash'), findsOneWidget);
    await nav.resetTo(const _ShellRoute());
    await tester.pumpAndSettle();
    expect(nav.root.routes, [const _ShellRoute()]);
    expect(find.text('home tab'), findsOneWidget);
    await nav.openLink(Uri.parse('/cards'));
    await tester.pumpAndSettle();
    expect(find.text('cards tab'), findsOneWidget);
    expect(find.text('tab 1'), findsOneWidget);
  });

  testWidgets('guards run; a redirect becomes the only route instead', (
    tester,
  ) async {
    final NavController nav = await _pump(
      tester,
      initial: const _SplashRoute(),
    );
    _locked = true;
    await nav.resetTo(const _ShellRoute());
    await tester.pumpAndSettle();
    expect(nav.root.routes, [const _LockRoute()]);
    expect(find.text('lock'), findsOneWidget);
    expect(find.text('splash'), findsNothing);
  });

  testWidgets('it completes once a waiting guard lets the route in', (
    tester,
  ) async {
    final NavController nav = await _pump(
      tester,
      initial: const _SplashRoute(),
    );
    _slowGuard = Completer<void>();
    bool done = false;
    unawaited(nav.resetTo(const _ShellRoute()).then((_) => done = true));
    await tester.pump();
    expect(done, isFalse);
    expect(nav.root.routes, [const _SplashRoute()]);
    _slowGuard!.complete();
    await tester.pumpAndSettle();
    expect(done, isTrue);
    expect(nav.root.routes, [const _ShellRoute()]);
  });

  testWidgets('the given transition replaces the registered one', (
    tester,
  ) async {
    final List<NavigationEvent> events = [];
    final VoidCallback stop = NavigationMonitor.listen(events.add);
    addTearDown(stop);
    final NavController nav = await _pump(tester);
    await nav.resetTo(
      const _LoginRoute(),
      transition: RouteTransitions.slide(),
    );
    await tester.pumpAndSettle();
    final RouteChanged shown = events.whereType<RouteChanged>().lastWhere(
      (e) => e.route.name == '_LoginRoute',
    );
    expect(shown.route.transition, 'slide');
  });

  test('FakeNav records it and closes what was open', () async {
    final FakeNav nav = FakeNav();
    String? result = 'unset';
    unawaited(nav.push(const _DetailRoute(1)).then((value) => result = value));
    await nav.resetTo(const _LoginRoute());
    await Future<void>.delayed(Duration.zero);
    expect(nav.resets, [const _LoginRoute()]);
    expect(nav.routes, [const _LoginRoute()]);
    expect(result, isNull);
    expect(nav.popped, isEmpty);
  });
}
