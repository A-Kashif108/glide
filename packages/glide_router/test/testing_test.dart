import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:glide_router/glide_router.dart';
import 'package:glide_router/testing.dart';

import 'helpers.dart';

class _Opener extends StatelessWidget {
  const _Opener();

  @override
  Widget build(BuildContext context) => TextButton(
    onPressed: () async {
      final bool? followed = await context.nav.push(
        const DetailRoute(5),
        origin: const Rect.fromLTWH(1, 2, 3, 4),
      );
      if (context.mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('followed: $followed')));
      }
    },
    child: const Text('open'),
  );
}

void main() {
  testWidgets('FakeNav records pushes and hands back results', (tester) async {
    final FakeNav nav = FakeNav();
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: NavScope(nav: nav, child: const _Opener()),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    expect(nav.pushed.single, isA<DetailRoute>().having((r) => r.id, 'id', 5));
    expect(nav.origins[nav.pushed.single], const Rect.fromLTWH(1, 2, 3, 4));
    nav.completeTop(true);
    await tester.pump();
    expect(find.text('followed: true'), findsOneWidget);
    expect(nav.routes, isEmpty);
  });

  test('FakeNav works without widgets, for blocs and services', () async {
    final FakeNav nav = FakeNav([const HomeRoute()]);
    final Future<bool?> result = nav.push(const DetailRoute(1));
    await nav.maybePop(false);
    expect(await result, isFalse);
    expect(nav.routes, [isA<HomeRoute>()]);
    nav.popUntil((route) => route is HomeRoute);
    expect(nav.routes, [isA<HomeRoute>()]);
  });

  test('missingRoutes names what no module registers', () {
    final NavController controller = NavController(
      modules: const [TestModule()],
      initial: const HomeRoute(),
    );
    addTearDown(controller.dispose);
    expect(missingRoutes(controller, [DetailRoute, UnregisteredRoute]), [
      UnregisteredRoute,
    ]);
  });
}
