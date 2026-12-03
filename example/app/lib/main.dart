import 'package:feature_home/feature_home.dart';
import 'package:feature_payments/feature_payments.dart';
import 'package:feature_profile/feature_profile.dart';
import 'package:flutter/material.dart';
import 'package:waypoint/waypoint.dart';

import 'routes.dart';

void main() {
  // Every navigation, with frame times, in the console (`flutter run`,
  // `adb logcat`, Xcode) and in the app's Navigation log screen. On in
  // every build mode here because this app exists to be measured.
  NavigationMonitor.logToConsole();
  runApp(ExampleApp(nav: createNav()));
}

/// The app's navigation: the shell's routes plus every feature's module.
/// The only place that knows all the features.
NavController createNav() => NavController(
  modules: const [AppModule(), HomeModule(), ProfileModule(), PaymentsModule()],
  initial: const ShellRoute(),
);

/// App shell that composes the feature modules.
class ExampleApp extends StatefulWidget {
  /// Creates the example app around [nav].
  const ExampleApp({required this.nav, super.key});

  /// The app's navigation.
  final NavController nav;

  @override
  State<ExampleApp> createState() => _ExampleAppState();
}

class _ExampleAppState extends State<ExampleApp> {
  @override
  void dispose() {
    widget.nav.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'waypoint example',
      theme: ThemeData(colorSchemeSeed: Colors.indigo),
      routerConfig: widget.nav.routerConfig,
    );
  }
}
