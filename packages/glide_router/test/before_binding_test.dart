// No widget test here, so no binding exists, as in an app's `main` before
// `runApp`.

import 'package:flutter_test/flutter_test.dart';
import 'package:glide_router/glide_router.dart';

import 'helpers.dart';

class _Module extends NavModule {
  const _Module();

  @override
  void register(NavRegistry routes) =>
      routes.add<HomeRoute>((context, _) => const Screen('home'));
}

void main() {
  test('a controller can be built in main, before runApp, while the '
      'navigation log listens', () {
    final stop = NavigationMonitor.logToConsole(printer: (_) {});
    addTearDown(stop);
    final NavController nav = NavController(
      modules: const [_Module()],
      initial: const HomeRoute(),
    );
    addTearDown(nav.dispose);
    expect(nav.root.routes.single, isA<HomeRoute>());
  });
}
