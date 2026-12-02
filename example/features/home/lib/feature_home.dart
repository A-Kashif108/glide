/// Home feature module. Depends on the waypoint packages, never on another
/// feature.
library;

import 'package:flutter/material.dart';
import 'package:waypoint_transitions/waypoint_transitions.dart';

/// Entry screen of the home feature.
///
/// Navigation leaves the feature through callbacks that the app shell wires
/// up, so this package never imports another feature. A callback that
/// opens a page gets the tapped widget's screen rect: a plain value the
/// shell can grow the next page out of, without knowing anything about
/// this feature's widgets.
class HomeScreen extends StatelessWidget {
  /// Creates the home screen.
  const HomeScreen({super.key, this.onOpenProfile, this.onOpenGallery});

  /// Opens the profile feature, growing out of [origin].
  final ValueChanged<Rect>? onOpenProfile;

  /// Opens the transition gallery.
  final VoidCallback? onOpenGallery;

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
                    onTap: () =>
                        onOpenProfile?.call(TransitionOrigin.of(tileContext)),
                  ),
                ).reactToTransitions(),
              ),
              Expanded(
                child: _Tile(
                  label: 'Transition gallery',
                  icon: Icons.auto_awesome_motion_rounded,
                  color: colors.tertiary,
                  onTap: onOpenGallery,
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
