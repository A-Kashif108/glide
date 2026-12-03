// No widget test here, so no binding exists, as in an app's `main` before
// `runApp`.

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:waypoint_transitions/waypoint_transitions.dart';

void main() {
  test('monitoring can be switched on before the binding exists', () {
    final VoidCallback stopLog = NavigationMonitor.logToConsole(
      printer: (_) {},
    );
    final VoidCallback stopListen = NavigationMonitor.listen((_) {});
    NavigationMonitor.measureFrames = false;
    NavigationMonitor.measureFrames = true;
    stopListen();
    stopLog();
  });
}
