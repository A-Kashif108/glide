import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:glide_router/glide_router.dart';
import 'package:glide_router/testing.dart';

import 'helpers.dart';

class _UserRoute extends NavRoute<String> {
  const _UserRoute(this.id, {this.ref});
  final int id;
  final String? ref;
}

class _LockedRoute extends NavRoute<void> {
  const _LockedRoute();
}

class _LazyRoute extends NavRoute<void> {
  const _LazyRoute();
}

bool _locked = false;

class _LinkModule extends NavModule {
  const _LinkModule();

  @override
  void register(NavRegistry routes) => routes
    ..add<_UserRoute>(
      (context, route) => Text('user ${route.id} ${route.ref ?? '-'}'),
      link: RouteLink(
        '/users/:id',
        decode: (args) =>
            _UserRoute(args.integer('id'), ref: args.optional('ref')),
        parent: (_) => const DetailRoute(1),
      ),
    )
    ..add<_LockedRoute>(
      (context, _) => const Text('locked'),
      link: RouteLink('/locked', decode: (_) => const _LockedRoute()),
      guards: [
        (request) => _locked
            ? const GuardResult.redirect(DetailRoute(9))
            : const GuardResult.allow(),
      ],
    );
}

class _LazyModule extends NavModule {
  const _LazyModule();

  static int registered = 0;

  @override
  Set<Type> get routeTypes => const {_LazyRoute};

  @override
  void register(NavRegistry routes) {
    registered++;
    routes.add<_LazyRoute>(
      (context, _) => const Text('lazy'),
      link: RouteLink('/lazy', decode: (_) => const _LazyRoute()),
    );
  }
}

Future<NavController> _pump(WidgetTester tester) async {
  final NavController nav = NavController(
    modules: const [TestModule(), _LinkModule(), _LazyModule()],
    initial: const HomeRoute(),
    onUnknownLink: (_) => const DetailRoute(404),
  );
  addTearDown(nav.dispose);
  await tester.pumpWidget(MaterialApp.router(routerConfig: nav.routerConfig));
  return nav;
}

void main() {
  setUp(() {
    _locked = false;
    _LazyModule.registered = 0;
  });

  testWidgets('resolveLink names the routes, parents first, query included, '
      'without opening anything', (tester) async {
    final NavController nav = await _pump(tester);
    final List<NavRoute<Object?>>? routes = nav.resolveLink(
      Uri.parse('/users/7?ref=campaign'),
    );
    expect(routes, hasLength(2));
    expect(routes!.first, isA<DetailRoute>());
    final _UserRoute user = routes.last as _UserRoute;
    expect(user.id, 7);
    expect(user.ref, 'campaign');
    expect(nav.routes, [const HomeRoute()], reason: 'nothing opened');
  });

  testWidgets('resolveLink is null for links no route takes, with no '
      'fallback', (tester) async {
    final NavController nav = await _pump(tester);
    expect(nav.resolveLink(Uri.parse('/nowhere')), isNull);
    expect(nav.resolveLink(Uri.parse('/users/not-a-number')), isNull);
  });

  testWidgets('resolveLink registers lazy modules to find their links', (
    tester,
  ) async {
    final NavController nav = await _pump(tester);
    expect(_LazyModule.registered, 0);
    expect(nav.resolveLink(Uri.parse('/lazy'))?.single, isA<_LazyRoute>());
    expect(_LazyModule.registered, 1);
  });

  testWidgets('pushLink pushes the target on top of what is open, without '
      'its parents, and returns its result', (tester) async {
    final NavController nav = await _pump(tester);
    unawaited(nav.push(const DetailRoute(1)));
    await tester.pumpAndSettle();
    String? result;
    final Future<Object?>? pushed = nav.pushLink(Uri.parse('/users/3'));
    expect(pushed, isNotNull);
    unawaited(pushed!.then((value) => result = value as String?));
    await tester.pumpAndSettle();
    expect(nav.routes, [
      const HomeRoute(),
      isA<DetailRoute>(),
      isA<_UserRoute>(),
    ]);
    expect(find.text('user 3 -'), findsOneWidget);
    nav.pop('done');
    await tester.pumpAndSettle();
    expect(result, 'done');
  });

  testWidgets('pushLink with replace replaces the top route', (tester) async {
    final NavController nav = await _pump(tester);
    unawaited(nav.push(const DetailRoute(1)));
    await tester.pumpAndSettle();
    unawaited(nav.pushLink(Uri.parse('/users/4'), replace: true));
    await tester.pumpAndSettle();
    expect(nav.routes, [const HomeRoute(), isA<_UserRoute>()]);
  });

  testWidgets('pushLink with a link no route takes returns null and changes '
      'nothing (no onUnknownLink)', (tester) async {
    final NavController nav = await _pump(tester);
    expect(nav.pushLink(Uri.parse('/nowhere')), isNull);
    await tester.pumpAndSettle();
    expect(nav.routes, [const HomeRoute()]);
  });

  testWidgets('pushLink runs the route guards', (tester) async {
    final NavController nav = await _pump(tester);
    _locked = true;
    unawaited(nav.pushLink(Uri.parse('/locked')));
    await tester.pumpAndSettle();
    expect(find.text('locked'), findsNothing);
    expect(find.text('detail 9'), findsOneWidget);
  });

  testWidgets('a screen links through context.nav like the controller', (
    tester,
  ) async {
    final NavController nav = await _pump(tester);
    final Nav screenNav = tester.element(find.text('home')).nav;
    expect(screenNav.resolveLink(Uri.parse('/users/1')), isNotNull);
    unawaited(screenNav.pushLink(Uri.parse('/users/1')));
    await tester.pumpAndSettle();
    expect(nav.routes.last, isA<_UserRoute>());
    await screenNav.openLink(Uri.parse('/users/2'));
    await tester.pumpAndSettle();
    expect(nav.routes, [
      const HomeRoute(),
      isA<DetailRoute>(),
      isA<_UserRoute>(),
    ], reason: 'opened in place of what was open, parents beneath');
  });

  testWidgets('pushed links are reported as pushed', (tester) async {
    final List<NavigationEvent> events = [];
    final VoidCallback stop = NavigationMonitor.listen(events.add);
    addTearDown(stop);
    final NavController nav = await _pump(tester);
    unawaited(nav.pushLink(Uri.parse('/users/5')));
    await tester.pumpAndSettle();
    final LinkOpened opened = events.whereType<LinkOpened>().single;
    expect(opened.pushed, isTrue);
    expect(opened.pattern, '/users/:id');
  });

  test('FakeNav pushes links through its resolver', () async {
    final FakeNav nav = FakeNav()
      ..linkResolver = (link) =>
          link.path == '/users/1' ? [const _UserRoute(1)] : null;
    expect(nav.pushLink(Uri.parse('/nowhere')), isNull);
    unawaited(nav.pushLink(Uri.parse('/users/1')));
    expect(nav.pushed.single, isA<_UserRoute>());
    expect(nav.pushedLinks, hasLength(2));
  });
}
