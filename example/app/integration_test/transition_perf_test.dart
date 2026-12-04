// Frame-time benchmark for every gallery transition, on the heavy reference
// page. Run in profile mode on a real device; see docs/benchmarks/README.md.

import 'package:example_app/gallery/catalog.dart';
import 'package:example_app/gallery/demo_options.dart';
import 'package:example_app/main.dart';
import 'package:example_app/routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:glide_router/glide_router.dart';
import 'package:integration_test/integration_test.dart';

const int rounds = 3;

void main() {
  final IntegrationTestWidgetsFlutterBinding binding =
      IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  // Real frames on the device's vsync, not test-driven ones.
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  for (final CatalogEntry entry in catalog) {
    testWidgets('transition ${entry.id}', (tester) async {
      final NavController nav = createNav();
      await tester.pumpWidget(ExampleApp(nav: nav));
      await tester.pumpAndSettle();
      final DemoRoute demo = DemoRoute(
        DemoOptions(
          preset: entry.id,
          heavy: true,
          gesture: GestureChoice.anywhere,
        ),
      );

      await binding.watchPerformance(() async {
        for (int i = 0; i < rounds; i++) {
          // Push and pop programmatically.
          unawaitedPush(nav, demo);
          await tester.pumpAndSettle();
          nav.pop();
          await tester.pumpAndSettle();

          // Push, then pop with a finger swipe across the heavy page.
          unawaitedPush(nav, demo);
          await tester.pumpAndSettle();
          final Size size =
              tester.view.physicalSize / tester.view.devicePixelRatio;
          await tester.timedDragFrom(
            Offset(size.width * 0.2, size.height / 2),
            Offset(size.width * 0.7, 0),
            const Duration(milliseconds: 400),
          );
          await tester.pumpAndSettle();
        }
      }, reportKey: 'transition_${entry.id}');
    });
  }
}

void unawaitedPush(Nav nav, NavRoute<void> route) {
  // ignore: discarded_futures, unawaited_futures
  nav.push(route);
}
