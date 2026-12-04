import 'package:flutter/material.dart';
import 'package:glide_router/glide_router.dart';

import '../routes.dart';
import 'catalog.dart';
import 'demo_options.dart';
import 'demo_screen.dart';

/// Lists every transition with switches for how it's driven.
class GalleryScreen extends StatefulWidget {
  const GalleryScreen({super.key});

  @override
  State<GalleryScreen> createState() => _GalleryScreenState();
}

class _GalleryScreenState extends State<GalleryScreen> {
  DemoOptions _options = const DemoOptions();

  void _update(DemoOptions options) => setState(() => _options = options);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Transition gallery'),
        actions: [
          IconButton(
            tooltip: 'Pages API demo',
            icon: const Icon(Icons.layers_outlined),
            onPressed: () => context.nav.push(const PagesApiRoute()),
          ),
        ],
      ),
      body: ListView(
        children: [
          ListTile(
            leading: const Icon(Icons.bubble_chart_rounded),
            title: const Text('Fluid showcase'),
            subtitle: const Text('Blob, morph, liquid swipe, drip, fill'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.nav.push(const FluidShowcaseRoute()),
          ),
          ListTile(
            leading: const Icon(Icons.web_stories_rounded),
            title: const Text('Presentations'),
            subtitle: const Text(
              'Sheets, dialogs, side panels, popovers, covers',
            ),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.nav.push(const PresentationsRoute()),
          ),
          ListTile(
            leading: const Icon(Icons.receipt_long_rounded),
            title: const Text('Navigation log'),
            subtitle: const Text('Where every route went, and how fast'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.nav.push(const NavigationLogRoute()),
          ),
          const Divider(),
          _Section(
            title: 'Navigate with',
            child: SegmentedButton<PushMode>(
              segments: [
                for (final PushMode m in PushMode.values)
                  ButtonSegment(value: m, label: Text(m.label)),
              ],
              selected: {_options.mode},
              onSelectionChanged: (s) =>
                  _update(_options.copyWith(mode: s.first)),
            ),
          ),
          _Section(
            title: 'Back gesture',
            child: Wrap(
              spacing: 8,
              children: [
                for (final GestureChoice g in GestureChoice.values)
                  ChoiceChip(
                    label: Text(g.label),
                    selected: _options.gesture == g,
                    onSelected: (_) => _update(_options.copyWith(gesture: g)),
                  ),
              ],
            ),
          ),
          SwitchListTile(
            title: const Text('Spring timing'),
            value: _options.spring,
            onChanged: (v) => _update(_options.copyWith(spring: v)),
          ),
          SwitchListTile(
            title: const Text('Heavy destination page'),
            subtitle: const Text(
              'Hundreds of shadowed tiles, for jank testing',
            ),
            value: _options.heavy,
            onChanged: (v) => _update(_options.copyWith(heavy: v)),
          ),
          const Divider(),
          for (final CatalogEntry entry in catalog)
            ListTile(
              title: Text(entry.label),
              subtitle: Text(entry.description),
              trailing: const Icon(Icons.chevron_right),
              onTap: () =>
                  openDemo(context, _options.copyWith(preset: entry.id)),
            ),
        ],
      ),
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 8,
        children: [
          Text(title, style: Theme.of(context).textTheme.titleSmall),
          child,
        ],
      ),
    );
  }
}
