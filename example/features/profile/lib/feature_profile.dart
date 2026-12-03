/// Profile feature module. Depends on the waypoint packages, never on
/// another feature.
library;

import 'package:flutter/material.dart';
import 'package:waypoint_transitions/waypoint_transitions.dart';

/// Entry screen of the profile feature. Its content rises in as the page
/// arrives, however the app shell chose to open it.
class ProfileScreen extends StatelessWidget {
  /// Creates the profile screen.
  const ProfileScreen({super.key, this.onEditProfile});

  /// Opens the profile editor. The shell decides how: in this example it is
  /// a router page (`/profile/edit`) presented as a sheet, so a deep link
  /// can open it too.
  final VoidCallback? onEditProfile;

  Future<void> _signOut(BuildContext context) async {
    final ColorScheme colors = Theme.of(context).colorScheme;
    // A dialog that belongs to this feature: pushed straight on the
    // Navigator, presented as a dialog, with a typed result.
    final bool? confirmed = await Navigator.of(context, rootNavigator: true)
        .push(
          TransitionPageRoute<bool>(
            settings: const RouteSettings(name: 'sign-out-dialog'),
            presentation: DialogPresentation(
              color: colors.surfaceContainerHigh,
            ),
            builder: (_) => const _SignOutDialog(),
          ),
        );
    if (!context.mounted || confirmed == null) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(confirmed ? 'Signed out' : 'Stayed signed in')),
    );
  }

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
          const SizedBox(height: 12),
          Center(
            child: FilledButton.tonalIcon(
              onPressed: onEditProfile,
              icon: const Icon(Icons.edit_rounded),
              label: const Text('Edit profile'),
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
          Card(
            child: ListTile(
              leading: Icon(Icons.logout_rounded, color: colors.error),
              title: const Text('Sign out'),
              onTap: () => _signOut(context),
            ),
          ).reactToTransitions(),
        ],
      ),
    );
  }
}

/// Edits the profile. Shown however the shell presents it (a sheet in this
/// example); closes with `Navigator.pop`, returning whether it saved.
class EditProfileSheet extends StatelessWidget {
  /// Creates the editor.
  const EditProfileSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final TextTheme text = Theme.of(context).textTheme;
    return Material(
      type: MaterialType.transparency,
      child: ListView(
        shrinkWrap: true,
        padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
        children: [
          Text('Edit profile', style: text.titleLarge),
          const SizedBox(height: 16),
          const TextField(
            decoration: InputDecoration(
              labelText: 'Name',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),
          const TextField(
            decoration: InputDecoration(
              labelText: 'Email',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),
          for (final String label in const [
            'Show my activity',
            'Share my balance with family',
            'Weekly summary email',
          ])
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(label),
              value: label.length.isEven,
              onChanged: (_) {},
            ),
          const SizedBox(height: 12),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }
}

class _SignOutDialog extends StatelessWidget {
  const _SignOutDialog();

  @override
  Widget build(BuildContext context) {
    final TextTheme text = Theme.of(context).textTheme;
    return Material(
      type: MaterialType.transparency,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 24, 24, 12),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Sign out?', style: text.headlineSmall),
            const SizedBox(height: 16),
            const Text('You can sign back in any time.'),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(false),
                  child: const Text('Cancel'),
                ),
                TextButton(
                  onPressed: () => Navigator.of(context).pop(true),
                  child: const Text('Sign out'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
