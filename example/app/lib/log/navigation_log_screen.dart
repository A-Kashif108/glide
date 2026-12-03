import 'dart:async';

import 'package:flutter/material.dart';
import 'package:waypoint_transitions/waypoint_transitions.dart';

/// Shows [NavigationMonitor]'s recent events, newest first, as they arrive:
/// where each route went, on which navigator, why it closed, how long each
/// transition took and how its frames did.
class NavigationLogScreen extends StatefulWidget {
  const NavigationLogScreen({super.key});

  @override
  State<NavigationLogScreen> createState() => _NavigationLogScreenState();
}

class _NavigationLogScreenState extends State<NavigationLogScreen> {
  late List<NavigationEvent> _events = NavigationMonitor.history;
  VoidCallback? _stop;
  bool _scheduled = false;

  @override
  void initState() {
    super.initState();
    _stop = NavigationMonitor.listen((_) {
      // Events can arrive mid-frame; refresh once afterwards.
      if (_scheduled) return;
      _scheduled = true;
      scheduleMicrotask(() {
        _scheduled = false;
        if (mounted) setState(() => _events = NavigationMonitor.history);
      });
    });
  }

  @override
  void dispose() {
    _stop?.call();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final List<NavigationEvent> events = _events.reversed.toList();
    return Scaffold(
      appBar: AppBar(title: const Text('Navigation log')),
      body: events.isEmpty
          ? const Center(child: Text('Navigate somewhere, then come back.'))
          : ListView.separated(
              itemCount: events.length,
              separatorBuilder: (_, _) => const Divider(height: 1),
              itemBuilder: (context, i) => _EventTile(event: events[i]),
            ),
    );
  }
}

class _EventTile extends StatelessWidget {
  const _EventTile({required this.event});

  final NavigationEvent event;

  @override
  Widget build(BuildContext context) {
    final ColorScheme colors = Theme.of(context).colorScheme;
    final (IconData icon, Color color) = switch (event) {
      RouteChanged(action: NavigationAction.push || NavigationAction.add) => (
        Icons.north_east_rounded,
        colors.primary,
      ),
      RouteChanged(action: NavigationAction.pop) => (
        Icons.south_west_rounded,
        colors.tertiary,
      ),
      RouteChanged() => (Icons.swap_horiz_rounded, colors.secondary),
      TransitionFrames(slowFrames: > 0) => (Icons.speed_rounded, colors.error),
      TransitionFrames() => (Icons.speed_rounded, colors.outline),
      TransitionEnded(completed: false) => (Icons.undo_rounded, colors.outline),
      _ => (Icons.timelapse_rounded, colors.outline),
    };
    final TimeOfDay time = TimeOfDay.fromDateTime(event.time);
    final String seconds = event.time.second.toString().padLeft(2, '0');
    return ListTile(
      dense: event is! RouteChanged,
      leading: Icon(icon, color: color),
      title: Text(
        event.describe(),
        style: event is RouteChanged
            ? null
            : TextStyle(color: colors.onSurfaceVariant),
      ),
      trailing: Text(
        '${time.hour}:${time.minute.toString().padLeft(2, '0')}:$seconds',
        style: Theme.of(context).textTheme.bodySmall,
      ),
    );
  }
}
