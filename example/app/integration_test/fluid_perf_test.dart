// Frame timings for the Fluid showcase (blob + reacting elements).
// Run: flutter drive --profile --no-dds --driver=test_driver/perf_driver.dart
//        --target=integration_test/fluid_perf_test.dart -d <device>

import 'package:example_app/showcase/fluid_showcase.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

void main() {
  final IntegrationTestWidgetsFlutterBinding binding =
      IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  for (final String tile in ['Send', 'Rewards']) {
    testWidgets('blob from $tile', (tester) async {
      await tester.pumpWidget(const MaterialApp(home: FluidShowcase()));
      await tester.pumpAndSettle();
      await binding.watchPerformance(() async {
        for (int i = 0; i < 3; i++) {
          await tester.tap(find.text(tile));
          await tester.pumpAndSettle();
          await tester.tap(find.byType(BackButton));
          await tester.pumpAndSettle();
        }
      }, reportKey: 'fluid_blob_${tile.toLowerCase()}');
    });
  }
}
