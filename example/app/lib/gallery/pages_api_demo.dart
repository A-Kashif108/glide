import 'package:flutter/material.dart';
import 'package:waypoint_transitions/waypoint_transitions.dart';

/// A nested, declarative Navigator: the stack is a list in state, and each
/// entry becomes a [TransitionPage].
///
/// Also exercises nested navigation: back gestures and predictive back pop
/// this inner stack first.
class PagesApiDemo extends StatefulWidget {
  const PagesApiDemo({super.key});

  @override
  State<PagesApiDemo> createState() => _PagesApiDemoState();
}

class _PagesApiDemoState extends State<PagesApiDemo> {
  final GlobalKey<NavigatorState> _navigator = GlobalKey();
  List<int> _stack = [1];

  void _push() => setState(() => _stack = [..._stack, _stack.last + 1]);

  @override
  Widget build(BuildContext context) {
    return NavigatorPopHandler(
      onPopWithResult: (_) => _navigator.currentState?.maybePop(),
      child: Navigator(
        key: _navigator,
        pages: [
          for (final int step in _stack)
            TransitionPage<void>(
              key: ValueKey(step),
              name: 'step $step',
              transition: RouteTransitions.sharedAxis(
                SharedAxis.horizontal,
                fillColor: Theme.of(context).colorScheme.surface,
              ),
              child: _Step(step: step, onNext: _push),
            ),
        ],
        onDidRemovePage: (page) => setState(
          () => _stack = [
            for (final int step in _stack)
              if (ValueKey(step) != page.key) step,
          ],
        ),
      ),
    );
  }
}

class _Step extends StatelessWidget {
  const _Step({required this.step, required this.onNext});

  final int step;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Pages API · step $step'),
        leading: step == 1
            ? CloseButton(
                onPressed: () =>
                    Navigator.of(context, rootNavigator: true).maybePop(),
              )
            : null,
      ),
      body: Center(
        child: FilledButton(onPressed: onNext, child: const Text('Next step')),
      ),
    );
  }
}
