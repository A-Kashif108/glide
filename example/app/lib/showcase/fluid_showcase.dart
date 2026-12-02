import 'package:flutter/material.dart';
import 'package:waypoint_transitions/waypoint_transitions.dart';

/// Every fluid transition: pages that grow out of the tapped widget as a
/// blob, morph out of a card, swipe in as liquid, drip or fill.
class FluidShowcase extends StatelessWidget {
  const FluidShowcase({super.key});

  static const List<_Action> _actions = [
    _Action('Send', Icons.north_east_rounded, Color(0xFFE91E63)),
    _Action('Request', Icons.south_west_rounded, Color(0xFF7C4DFF)),
    _Action('Cards', Icons.credit_card_rounded, Color(0xFF00BFA5)),
    _Action('Rewards', Icons.auto_awesome_rounded, Color(0xFFFF9100)),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Fluid showcase')),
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
            'Tap anything. Back, swipe or predictive back plays the '
            'transition in reverse.',
            style: Theme.of(context).textTheme.bodyMedium,
          ).reactToTransitions(),
          const _Heading('Blob'),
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
          const _Heading('Morph'),
          for (final _Action action in _morphCards)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: _Origin(
                builder: (context, open) => _MorphCard(
                  action: action,
                  onTap: () => open(action, kind: _Kind.morph, radius: 20),
                ),
              ),
            ),
          const _Heading('Liquid swipe'),
          _Origin(
            builder: (context, open) => _LiquidSwipeStart(
              onTap: () => open(_onboarding.first, kind: _Kind.liquidSwipe),
            ),
          ),
          const _Heading('Drip & fill'),
          Row(
            spacing: 12,
            children: [
              for (final (_Action action, _Kind kind) in const [
                (
                  _Action('Drip', Icons.water_drop_rounded, Color(0xFFD32F2F)),
                  _Kind.drip,
                ),
                (
                  _Action('Fill', Icons.waves_rounded, Color(0xFF1E88E5)),
                  _Kind.fill,
                ),
              ])
                Expanded(
                  child: _Origin(
                    builder: (context, open) => FilledButton.icon(
                      style: FilledButton.styleFrom(
                        backgroundColor: action.color,
                        minimumSize: const Size.fromHeight(52),
                      ),
                      onPressed: () => open(action, kind: kind),
                      icon: Icon(action.icon),
                      label: Text(action.label),
                    ),
                  ),
                ),
            ],
          ),
          const _Heading('Circular reveal'),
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
                        kind: _Kind.circle,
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

enum _Kind { blob, morph, liquidSwipe, drip, fill, circle }

typedef _Open = void Function(_Action action, {double radius, _Kind kind});

/// Gives its child an `open` callback that pushes a page growing out of
/// this widget's own rect.
class _Origin extends StatelessWidget {
  const _Origin({required this.builder});

  final Widget Function(BuildContext context, _Open open) builder;

  @override
  Widget build(BuildContext context) {
    void open(_Action action, {double radius = 20, _Kind kind = _Kind.blob}) {
      _openFluid(context, action, TransitionOrigin.of(context), radius, kind);
    }

    // Every tappable element reacts when a page opens from any of them.
    return TransitionReaction(child: builder(context, open));
  }
}

void _openFluid(
  BuildContext context,
  _Action action,
  Rect origin,
  double radius,
  _Kind kind,
) {
  final RouteTransition transition = switch (kind) {
    _Kind.blob => RouteTransitions.blob(
      origin: origin,
      color: action.color,
      originRadius: radius,
    ),
    _Kind.morph => RouteTransitions.morph(
      origin: origin,
      color: action.color,
      originRadius: radius,
    ),
    _Kind.liquidSwipe => RouteTransitions.liquidSwipe(
      origin: origin,
      color: action.color,
    ),
    _Kind.drip => RouteTransitions.drip(color: action.color),
    _Kind.fill => RouteTransitions.liquidFill(color: action.color),
    _Kind.circle => RouteTransitions.circularReveal(origin: origin),
  };
  Navigator.of(context).push(
    TransitionPageRoute<void>(
      transition: transition,
      builder: (_) => kind == _Kind.liquidSwipe
          ? _OnboardingPage(index: _onboarding.indexOf(action))
          : _ActionPage(action: action),
    ),
  );
}

