import 'package:flutter/material.dart';
import 'package:waypoint_transitions/waypoint_transitions.dart';

/// Buttons that open their page as a liquid blob growing out of the button.
class BlobShowcase extends StatelessWidget {
  const BlobShowcase({super.key});

  static const List<_Action> _actions = [
    _Action('Send', Icons.north_east_rounded, Color(0xFFE91E63)),
    _Action('Request', Icons.south_west_rounded, Color(0xFF7C4DFF)),
    _Action('Cards', Icons.credit_card_rounded, Color(0xFF00BFA5)),
    _Action('Rewards', Icons.auto_awesome_rounded, Color(0xFFFF9100)),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Blob showcase')),
      floatingActionButton: _Origin(
        builder: (context, open) => FloatingActionButton.extended(
          heroTag: null,
          backgroundColor: const Color(0xFF2962FF),
          foregroundColor: Colors.white,
          onPressed: () => open(
            const _Action('New', Icons.add_rounded, Color(0xFF2962FF)),
            radius: 16,
          ),
          icon: const Icon(Icons.add_rounded),
          label: const Text('New payment'),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            'Tap a button. Its page grows out of it as a blob; '
            'back, swipe or predictive back shrinks it home again.',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 24),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 16,
            crossAxisSpacing: 16,
            childAspectRatio: 1.6,
            children: [
              for (final _Action action in _actions)
                _Origin(
                  builder: (context, open) => _ActionTile(
                    action: action,
                    onTap: () => open(action, radius: 24),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 32),
          Text(
            'Circular reveal',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              for (final Color color in const [
                Color(0xFF263238),
                Color(0xFF6D4C41),
                Color(0xFF00838F),
              ])
                Padding(
                  padding: const EdgeInsets.only(right: 16),
                  child: _Origin(
                    builder: (context, open) => IconButton.filled(
                      style: IconButton.styleFrom(backgroundColor: color),
                      onPressed: () => open(
                        _Action('Reveal', Icons.circle_outlined, color),
                        circular: true,
                      ),
                      icon: const Icon(Icons.circle_outlined),
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

typedef _Open = void Function(_Action action, {double radius, bool circular});

/// Gives its child an `open` callback that pushes a page growing out of
/// this widget's own rect.
class _Origin extends StatelessWidget {
  const _Origin({required this.builder});

  final Widget Function(BuildContext context, _Open open) builder;

  @override
  Widget build(BuildContext context) {
    void open(_Action action, {double radius = 20, bool circular = false}) {
      final Rect origin = TransitionOrigin.of(context);
      Navigator.of(context).push(
        TransitionPageRoute<void>(
          transition: circular
              ? RouteTransitions.circularReveal(origin: origin)
              : RouteTransitions.blob(
                  origin: origin,
                  color: action.color,
                  originRadius: radius,
                ),
          builder: (_) => _ActionPage(action: action),
        ),
      );
    }

    return builder(context, open);
  }
}

class _ActionTile extends StatelessWidget {
  const _ActionTile({required this.action, required this.onTap});

  final _Action action;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: action.color,
      borderRadius: BorderRadius.circular(24),
      child: InkWell(
        borderRadius: BorderRadius.circular(24),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Icon(action.icon, color: Colors.white, size: 28),
              Text(
                action.label,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ActionPage extends StatelessWidget {
  const _ActionPage({required this.action});

  final _Action action;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.lerp(action.color, Colors.white, 0.92),
      appBar: AppBar(
        backgroundColor: action.color,
        foregroundColor: Colors.white,
        title: Text(action.label),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            height: 160,
            decoration: BoxDecoration(
              color: action.color,
              borderRadius: BorderRadius.circular(24),
            ),
            alignment: Alignment.center,
            child: Icon(action.icon, color: Colors.white, size: 64),
          ),
          const SizedBox(height: 20),
          for (int i = 0; i < 6; i++)
            Card(
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: action.color.withValues(alpha: 0.15),
                  child: Icon(action.icon, color: action.color),
                ),
                title: Text('${action.label} item ${i + 1}'),
                subtitle: const Text('Swipe or press back to shrink home'),
              ),
            ),
        ],
      ),
    );
  }
}

class _Action {
  const _Action(this.label, this.icon, this.color);

  final String label;
  final IconData icon;
  final Color color;
}
