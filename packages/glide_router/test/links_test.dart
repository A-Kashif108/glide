// Pushes are deliberately not awaited: tests pump frames while they run.
// ignore_for_file: unawaited_futures

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:glide_router/glide_router.dart';

import 'helpers.dart';

class Shell extends NavRoute<void> {
  const Shell();
}

class Feed extends NavRoute<void> {
  const Feed();
}

class Search extends NavRoute<void> {
  const Search();
}

class Result extends NavRoute<void> {
  const Result(this.item);
  final int item;
}

class User extends NavRoute<void> {
  const User(this.id);
  final String id;
}

class EditUser extends NavRoute<bool> {
  const EditUser(this.id);
  final String id;
}

class Me extends NavRoute<void> {
  const Me();
}

class Vault extends NavRoute<void> {
  const Vault();
}

class SignIn extends NavRoute<bool> {
  const SignIn();
}

class NotFound extends NavRoute<void> {
  const NotFound();
}

class LazyThing extends NavRoute<void> {
  const LazyThing();
}

class Journey extends NavRoute<void> {
  const Journey();
}

class Leg extends NavRoute<void> {
  const Leg();
}

Completer<GuardResult>? vaultGate;

class LinksModule extends NavModule {
  const LinksModule();

  @override
  void register(NavRegistry routes) {
    routes
      ..addTabs<Shell>(
        tabs: (_) => const [Feed(), Search()],
        builder: (context, route, tabs) => Column(
          children: [
            Expanded(child: tabs.view),
            Text('tab ${tabs.index}'),
          ],
        ),
      )
      ..add<Feed>((context, _) => const Screen('feed'))
      ..add<Search>(
        (context, _) => const Screen('search'),
        link: RouteLink('/search', decode: (_) => const Search()),
      )
      ..add<Result>(
        (context, route) => Screen('result ${route.item}'),
        link: RouteLink(
          '/search/result',
          decode: (args) => Result(args.integer('item')),
          encode: (route) => {'item': '${route.item}'},
          parent: (_) => const Search(),
        ),
      )
      ..add<User>(
        (context, route) => Screen('user ${route.id}'),
        level: NavLevel.root,
        link: RouteLink(
          '/users/:id',
          decode: (args) => User(args['id']),
          encode: (route) => {'id': route.id},
        ),
      )
      ..add<EditUser>(
        (context, route) =>
            SizedBox(height: 200, child: Screen('edit ${route.id}')),
        presentation: const SheetPresentation(),
        link: RouteLink(
          '/users/:id/edit',
          decode: (args) => EditUser(args['id']),
          parent: (route) => User(route.id),
        ),
      )
      ..add<Me>(
        (context, _) => const Screen('me'),
        level: NavLevel.root,
        link: RouteLink('/users/me', decode: (_) => const Me()),
      )
      ..add<Vault>(
        (context, _) => const Screen('vault'),
        level: NavLevel.root,
        guards: [
          (request) =>
              vaultGate?.future ?? const GuardResult.redirect(SignIn()),
        ],
        link: RouteLink('/vault', decode: (_) => const Vault()),
      )
      ..add<SignIn>(
        (context, _) => const SizedBox(height: 200, child: Screen('sign in')),
        presentation: const SheetPresentation(),
      )
      ..addFlow<Journey>(
        (_) => const Leg(),
        presentation: const CoverPresentation(),
      )
      ..add<Leg>((context, _) => const Screen('leg'))
      ..add<NotFound>(
        (context, _) => const Screen('not found'),
        level: NavLevel.root,
      );
  }
}

class LazyLinks extends NavModule {
  LazyLinks();
  int registers = 0;

  @override
  Set<Type> get routeTypes => const {LazyThing};

  @override
  void register(NavRegistry routes) {
    registers++;
    routes.add<LazyThing>(
      (context, _) => const Screen('lazy thing'),
      link: RouteLink('/lazy', decode: (_) => const LazyThing()),
    );
  }
}

