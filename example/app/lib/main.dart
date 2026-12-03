import 'dart:async';

import 'package:feature_home/feature_home.dart';
import 'package:feature_payments/feature_payments.dart';
import 'package:feature_profile/feature_profile.dart';
import 'package:flutter/material.dart';
import 'package:session_api/session_api.dart';
import 'package:waypoint/waypoint.dart';
import 'package:waypoint_shaders/waypoint_shaders.dart';

import 'routes.dart';

void main() {
  // Every navigation, with frame times, in the console (`flutter run`,
  // `adb logcat`, Xcode) and in the app's Navigation log screen. On in
  // every build mode here because this app exists to be measured.
  NavigationMonitor.logToConsole();
  // Shader transitions fade until their shaders have loaded.
  unawaited(ShaderTransitions.load());
  runApp(ExampleApp(nav: createNav()));
}

/// The app's navigation: the shell's routes plus every feature's module.
/// The only place that knows all the features.
///
/// Guards are re-checked when [session] changes: signing out closes the
/// profile. Links that no route takes are ignored (and logged).
NavController createNav({Session? session}) {
  final Session signIn = session ?? Session();
  return NavController(
    modules: [
      AppModule(signIn),
      const HomeModule(),
      ProfileModule(signIn),
      const PaymentsModule(),
    ],
    initial: const ShellRoute(),
    refreshGuards: signIn,
  );
}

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
      // Navigation comes back after the system kills the app in the
      // background: every open route with a RouteLink is saved.
      restorationScopeId: 'app',
      theme: ThemeData(colorSchemeSeed: Colors.indigo),
      routerConfig: widget.nav.routerConfig,
      // Sheets and dialogs take the app's colours, not the phone's light or
      // dark setting.
      builder: (context, child) {
        final ColorScheme colors = Theme.of(context).colorScheme;
        return PresentationTheme(
          surfaceColor: colors.surfaceContainerLow,
          pageColor: colors.surface,
          handleColor: colors.onSurfaceVariant.withValues(alpha: 0.4),
          child: child!,
        );
      },
    );
  }
}
