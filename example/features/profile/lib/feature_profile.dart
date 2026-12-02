/// Profile feature module. Depends only on `waypoint`, never on another feature.
library;

import 'package:flutter/material.dart';

/// Entry screen of the profile feature.
class ProfileScreen extends StatelessWidget {
  /// Creates the profile screen.
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: const Center(child: Text('Profile feature')),
    );
  }
}