Future<NavController> pumpLinks(
  WidgetTester tester, {
  List<NavModule> extra = const [],
}) async {
  vaultGate = null;
  final NavController nav = NavController(
    modules: [const LinksModule(), ...extra],
    initial: const Shell(),
    onUnknownLink: (_) => const NotFound(),
  );
  addTearDown(nav.dispose);
  await tester.pumpWidget(MaterialApp.router(routerConfig: nav.routerConfig));
  await tester.pumpAndSettle();
  return nav;
}

Future<void> open(WidgetTester tester, NavController nav, String link) async {
  nav.openLink(Uri.parse(link));
  await tester.pumpAndSettle();
}

/// A link from the platform, as the engine sends it.
Future<void> platformLink(WidgetTester tester, String location) async {
  await tester.binding.defaultBinaryMessenger.handlePlatformMessage(
    'flutter/navigation',
    const JSONMethodCodec().encodeMethodCall(
      MethodCall('pushRouteInformation', {'location': location}),
    ),
    (_) {},
  );
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('a link builds its parents beneath it', (tester) async {
    final nav = await pumpLinks(tester);
    await open(tester, nav, '/users/42/edit');
    expect(nav.root.routes, [
      isA<Shell>(),
      isA<User>().having((u) => u.id, 'id', '42'),
      isA<EditUser>(),
    ]);
    expect(find.text('edit 42'), findsOneWidget);
    await pressBack(tester);
    expect(find.text('user 42'), findsOneWidget);
    await pressBack(tester);
    expect(find.text('feed'), findsOneWidget);
  });

  testWidgets('a link into a tab opens that tab with the route inside', (
    tester,
  ) async {
    final nav = await pumpLinks(tester);
    await open(tester, nav, '/search/result?item=7');
    expect(find.text('tab 1'), findsOneWidget);
    expect(find.text('result 7'), findsOneWidget);
    expect(nav.visibleStack.routes, [isA<Search>(), isA<Result>()]);
    await pressBack(tester);
    expect(find.text('search'), findsOneWidget);
  });

  testWidgets('a tab\'s own link just opens the tab', (tester) async {
    final nav = await pumpLinks(tester);
    await open(tester, nav, '/search');
    expect(find.text('tab 1'), findsOneWidget);
    expect(nav.visibleStack.routes, [isA<Search>()]);
  });

  testWidgets('literal segments beat parameters', (tester) async {
    final nav = await pumpLinks(tester);
    await open(tester, nav, '/users/me');
    expect(nav.root.routes.last, isA<Me>());
    await open(tester, nav, '/users/ada');
    expect(nav.root.routes.last, isA<User>());
  });

  testWidgets('unknown and malformed links go to the fallback', (tester) async {
    final nav = await pumpLinks(tester);
    await open(tester, nav, '/nowhere');
    expect(find.text('not found'), findsOneWidget);
    await open(tester, nav, '/search/result?item=seven');
    expect(find.text('not found'), findsOneWidget);
    await open(tester, nav, '/search/result'); // missing item
    expect(nav.root.routes.last, isA<NotFound>());
    expect(tester.takeException(), isNull);
  });

  testWidgets('a link replaces what is open; closed pushes get null', (
    tester,
  ) async {
    final nav = await pumpLinks(tester);
    final List<Object?> results = [];
    nav.push(const User('a')).then(results.add);
    await tester.pumpAndSettle();
    await open(tester, nav, '/users/b');
    expect(nav.root.routes, [isA<Shell>(), isA<User>()]);
    expect(find.text('user b'), findsOneWidget);
    expect(results, [null]);
  });

  testWidgets('guards apply to links; events name the pattern', (tester) async {
    final List<NavigationEvent> events = [];
    addTearDown(NavigationMonitor.listen(events.add));
    final nav = await pumpLinks(tester);
    await open(tester, nav, '/vault');
    expect(find.text('vault'), findsNothing);
    expect(find.text('sign in'), findsOneWidget);
    expect(
      events.whereType<LinkOpened>().single.describe(),
      'link   /vault → Vault',
    );
    expect(
      events.whereType<GuardDecided>().single.describe(),
      'guard  Vault redirected to SignIn (link)',
    );
    expect(nav.root.routes.whereType<Vault>(), isEmpty);
  });

  testWidgets('a newer link wins over one still waiting on a guard', (
    tester,
  ) async {
    final nav = await pumpLinks(tester);
    vaultGate = Completer();
    nav.openLink(Uri.parse('/vault'));
    await tester.pump();
    await open(tester, nav, '/users/z');
    vaultGate!.complete(const GuardResult.allow());
    await tester.pumpAndSettle();
    expect(nav.root.routes, [isA<Shell>(), isA<User>()]);
  });

  test('linkTo encodes routes', () {
    final NavController nav = NavController(
      modules: const [LinksModule()],
      initial: const Shell(),
    );
    addTearDown(nav.dispose);
    expect(nav.linkTo(const User('42')), '/users/42');
    expect(nav.linkTo(const Result(3)), '/search/result?item=3');
    expect(() => nav.linkTo(const Feed()), throwsStateError);
  });

  testWidgets('a link from the platform while running, path or full URI', (
    tester,
  ) async {
    final nav = await pumpLinks(tester);
    await platformLink(tester, '/users/7');
    expect(find.text('user 7'), findsOneWidget);
    await platformLink(tester, 'glide://example/users/8/edit');
    expect(find.text('edit 8'), findsOneWidget);
    expect(nav.root.routes, [isA<Shell>(), isA<User>(), isA<EditUser>()]);
  });

  testWidgets('launched with a link (cold start)', (tester) async {
    tester.binding.platformDispatcher.defaultRouteNameTestValue =
        '/search/result?item=4';
    addTearDown(
      tester.binding.platformDispatcher.clearDefaultRouteNameTestValue,
    );
    final nav = await pumpLinks(tester);
    expect(find.text('result 4'), findsOneWidget);
    expect(find.text('tab 1'), findsOneWidget);
    expect(nav.visibleStack.routes, [isA<Search>(), isA<Result>()]);
  });

  testWidgets('launched without a link: the initial route, untouched', (
    tester,
  ) async {
    final nav = await pumpLinks(tester);
    expect(nav.root.routes, [isA<Shell>()]);
    expect(find.text('feed'), findsOneWidget);
  });

  testWidgets('a link registers the lazy module that owns it', (tester) async {
    final LazyLinks lazy = LazyLinks();
    final nav = await pumpLinks(tester, extra: [lazy]);
    expect(lazy.registers, 0);
    await open(tester, nav, '/lazy');
    expect(lazy.registers, 1);
    expect(find.text('lazy thing'), findsOneWidget);
  });

  testWidgets('a link replacing a running flow closes it cleanly', (
    tester,
  ) async {
    final List<NavigationEvent> events = [];
    addTearDown(NavigationMonitor.listen(events.add));
    final nav = await pumpLinks(tester);
    nav.push(const Journey());
    await tester.pumpAndSettle();
    expect(find.text('leg'), findsOneWidget);
    events.clear();
    nav.openLink(Uri.parse('/users/q'));
    // The app comes back to the foreground as the link arrives: everything
    // rebuilds, the closing flow's screen too.
    tester.view.physicalSize = const Size(2400, 1800);
    addTearDown(tester.view.resetPhysicalSize);
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(nav.root.routes, [isA<Shell>(), isA<User>()]);
    // The flow is removed as a whole; its step isn't "popped".
    expect(
      events.whereType<RouteChanged>().where(
        (e) => e.action == NavigationAction.pop,
      ),
      isEmpty,
    );
  });
}