class _Heading extends StatelessWidget {
  const _Heading(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: 28, bottom: 12),
    child: Text(
      text,
      style: Theme.of(context).textTheme.titleMedium,
    ).reactToTransitions(),
  );
}

const List<_Action> _morphCards = [
  _Action('Savings goal', Icons.savings_rounded, Color(0xFF00897B)),
  _Action('Trip to Japan', Icons.flight_takeoff_rounded, Color(0xFF5E35B1)),
];

class _MorphCard extends StatelessWidget {
  const _MorphCard({required this.action, required this.onTap});

  final _Action action;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: action.color,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Row(
            children: [
              Icon(action.icon, color: Colors.white, size: 32),
              const SizedBox(width: 16),
              Expanded(
                child: Text(
                  action.label,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const Icon(Icons.chevron_right_rounded, color: Colors.white),
            ],
          ),
        ),
      ),
    );
  }
}

const List<_Action> _onboarding = [
  _Action('Save smarter', Icons.savings_rounded, Color(0xFF6A1B9A)),
  _Action('Spend anywhere', Icons.public_rounded, Color(0xFFEF6C00)),
  _Action('Grow together', Icons.diversity_3_rounded, Color(0xFF00838F)),
];

/// A row that starts the liquid-swipe onboarding.
class _LiquidSwipeStart extends StatelessWidget {
  const _LiquidSwipeStart({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Expanded(
          child: Text('Onboarding: three pages, each swiped in as liquid.'),
        ),
        _RoundNext(
          key: const ValueKey('next-0'),
          color: _onboarding.first.color,
          arrow: Colors.white,
          onTap: onTap,
        ),
      ],
    );
  }
}

class _RoundNext extends StatelessWidget {
  const _RoundNext({
    required this.color,
    required this.arrow,
    required this.onTap,
    super.key,
  });

  final Color color;
  final Color arrow;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: color,
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Icon(Icons.arrow_forward_rounded, color: arrow),
        ),
      ),
    );
  }
}

/// One page of the liquid-swipe onboarding. Its round button swipes the
/// next page in at the button's height.
class _OnboardingPage extends StatelessWidget {
  const _OnboardingPage({required this.index});

  final int index;

  @override
  Widget build(BuildContext context) {
    final _Action page = _onboarding[index];
    final _Action? next = index + 1 < _onboarding.length
        ? _onboarding[index + 1]
        : null;
    return Scaffold(
      backgroundColor: page.color,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.white,
        title: Text('${index + 1} / ${_onboarding.length}'),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Spacer(),
              Icon(
                page.icon,
                color: Colors.white,
                size: 96,
              ).reactToTransitions(),
              const SizedBox(height: 24),
              Text(
                page.label,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 34,
                  fontWeight: FontWeight.w700,
                ),
              ).reactToTransitions(),
              const SizedBox(height: 12),
              const Text(
                'Back pours this page away the way it came.',
                style: TextStyle(color: Colors.white70, fontSize: 16),
              ).reactToTransitions(),
              const Spacer(),
              Align(
                alignment: Alignment.centerRight,
                child: next == null
                    ? FilledButton(
                        style: FilledButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: page.color,
                        ),
                        onPressed: () {
                          // Leave the whole onboarding flow.
                          final NavigatorState navigator = Navigator.of(
                            context,
                          );
                          for (int i = 0; i <= index; i++) {
                            navigator.pop();
                          }
                        },
                        child: const Text('Done'),
                      )
                    : Builder(
                        builder: (buttonContext) => _RoundNext(
                          key: ValueKey('next-${index + 1}'),
                          color: Colors.white,
                          arrow: next.color,
                          onTap: () => _openFluid(
                            buttonContext,
                            next,
                            TransitionOrigin.of(buttonContext),
                            0,
                            _Kind.liquidSwipe,
                          ),
                        ),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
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
          ).reactToTransitions(),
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
            ).reactToTransitions(),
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
