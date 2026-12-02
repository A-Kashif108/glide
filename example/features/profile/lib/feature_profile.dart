/// Profile feature module. Depends on the waypoint packages, never on
/// another feature.
library;

import 'package:flutter/material.dart';
import 'package:waypoint_transitions/waypoint_transitions.dart';

/// Entry screen of the profile feature. Its content rises in as the page
/// arrives, however the app shell chose to open it.
class ProfileScreen extends StatelessWidget {
  /// Creates the profile screen.
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ColorScheme colors = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: colors.primary,
        foregroundColor: colors.onPrimary,
        title: const Text('Profile'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          CircleAvatar(
            radius: 44,
            backgroundColor: colors.primaryContainer,
            child: Icon(
              Icons.person_rounded,
              size: 48,
              color: colors.onPrimaryContainer,
            ),
          ).reactToTransitions(),
          const SizedBox(height: 12),
          Center(
            child: Text(
              'Profile feature',
              style: Theme.of(context).textTheme.titleLarge,
            ),
          ).reactToTransitions(),
          const SizedBox(height: 20),
          for (final (IconData icon, String label) in const [
            (Icons.badge_rounded, 'Personal details'),
            (Icons.lock_rounded, 'Security'),
            (Icons.notifications_rounded, 'Notifications'),
            (Icons.help_rounded, 'Help'),
          ])
            Card(
              child: ListTile(
                leading: Icon(icon),
                title: Text(label),
                trailing: const Icon(Icons.chevron_right_rounded),
              ),
            ).reactToTransitions(),
        ],
      ),
    );
  }
}
