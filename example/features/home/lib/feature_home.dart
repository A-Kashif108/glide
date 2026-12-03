/// Home feature module. Opens other features through their contract
/// packages (`profile_api`, `payments_api`), never their code.
library;

import 'package:flutter/material.dart';
import 'package:payments_api/payments_api.dart';
import 'package:profile_api/profile_api.dart';
import 'package:waypoint/waypoint.dart';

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
    routes.add<HomeRoute>(
      (context, _) => const HomeScreen(),
      link: RouteLink('/home', decode: (_) => const HomeRoute()),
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
      appBar: AppBar(title: const Text('Home')),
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
            Card(
              child: ListTile(
                leading: const Icon(Icons.receipt_long_rounded),
                title: Text('Activity ${i + 1}'),
                subtitle: const Text('Reacts when a page opens from home'),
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
