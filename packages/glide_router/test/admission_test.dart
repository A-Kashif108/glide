// Pushes are deliberately not awaited: tests pump frames while they run.
// ignore_for_file: unawaited_futures

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:glide_router/glide_router.dart';
import 'package:glide_router/testing.dart';

import 'helpers.dart';

class VaultRoute extends NavRoute<void> {
  const VaultRoute();
}

class LoginRoute extends NavRoute<bool> {
  const LoginRoute();
}

class LoopA extends NavRoute<void> {
  const LoopA();
}

class LoopB extends NavRoute<void> {
  const LoopB();
}

/// Signed in or not, for guards.
final ValueNotifier<bool> signedIn = ValueNotifier(false);

GuardResult requireSignIn(GuardRequest request) => signedIn.value
    ? const GuardResult.allow()
    : const GuardResult.redirect(LoginRoute());

class VaultModule extends NavModule {
  VaultModule({this.lazy = false, this.setup});

  final bool lazy;
  final Future<void> Function()? setup;
  int registers = 0;
  int enters = 0;
  int exits = 0;
  final List<String> order = [];

  @override
  Set<Type> get routeTypes => lazy ? const {VaultRoute} : const {};

  @override
  List<NavGuard> get guards => [
    (request) {
      order.add('module');
      return const GuardResult.allow();
    },
  ];

  @override
  FutureOr<void> onEnter() {
    enters++;
    return setup?.call();
  }

  @override
  void onExit() => exits++;

  @override
  void register(NavRegistry routes) {
    registers++;
    routes
      ..add<VaultRoute>(
        (context, _) => const Screen('vault'),
        guards: [
          (request) {
            order.add('route');
            return requireSignIn(request);
          },
        ],
      )
      ..add<LoginRoute>(
        (context, _) => const Screen('login'),
        presentation: const SheetPresentation(),
      )
      ..add<LoopA>(
        (context, _) => const Screen('a'),
        guards: [(_) => const GuardResult.redirect(LoopB())],
      )
      ..add<LoopB>(
        (context, _) => const Screen('b'),
        guards: [(_) => const GuardResult.redirect(LoopA())],
      );
  }
}

Future<NavController> pumpVault(
  WidgetTester tester, {
  VaultModule? module,
  List<NavGuard> appGuards = const [],
}) async {
  signedIn.value = false;
  builds.clear();
  final NavController nav = NavController(
    modules: [const TestModule(), module ?? VaultModule()],
    initial: const HomeRoute(),
    guards: appGuards,
    refreshGuards: signedIn,
  );
  addTearDown(nav.dispose);
  await tester.pumpWidget(MaterialApp.router(routerConfig: nav.routerConfig));
  return nav;
}

List<Object?> watch<T>(Future<T> future) {
  final List<Object?> values = [];
  future.then(values.add);
  return values;
}

