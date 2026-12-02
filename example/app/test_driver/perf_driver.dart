import 'package:integration_test/integration_test_driver.dart';

/// Writes each transition's frame-timing summary to `build/<key>.json`.
Future<void> main() => integrationDriver(
  responseDataCallback: (Map<String, dynamic>? data) async {
    if (data == null) return;
    for (final MapEntry<String, dynamic> entry in data.entries) {
      await writeResponseData(
        entry.value as Map<String, dynamic>,
        testOutputFilename: entry.key,
      );
    }
  },
);
