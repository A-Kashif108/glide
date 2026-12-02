import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:waypoint_transitions/waypoint_transitions.dart';

import '../heavy/heavy_screen.dart';
import 'catalog.dart';
import 'demo_options.dart';

/// Opens a demo page the way [options] says: through go_router or with a
/// plain `Navigator.push`.
void openDemo(BuildContext context, DemoOptions options) {
  switch (options.mode) {
    case PushMode.goRouter:
      context.push(
        Uri(
          path: '/gallery/demo',
          queryParameters: options.toQuery(),
        ).toString(),
      );
    case PushMode.navigator:
      Navigator.of(context).push(
        TransitionPageRoute<void>(
          transition: options.transition(context),
          builder: (_) => DemoScreen(options: options),
        ),
      );
  }
}

/// The destination page in the gallery.
class DemoScreen extends StatelessWidget {
  const DemoScreen({required this.options, super.key});

  final DemoOptions options;

  @override
  Widget build(BuildContext context) {
    final CatalogEntry entry = entryFor(options.preset);
    final MaterialColor color =
        Colors.primaries[(options.depth * 3 + entry.id.length) %
            Colors.primaries.length];
    return Scaffold(
      appBar: AppBar(
        title: Text('${entry.label} · ${options.depth}'),
        backgroundColor: color.shade200,
      ),
      backgroundColor: color.shade50,
      body: options.heavy
          ? const HeavyGrid()
          : Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  spacing: 12,
                  children: [
                    Text(entry.description, textAlign: TextAlign.center),
                    Text(
                      'via ${options.mode.label} · ${options.gesture.label}'
                      '${options.spring ? ' · spring' : ''}',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    FilledButton(
                      onPressed: () => openDemo(
                        context,
                        options.copyWith(depth: options.depth + 1),
                      ),
                      child: const Text('Push another'),
                    ),
                    OutlinedButton(
                      onPressed: () => Navigator.of(context).maybePop(),
                      child: const Text('Back'),
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}
