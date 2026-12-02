import 'package:flutter/material.dart';

/// A deliberately expensive page: hundreds of tiles with gradients, shadows
/// and text. The reference page for transition frame-time benchmarks.
class HeavyGrid extends StatelessWidget {
  const HeavyGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      key: const ValueKey('heavy-grid'),
      padding: const EdgeInsets.all(8),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        mainAxisSpacing: 8,
        crossAxisSpacing: 8,
      ),
      itemCount: 400,
      itemBuilder: (context, i) {
        final Color a = Colors.primaries[i % Colors.primaries.length];
        final Color b = Colors.primaries[(i + 5) % Colors.primaries.length];
        return DecoratedBox(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            gradient: LinearGradient(colors: [a, b]),
            boxShadow: const [
              BoxShadow(
                blurRadius: 8,
                offset: Offset(0, 3),
                color: Colors.black26,
              ),
            ],
          ),
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.star, color: Colors.white.withValues(alpha: 0.9)),
                Text('#$i', style: const TextStyle(color: Colors.white)),
              ],
            ),
          ),
        );
      },
    );
  }
}
