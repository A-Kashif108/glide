import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:waypoint_transitions/waypoint_transitions.dart';

import 'router.dart';

void main() {
  // Every navigation, with frame times, in the console (`flutter run`,
  // `adb logcat`, Xcode) and in the app's Navigation log screen. On in
  // every build mode here because this app exists to be measured.
  NavigationMonitor.logToConsole();
  runApp(const ExampleApp());
}

/// App shell that composes the feature modules.
///
/// Routing uses go_router for now, with waypoint_transitions supplying every
/// page transition. It moves to the waypoint router in milestone 2.
class ExampleApp extends StatefulWidget {
  /// Creates the example app.
  const ExampleApp({super.key});

  @override
  State<ExampleApp> createState() => _ExampleAppState();
}

class _ExampleAppState extends State<ExampleApp> {
  final GoRouter _router = createRouter();

  @override
  void dispose() {
    _router.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'waypoint example',
      theme: ThemeData(colorSchemeSeed: Colors.indigo),
      routerConfig: _router,
    );
  }
}
