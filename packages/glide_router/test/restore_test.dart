// Pushes are deliberately not awaited: tests pump frames while they run.
// ignore_for_file: unawaited_futures

import 'package:flutter/material.dart';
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

class Edit extends NavRoute<bool> {
  const Edit(this.id);
  final String id;
}

class Unlinked extends NavRoute<void> {
  const Unlinked();
}

class Secret extends NavRoute<void> {
  const Secret();
}

bool secretAllowed = true;

class RestoreModule extends NavModule {
  const RestoreModule();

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
          '/search/:item',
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
      ..add<Edit>(
        (context, route) =>
            SizedBox(height: 200, child: Screen('edit ${route.id}')),
        presentation: const SheetPresentation(),
        link: RouteLink(
          '/users/:id/edit',
          decode: (args) => Edit(args['id']),
          encode: (route) => {'id': route.id},
          parent: (route) => User(route.id),
        ),
      )
      ..add<Unlinked>(
        (context, _) => const Screen('unlinked'),
        level: NavLevel.root,
      )
      ..add<Secret>(
        (context, _) => const Screen('secret'),
        level: NavLevel.root,
        guards: [
          (_) => secretAllowed
              ? const GuardResult.allow()
              : const GuardResult.block(),
        ],
        link: RouteLink('/secret', decode: (_) => const Secret()),
      );
  }
}

/// The app, creating its controller in its state: a restart makes a fresh
/// one, as a killed and relaunched app would.
class RestorableApp extends StatefulWidget {
  const RestorableApp({super.key});

  @override
  State<RestorableApp> createState() => RestorableAppState();
}

class RestorableAppState extends State<RestorableApp> {
  final NavController nav = NavController(
    modules: const [RestoreModule()],
    initial: const Shell(),
  );

  @override
  void dispose() {
    nav.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => MaterialApp.router(
    restorationScopeId: 'app',
    routerConfig: nav.routerConfig,
  );
}

NavController navIn(WidgetTester tester) =>
    tester.state<RestorableAppState>(find.byType(RestorableApp)).nav;

Future<NavController> pumpRestorable(WidgetTester tester) async {
  secretAllowed = true;
  await tester.pumpWidget(
    const RootRestorationScope(restorationId: 'root', child: RestorableApp()),
  );
  await tester.pumpAndSettle();
  return navIn(tester);
}

Future<NavController> restart(WidgetTester tester) async {
  final NavController before = navIn(tester);
  await tester.restartAndRestore();
  await tester.pumpAndSettle();
  final NavController after = navIn(tester);
  expect(after, isNot(same(before))); // really a fresh controller
  return after;
}

void main() {
  testWidgets('the root stack comes back', (tester) async {
    NavController nav = await pumpRestorable(tester);
    nav.push(const User('42'));
    await tester.pumpAndSettle();
    navOf(tester, 'user 42').push(const Edit('42'));
    await tester.pumpAndSettle();

    nav = await restart(tester);
    expect(nav.root.routes, [
      isA<Shell>(),
      isA<User>().having((u) => u.id, 'id', '42'),
      isA<Edit>(),
    ]);
    expect(find.text('edit 42'), findsOneWidget);
  });

  testWidgets('the open tab and its stack come back', (tester) async {
    NavController nav = await pumpRestorable(tester);
    await nav.openLink(Uri.parse('/search/7'));
    await tester.pumpAndSettle();
    expect(find.text('result 7'), findsOneWidget);

    nav = await restart(tester);
    expect(find.text('tab 1'), findsOneWidget);
    expect(find.text('result 7'), findsOneWidget);
    expect(nav.visibleStack.routes, [isA<Search>(), isA<Result>()]);
  });

  testWidgets('restoring stops at a route without a link', (tester) async {
    NavController nav = await pumpRestorable(tester);
    nav.push(const User('a'));
    await tester.pumpAndSettle();
    nav.push(const Unlinked());
    await tester.pumpAndSettle();
    nav.push(const User('b'));
    await tester.pumpAndSettle();

    nav = await restart(tester);
    expect(nav.root.routes, [
      isA<Shell>(),
      isA<User>().having((u) => u.id, 'id', 'a'),
    ]);
  });

  testWidgets('a route its guard no longer allows stays closed', (
    tester,
  ) async {
    NavController nav = await pumpRestorable(tester);
    nav.push(const Secret());
    await tester.pumpAndSettle();
    secretAllowed = false;

    nav = await restart(tester);
    expect(nav.root.routes, [isA<Shell>()]);
    expect(find.text('secret'), findsNothing);
  });

  testWidgets('no restoration scope: nothing is saved, nothing breaks', (
    tester,
  ) async {
    final NavController nav = await pumpNav(tester);
    nav.push(const DetailRoute(1));
    await tester.pumpAndSettle();
    expect(find.text('detail 1'), findsOneWidget);
  });
}
