/// Home feature module. Depends only on `waypoint`, never on another feature.
library;

import 'package:flutter/material.dart';

/// Entry screen of the home feature.
///
/// Navigation leaves the feature through callbacks that the app shell wires
/// up, so this package never imports another feature.
class HomeScreen extends StatelessWidget {
  /// Creates the home screen.
  const HomeScreen({super.key, this.onOpenProfile, this.onOpenGallery});

  /// Opens the profile feature.
  final VoidCallback? onOpenProfile;

  /// Opens the transition gallery.
  final VoidCallback? onOpenGallery;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 12,
          children: [
            FilledButton(
              onPressed: onOpenProfile,
              child: const Text('Open profile'),
            ),
            FilledButton.tonal(
              onPressed: onOpenGallery,
              child: const Text('Transition gallery'),
            ),
          ],
        ),
      ),
    );
  }
}
