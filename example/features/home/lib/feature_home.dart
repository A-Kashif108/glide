/// Home feature module. Opens other features through their contract
/// packages (`profile_api`, `payments_api`), never their code.
library;

import 'package:flutter/material.dart';
import 'package:glide_router/glide_router.dart';
import 'package:payments_api/payments_api.dart';
import 'package:profile_api/profile_api.dart';

/// The home tab's root.
class HomeRoute extends NavRoute<void> {
  /// Opens home.
  const HomeRoute();
}

/// Registers the home routes.
class HomeModule extends NavModule {
  /// Creates the module.
  const HomeModule();

  @override
  void register(NavRegistry routes) {
    routes
      ..add<HomeRoute>(
        (context, _) => const HomeScreen(),
        link: RouteLink('/home', decode: (_) => const HomeRoute()),
      )
      // Above the tabs: the card's shared element flies out of the tab.
      ..add<_ActivityRoute>(
        (context, route) => _ActivityScreen(index: route.index),
        level: NavLevel.root,
        transition: RouteTransitions.fade(),
      );
  }
}

class _ActivityRoute extends NavRoute<void> {
  const _ActivityRoute(this.index);
  final int index;
}

/// One activity, its card grown into the page's header.
class _ActivityScreen extends StatelessWidget {
  const _ActivityScreen({required this.index});

  final int index;

  @override
  Widget build(BuildContext context) {
    final ColorScheme colors = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(title: Text('Activity ${index + 1}')),
      body: ListView(
        children: [
          SharedElement(
            tag: 'activity-$index',
            color: colors.primaryContainer,
            child: SizedBox(
              height: 180,
              child: Center(
                child: Icon(
                  Icons.receipt_long_rounded,
                  size: 64,
                  color: colors.onPrimaryContainer,
                ),
              ),
            ),
          ),
          for (final String line in const ['Paid', 'Card ending 4242', 'Today'])
            ListTile(title: Text(line)).reactToTransitions(),
        ],
      ),
    );
  }
}

/// Entry screen of the home feature.
///
/// It opens Profile and the send-money flow by their typed routes from the
/// contract packages. It doesn't know which feature builds them, how they
/// look, or where they open. It does hand over the tapped tile's rect, so
/// the next page can grow out of it.
class HomeScreen extends StatelessWidget {
  /// Creates the home screen.
  const HomeScreen({super.key});

  Future<void> _sendMoney(BuildContext context) async {
    final Payment? payment = await context.nav.push(const SendMoneyFlow());
    if (!context.mounted || payment == null) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('Sent $payment')));
  }

  @override
  Widget build(BuildContext context) {
    final ColorScheme colors = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
        actions: [
          // Flies into the profile's avatar.
          IconButton(
            tooltip: 'Profile',
            onPressed: () => context.nav.push(const ProfileRoute()),
            icon: SharedElement(
              tag: profileAvatarTag,
              borderRadius: 18,
              child: CircleAvatar(
                radius: 18,
                backgroundColor: colors.primaryContainer,
                child: Icon(
                  Icons.person_rounded,
                  size: 20,
                  color: colors.onPrimaryContainer,
                ),
              ),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            'Good morning',
            style: Theme.of(context).textTheme.headlineSmall,
          ).reactToTransitions(),
          const SizedBox(height: 16),
          const _Balance().reactToTransitions(),
          const SizedBox(height: 16),
          Row(
            spacing: 12,
            children: [
              Expanded(
                // Builder gives this tile its own context, so the rect is the
                // tile's, not the whole screen's.
                child: Builder(
                  builder: (tileContext) => _Tile(
                    label: 'Open profile',
                    icon: Icons.person_rounded,
                    color: colors.primary,
                    onTap: () => tileContext.nav.push(
                      const ProfileRoute(),
                      origin: TransitionOrigin.of(tileContext),
                    ),
                  ),
                ).reactToTransitions(),
              ),
              Expanded(
                child: _Tile(
                  label: 'Send money',
                  icon: Icons.send_rounded,
                  color: colors.tertiary,
                  onTap: () => _sendMoney(context),
                ).reactToTransitions(),
              ),
            ],
          ),
          const SizedBox(height: 24),
          for (int i = 0; i < 4; i++)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: SharedElement(
                tag: 'activity-$i',
                borderRadius: 12,
                color: colors.surfaceContainerHighest,
                // In flight the element is drawn outside its page, so it
                // brings its own Material for the ListTile.
                child: Material(
                  type: MaterialType.transparency,
                  child: ListTile(
                    leading: const Icon(Icons.receipt_long_rounded),
                    title: Text('Activity ${i + 1}'),
                    subtitle: const Text('Opens with a shared element'),
                    onTap: () => context.nav.push(_ActivityRoute(i)),
                  ),
                ),
              ),
            ).reactToTransitions(),
        ],
      ),
    );
  }
}

class _Balance extends StatelessWidget {
  const _Balance();

  @override
  Widget build(BuildContext context) {
    final ColorScheme colors = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: colors.secondaryContainer,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Balance', style: TextStyle(color: colors.onSecondaryContainer)),
          Text(
            '£2,481.20',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              color: colors.onSecondaryContainer,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _Tile extends StatelessWidget {
  const _Tile({
    required this.label,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final Color color;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: color,
      borderRadius: BorderRadius.circular(24),
      child: InkWell(
        borderRadius: BorderRadius.circular(24),
        onTap: onTap,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 110),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 24,
              children: [
                Icon(icon, color: Colors.white),
                Text(
                  label,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
