import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:glide_router/glide_router.dart';

class HomeRoute extends NavRoute<void> {
  const HomeRoute();
}

class DetailRoute extends NavRoute<bool> {
  const DetailRoute(this.id);
  final int id;
}

class SheetRoute extends NavRoute<String> {
  const SheetRoute();
}

class UnregisteredRoute extends NavRoute<void> {
  const UnregisteredRoute();
}

/// Counts builds per label.
final Map<String, int> builds = {};

class Screen extends StatelessWidget {
  const Screen(this.label, {super.key});

  final String label;

  @override
  Widget build(BuildContext context) {
    builds[label] = (builds[label] ?? 0) + 1;
    return Material(child: Center(child: Text(label)));
  }
}

class TestModule extends NavModule {
  const TestModule();

  @override
  void register(NavRegistry routes) {
    routes
      ..add<HomeRoute>((context, _) => const Screen('home'))
      ..add<DetailRoute>(
        (context, route) => Screen('detail ${route.id}'),
        transition: RouteTransitions.slide(),
      )
      ..add<SheetRoute>(
        (context, _) => const SizedBox(height: 200, child: Screen('sheet')),
        presentation: const SheetPresentation(),
      );
  }
}

Future<NavController> pumpNav(
  WidgetTester tester, {
  List<NavModule> modules = const [TestModule()],
  NavRoute<Object?> initial = const HomeRoute(),
  List<NavGuard> guards = const [],
}) async {
  builds.clear();
  final NavController nav = NavController(
    modules: modules,
    initial: initial,
    guards: guards,
  );
  addTearDown(nav.dispose);
  await tester.pumpWidget(MaterialApp.router(routerConfig: nav.routerConfig));
  return nav;
}

/// The [Nav] of the screen showing [text].
Nav navOf(WidgetTester tester, String text) =>
    tester.element(find.text(text)).nav;

/// Sends an Android predictive back event the way the engine does.
Future<void> sendBackGesture(
  WidgetTester tester,
  String method, [
  double progress = 0,
]) async {
  final ByteData message = const StandardMethodCodec().encodeMethodCall(
    MethodCall(
      method,
      method == 'startBackGesture' || method == 'updateBackGestureProgress'
          ? <String, dynamic>{
              'touchOffset': <double>[5, 300],
              'progress': progress,
              'swipeEdge': 0,
            }
          : null,
    ),
  );
  await tester.binding.defaultBinaryMessenger.handlePlatformMessage(
    'flutter/backgesture',
    message,
    (_) {},
  );
}

/// The system back button.
Future<void> pressBack(WidgetTester tester) async {
  await tester.binding.handlePopRoute();
  await tester.pumpAndSettle();
}
