import 'package:feature_home/feature_home.dart';
import 'package:feature_profile/feature_profile.dart';
import 'package:flutter/material.dart';

void main() => runApp(const ExampleApp());

/// App shell that composes the feature modules.
///
/// Navigation is wired by hand with [Navigator] for now. It will move to
/// waypoint once the core API exists.
class ExampleApp extends StatelessWidget {
  /// Creates the example app.
  const ExampleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'waypoint example',
      theme: ThemeData(colorSchemeSeed: Colors.indigo),
      home: Builder(
        builder: (context) => HomeScreen(
          onOpenProfile: () => Navigator.of(context).push(
            MaterialPageRoute<void>(builder: (_) => const ProfileScreen()),
          ),
        ),
      ),
    );
  }
}