void main() {
  group('guards', () {
    testWidgets('allow: app, then module, then route', (tester) async {
      final VaultModule module = VaultModule();
      final nav = await pumpVault(
        tester,
        module: module,
        appGuards: [
          (request) {
            module.order.add('app');
            return const GuardResult.allow();
          },
        ],
      );
      signedIn.value = true;
      nav.push(const VaultRoute());
      await tester.pumpAndSettle();
      expect(module.order, ['app', 'module', 'route']);
      expect(find.text('vault'), findsOneWidget);
    });

    testWidgets('a synchronous guard keeps the push in the same frame', (
      tester,
    ) async {
      final nav = await pumpVault(tester);
      signedIn.value = true;
      nav.push(const VaultRoute());
      expect(nav.root.routes.last, isA<VaultRoute>());
    });

    testWidgets('redirect opens the target; the original push gets null', (
      tester,
    ) async {
      final nav = await pumpVault(tester);
      final List<NavigationEvent> events = [];
      addTearDown(NavigationMonitor.listen(events.add));
      final results = watch(nav.push(const VaultRoute()));
      await tester.pumpAndSettle();
      expect(find.text('login'), findsOneWidget);
      expect(find.text('vault'), findsNothing);
      expect(results, [null]);
      expect(
        events.whereType<GuardDecided>().single.describe(),
        'guard  VaultRoute redirected to LoginRoute',
      );
    });

    testWidgets('block: nothing opens', (tester) async {
      final nav = await pumpVault(
        tester,
        appGuards: [(_) => const GuardResult.block()],
      );
      final results = watch(nav.push(const DetailRoute(1)));
      await tester.pumpAndSettle();
      expect(find.text('detail 1'), findsNothing);
      expect(results, [null]);
    });

    testWidgets('a guard can sign in first, then let the route open', (
      tester,
    ) async {
      final nav = await pumpVault(
        tester,
        appGuards: [
          (request) async {
            if (request.route is! VaultRoute || signedIn.value) {
              return const GuardResult.allow();
            }
            final bool? ok = await request.nav.push(const LoginRoute());
            if (ok == true) signedIn.value = true;
            return ok == true
                ? const GuardResult.allow()
                : const GuardResult.block();
          },
        ],
      );
      final results = watch(nav.push(const VaultRoute()));
      await tester.pumpAndSettle();
      expect(find.text('login'), findsOneWidget);
      navOf(tester, 'login').pop(true);
      await tester.pumpAndSettle();
      expect(find.text('vault'), findsOneWidget);
      navOf(tester, 'vault').pop();
      await tester.pumpAndSettle();
      expect(results, [null]);
    });

    testWidgets('redirect loops fail, naming the routes', (tester) async {
      final nav = await pumpVault(tester);
      expect(
        () => nav.push(const LoopA()),
        throwsA(
          isA<StateError>().having(
            (e) => e.message,
            'message',
            startsWith('Guards keep redirecting: LoopA → LoopB → LoopA'),
          ),
        ),
      );
    });

    testWidgets('signing out closes guarded routes and what is above them', (
      tester,
    ) async {
      final nav = await pumpVault(tester);
      signedIn.value = true;
      final vault = watch(nav.push(const VaultRoute()));
      await tester.pumpAndSettle();
      final above = watch(navOf(tester, 'vault').push(const DetailRoute(1)));
      await tester.pumpAndSettle();

      signedIn.value = false; // refreshGuards
      await tester.pumpAndSettle();
      expect(nav.root.routes, [isA<HomeRoute>(), isA<LoginRoute>()]);
      expect(vault, [null]);
      expect(above, [null]);
    });

    group('while a guard waits', () {
      late Completer<GuardResult> gate;
      List<NavGuard> waiting() => [
        (request) => request.route is DetailRoute
            ? gate.future
            : const GuardResult.allow(),
      ];

      testWidgets('nothing shows; then it opens', (tester) async {
        gate = Completer();
        final nav = await pumpVault(tester, appGuards: waiting());
        nav.push(const DetailRoute(1));
        await tester.pumpAndSettle();
        expect(find.text('detail 1'), findsNothing);
        gate.complete(const GuardResult.allow());
        await tester.pumpAndSettle();
        expect(find.text('detail 1'), findsOneWidget);
      });

      testWidgets('a double tap opens it once; both get its result', (
        tester,
      ) async {
        gate = Completer();
        final nav = await pumpVault(tester, appGuards: waiting());
        final Nav home = navOf(tester, 'home');
        final first = watch(home.push(const DetailRoute(1)));
        final second = watch(home.push(const DetailRoute(1)));
        gate.complete(const GuardResult.allow());
        await tester.pumpAndSettle();
        expect(nav.root.routes.whereType<DetailRoute>(), hasLength(1));
        navOf(tester, 'detail 1').pop(true);
        await tester.pumpAndSettle();
        expect(first, [true]);
        expect(second, [true]);
      });

      testWidgets('the controller goes away: the push gets null', (
        tester,
      ) async {
        gate = Completer();
        final nav = await pumpVault(tester, appGuards: waiting());
        final results = watch(nav.push(const DetailRoute(1)));
        await tester.pumpWidget(const SizedBox());
        nav.dispose();
        gate.complete(const GuardResult.allow());
        await tester.pump();
        expect(results, [null]);
      });
    });
  });

  group('lazy modules', () {
    testWidgets('register on first use, not at startup', (tester) async {
      final VaultModule module = VaultModule(lazy: true);
      final nav = await pumpVault(tester, module: module);
      expect(module.registers, 0);
      expect(nav.registry.isRegistered(VaultRoute), isTrue);
      expect(missingRoutes(nav, [VaultRoute]), isEmpty);
      signedIn.value = true;
      nav.push(const VaultRoute());
      await tester.pumpAndSettle();
      expect(module.registers, 1);
      expect(find.text('vault'), findsOneWidget);
    });

    test('startup registers only the eager modules', () {
      final List<VaultLike> lazy = [for (int i = 0; i < 50; i++) VaultLike(i)];
      final NavController nav = NavController(
        modules: [const TestModule(), ...lazy],
        initial: const HomeRoute(),
      );
      addTearDown(nav.dispose);
      expect(nav.registry.registeredModules, 1);
      expect(lazy.where((m) => m.registered), isEmpty);
    });

    test('a lazy module must register what it declares', () {
      final NavController nav = NavController(
        modules: [const TestModule(), const Liar()],
        initial: const HomeRoute(),
      );
      addTearDown(nav.dispose);
      expect(
        () => nav.push(const VaultRoute()),
        throwsA(
          isA<StateError>().having(
            (e) => e.message,
            'message',
            "Liar declares VaultRoute in routeTypes but doesn't register it.",
          ),
        ),
      );
    });

    testWidgets('onEnter is awaited before the first screen opens', (
      tester,
    ) async {
      final Completer<void> setup = Completer();
      final VaultModule module = VaultModule(
        lazy: true,
        setup: () => setup.future,
      );
      final nav = await pumpVault(tester, module: module);
      signedIn.value = true;
      nav.push(const VaultRoute());
      await tester.pumpAndSettle();
      expect(module.enters, 1);
      expect(find.text('vault'), findsNothing);
      setup.complete();
      await tester.pumpAndSettle();
      expect(find.text('vault'), findsOneWidget);
    });

    testWidgets('onExit runs after the last screen has animated away; the '
        'next push enters again', (tester) async {
      final VaultModule module = VaultModule(lazy: true);
      final nav = await pumpVault(tester, module: module);
      signedIn.value = true;
      nav.push(const VaultRoute());
      await tester.pumpAndSettle();
      navOf(tester, 'vault').pop();
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 100));
      expect(find.text('vault'), findsOneWidget); // still animating out
      expect(module.exits, 0);
      await tester.pumpAndSettle();
      expect(module.exits, 1);
      nav.push(const VaultRoute());
      await tester.pumpAndSettle();
      expect(module.enters, 2);
    });
  });
}

class VaultLike extends NavModule {
  VaultLike(this.index);
  final int index;
  bool registered = false;

  @override
  String get name => 'VaultLike$index';

  @override
  Set<Type> get routeTypes => {_nested<Null>(index)};

  @override
  void register(NavRegistry routes) => registered = true;
}

/// A distinct type per depth (`_Box<_Box<...>>`), standing for 50 route
/// types without declaring 50 classes.
Type _nested<T>(int depth) => depth == 0 ? T : _nested<_Box<T>>(depth - 1);

class _Box<T> {}

class Liar extends NavModule {
  const Liar();

  @override
  Set<Type> get routeTypes => const {VaultRoute};

  @override
  void register(NavRegistry routes) {}
}
