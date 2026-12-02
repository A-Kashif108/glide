/// Home feature module. Depends only on `waypoint`, never on another feature.
library;

import 'package:flutter/material.dart';

/// Entry screen of the home feature.
class HomeScreen extends StatelessWidget {
  /// Creates the home screen.
  const HomeScreen({super.key, this.onOpenProfile});

  /// Temporary callback until the feature can navigate through waypoint.
  final VoidCallback? onOpenProfile;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: Center(
        child: FilledButton(
          onPressed: onOpenProfile,
          child: const Text('Open profile'),
        ),
      ),
    );
  }
}
