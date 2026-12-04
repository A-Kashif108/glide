/// Profile feature module. Depends on the glide packages, never on
/// another feature.
library;

import 'package:flutter/material.dart';
import 'package:glide_router/glide_router.dart';
import 'package:profile_api/profile_api.dart';
import 'package:session_api/session_api.dart';

/// Registers the profile routes: everything in `profile_api`, plus routes
/// private to this feature.
class ProfileModule extends NavModule {
  /// Creates the module. Its screens need a signed-in [session].
  const ProfileModule(this.session);

  /// Who is signed in.
  final Session session;

  /// Every profile screen needs a signed-in user.
  @override
  List<NavGuard> get guards => [requireSignIn(session)];

  @override
  void register(NavRegistry routes) {
    routes
      // Above the tabs. Grows out of whatever was tapped to open it, if the
      // push said (`origin:`), else slides in.
      ..add<ProfileRoute>(
        (context, _) => ProfileScreen(session: session),
        level: NavLevel.root,
        link: RouteLink('/profile', decode: (_) => const ProfileRoute()),
        transitionFor: (context, route, origin) => origin == null
            ? RouteTransitions.sharedAxis(
                SharedAxis.horizontal,
                fillColor: Theme.of(context).colorScheme.surface,
              )
            : RouteTransitions.blob(
                origin: origin,
                color: Theme.of(context).colorScheme.primary,
                originRadius: 24,
              ),
      )
      ..add<EditProfileRoute>(
        (context, _) => const EditProfileSheet(),
        presentation: const SheetPresentation(stacked: true),
        link: RouteLink(
          '/profile/edit',
          decode: (_) => const EditProfileRoute(),
          parent: (_) => const ProfileRoute(),
        ),
      )
      ..add<_SignOutRoute>(
        (context, _) => const _SignOutDialog(),
        presentation: const DialogPresentation(),
      );
  }
}

/// Asks before signing out. Private to this feature: no other feature
/// opens it, so it isn't in the contract.
class _SignOutRoute extends NavRoute<bool> {
  const _SignOutRoute();
}

/// Entry screen of the profile feature. Its content rises in as the page
/// arrives, however the app shell chose to open it.
class ProfileScreen extends StatelessWidget {
  /// Creates the profile screen.
  const ProfileScreen({required this.session, super.key});

  /// Who is signed in; signing out closes this screen (its guard is
  /// re-checked).
  final Session session;

  Future<void> _signOut(BuildContext context) async {
    final bool? confirmed = await context.nav.push(const _SignOutRoute());
    if (confirmed == true) session.signOut();
  }

  Future<void> _edit(BuildContext context) async {
    final bool? saved = await context.nav.push(const EditProfileRoute());
    if (!context.mounted || saved != true) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Profile saved')));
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
          Center(
            child: SharedElement(
              tag: profileAvatarTag,
              borderRadius: 44,
              child: CircleAvatar(
                radius: 44,
                backgroundColor: colors.primaryContainer,
                child: Icon(
                  Icons.person_rounded,
                  size: 48,
                  color: colors.onPrimaryContainer,
                ),
              ),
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
              onPressed: () => _edit(context),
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
/// example); closes with `context.nav.pop`, returning whether it saved.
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
            onPressed: () => context.nav.pop(true),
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
                  onPressed: () => context.nav.pop(false),
                  child: const Text('Cancel'),
                ),
                TextButton(
                  onPressed: () => context.nav.pop(true),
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
