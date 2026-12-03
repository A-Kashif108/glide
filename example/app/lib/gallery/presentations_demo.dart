import 'package:flutter/material.dart';
import 'package:waypoint_transitions/waypoint_transitions.dart';

/// Sheets, dialogs, side panels, popovers and covers, all pushed as routes:
/// each returns a result, closes with back and predictive back, and shows
/// up in the navigation log.
class PresentationsDemo extends StatelessWidget {
  const PresentationsDemo({super.key});

  /// Pushes [presentation] on the root navigator, above the tab bar, and
  /// shows what it returned.
  static Future<void> _open<T>(
    BuildContext context,
    String name,
    RoutePresentation presentation,
    Widget child, {
    RouteTransition? transition,
  }) async {
    final T? result = await Navigator.of(context, rootNavigator: true).push(
      TransitionPageRoute<T>(
        settings: RouteSettings(name: name),
        presentation: presentation,
        transition: transition,
        builder: (_) => child,
      ),
    );
    if (!context.mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text('$name returned: $result')));
  }

  @override
  Widget build(BuildContext context) {
    final ColorScheme colors = Theme.of(context).colorScheme;
    final Color surface = colors.surfaceContainerLow;
    return Scaffold(
      appBar: AppBar(title: const Text('Presentations')),
      body: ListView(
        padding: const EdgeInsets.symmetric(vertical: 8),
        children: [
          _Item(
            icon: Icons.vertical_align_bottom_rounded,
            title: 'Sheet',
            subtitle: 'Sizes to its content. Drag down or tap outside.',
            onTap: (_) => _open<String>(
              context,
              'sort-sheet',
              SheetPresentation(color: surface),
              const _Choices(
                title: 'Sort by',
                options: ['Newest', 'Oldest', 'Amount', 'Name'],
              ),
            ),
          ),
          _Item(
            icon: Icons.layers_rounded,
            title: 'Stacked sheet',
            subtitle: 'iOS style: the page behind shrinks back.',
            onTap: (_) => _open<String>(
              context,
              'stacked-sheet',
              SheetPresentation(color: surface, stacked: true),
              const _Choices(
                title: 'Share with',
                options: ['Family', 'Friends', 'Only me'],
              ),
            ),
          ),
          _Item(
            icon: Icons.view_list_rounded,
            title: 'Tall sheet with a list',
            subtitle: 'Scroll to the top, keep pulling: the sheet follows.',
            onTap: (_) => _open<String>(
              context,
              'list-sheet',
              SheetPresentation(color: surface, heightFactor: 0.85),
              const _LongList(),
            ),
          ),
          _Item(
            icon: Icons.chat_bubble_rounded,
            title: 'Dialog',
            subtitle: 'Centred, returns true or false.',
            onTap: (_) => _open<bool>(
              context,
              'confirm-dialog',
              DialogPresentation(color: colors.surfaceContainerHigh),
              const _Confirm(),
            ),
          ),
          _Item(
            icon: Icons.view_sidebar_rounded,
            title: 'Side panel',
            subtitle: 'From the end edge. Swipe it back to close.',
            onTap: (_) => _open<String>(
              context,
              'filter-panel',
              SidePanelPresentation(color: surface),
              const SafeArea(
                child: _Choices(
                  title: 'Filter',
                  options: ['All', 'Income', 'Spending', 'Transfers'],
                ),
              ),
            ),
          ),
          _Item(
            icon: Icons.more_horiz_rounded,
            title: 'Popover',
            subtitle: 'Attached to the button you tapped.',
            onTap: (Rect origin) => _open<String>(
              context,
              'actions-popover',
              PopoverPresentation(
                anchor: origin,
                color: colors.surfaceContainerHighest,
              ),
              const _Choices(options: ['Edit', 'Duplicate', 'Archive']),
            ),
          ),
          _Item(
            icon: Icons.fullscreen_rounded,
            title: 'Full-screen cover',
            subtitle: 'For flows you finish or cancel.',
            onTap: (_) => _open<void>(
              context,
              'compose-cover',
              const CoverPresentation(),
              const _Compose(),
            ),
          ),
          const Divider(),
          _Item(
            icon: Icons.auto_fix_high_rounded,
            title: 'Sheet with another transition',
            subtitle: 'Fades and grows from the bottom instead of sliding.',
            onTap: (_) => _open<String>(
              context,
              'grow-sheet',
              SheetPresentation(color: colors.primaryContainer),
              const _Choices(title: 'Grown, not slid', options: ['Nice']),
              transition:
                  (RouteTransitions.fade() +
                          RouteTransitions.scale(
                            begin: 0.9,
                            alignment: Alignment.bottomCenter,
                          ))
                      .withSpring(),
            ),
          ),
          // Material's container transform onto a surface: the card itself
          // becomes the sheet.
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
            child: Builder(
              builder: (cardContext) => Material(
                color: colors.tertiaryContainer,
                borderRadius: BorderRadius.circular(16),
                child: InkWell(
                  borderRadius: BorderRadius.circular(16),
                  onTap: () => _open<String>(
                    cardContext,
                    'card-sheet',
                    SheetPresentation(color: colors.tertiaryContainer),
                    const _Choices(
                      title: 'The card became this sheet',
                      options: ['Lovely'],
                    ),
                    transition: RouteTransitions.containerTransform(
                      origin: TransitionOrigin.of(cardContext),
                      originRadius: 16,
                      radius: 28,
                      color: colors.tertiaryContainer,
                    ),
                  ),
                  child: const Padding(
                    padding: EdgeInsets.all(20),
                    child: Text(
                      'Card grows into a sheet (container transform)',
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Item extends StatelessWidget {
  const _Item({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  /// Gets the row's screen rect, for presentations attached to it.
  final ValueChanged<Rect> onTap;

  @override
  Widget build(BuildContext context) => ListTile(
    leading: Icon(icon),
    title: Text(title),
    subtitle: Text(subtitle),
    trailing: const Icon(Icons.chevron_right_rounded),
    onTap: () => onTap(TransitionOrigin.of(context)),
  ).reactToTransitions();
}

/// A list of options; tapping one returns it.
class _Choices extends StatelessWidget {
  const _Choices({required this.options, this.title});

  final String? title;
  final List<String> options;

  @override
  Widget build(BuildContext context) => Material(
    type: MaterialType.transparency,
    child: Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (title != null)
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 8, 24, 8),
            child: Text(title!, style: Theme.of(context).textTheme.titleLarge),
          ),
        for (final String option in options)
          ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 24),
            title: Text(option),
            onTap: () => Navigator.of(context).pop(option),
          ),
        const SizedBox(height: 8),
      ],
    ),
  );
}

class _LongList extends StatelessWidget {
  const _LongList();

  @override
  Widget build(BuildContext context) => Material(
    type: MaterialType.transparency,
    child: ListView.builder(
      itemCount: 60,
      itemBuilder: (context, i) => ListTile(
        leading: CircleAvatar(child: Text('${i + 1}')),
        title: Text('Transaction ${i + 1}'),
        subtitle: const Text('Tap to pick it'),
        onTap: () => Navigator.of(context).pop('Transaction ${i + 1}'),
      ),
    ),
  );
}

class _Confirm extends StatelessWidget {
  const _Confirm();

  @override
  Widget build(BuildContext context) => Material(
    type: MaterialType.transparency,
    child: Padding(
      padding: const EdgeInsets.fromLTRB(24, 24, 24, 12),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Send £20 to Sam?',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 16),
          const Text('It arrives in a few seconds.'),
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
                child: const Text('Send'),
              ),
            ],
          ),
        ],
      ),
    ),
  );
}

class _Compose extends StatelessWidget {
  const _Compose();

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      leading: IconButton(
        tooltip: 'Close',
        icon: const Icon(Icons.close_rounded),
        onPressed: () => Navigator.of(context).pop(),
      ),
      title: const Text('New payment'),
    ),
    body: const Padding(
      padding: EdgeInsets.all(24),
      child: TextField(
        decoration: InputDecoration(
          labelText: 'Amount',
          border: OutlineInputBorder(),
        ),
      ),
    ),
  );
}
