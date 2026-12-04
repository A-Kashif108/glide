import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:glide_transitions/glide_transitions.dart';

/// A page whose first build really takes [ms] of wall time, like a heavy
/// page on a slow phone.
class _Slow extends StatefulWidget {
  const _Slow(this.ms);

  final int ms;

  @override
  State<_Slow> createState() => _SlowState();
}

class _SlowState extends State<_Slow> {
  bool _built = false;

  @override
  Widget build(BuildContext context) {
    if (!_built) {
      _built = true;
      final Stopwatch clock = Stopwatch()..start();
      while (clock.elapsedMilliseconds < widget.ms) {}
    }
    return const SizedBox.expand();
  }
}

/// Pushes a page with a linear 300 ms transition whose first build takes
/// [buildMs] of wall time, runs its first frame (which builds the page at
/// 0) and returns its route.
Future<TransitionPageRoute<void>> _push(
  WidgetTester tester, {
  int buildMs = 60,
}) async {
  final GlobalKey<NavigatorState> navigator = GlobalKey<NavigatorState>();
  await tester.pumpWidget(
    WidgetsApp(
      color: const Color(0xFF000000),
      builder: (context, _) => Navigator(
        key: navigator,
        onGenerateRoute: (_) => PageRouteBuilder<void>(
          pageBuilder: (context, _, _) => const SizedBox.expand(),
        ),
      ),
    ),
  );
  final TransitionPageRoute<void> route = TransitionPageRoute<void>(
    transition: RouteTransitions.fade().withTiming(
      duration: const Duration(milliseconds: 300),
      curve: Curves.linear,
    ),
    builder: (_) => _Slow(buildMs),
  );
  unawaited(navigator.currentState!.push(route));
  await tester.pump();
  return route;
}

void main() {
  tearDown(() => RouteTransition.skipSlowFirstFrame = true);

  testWidgets('a slow first frame does not jump the animation ahead', (
    tester,
  ) async {
    final TransitionPageRoute<void> route = await _push(tester);
    expect(route.animation!.value, 0);
    // The first frame took 100 ms: the next one moves one frame, not 100 ms.
    await tester.pump(const Duration(milliseconds: 100));
    expect(route.animation!.value, closeTo(16.7 / 300, 0.01));
    // From then on, time runs as usual.
    await tester.pump(const Duration(milliseconds: 50));
    expect(route.animation!.value, closeTo(66.7 / 300, 0.01));
    await tester.pumpAndSettle();
    expect(route.animation!.value, 1);
  });

  testWidgets('a quick first frame is left alone, however far the clock '
      'jumps (as in tests)', (tester) async {
    final TransitionPageRoute<void> route = await _push(tester, buildMs: 0);
    await tester.pump(const Duration(milliseconds: 150));
    expect(route.animation!.value, closeTo(150 / 300, 0.001));
  });

  testWidgets('an ordinary first frame is left alone', (tester) async {
    final TransitionPageRoute<void> route = await _push(tester, buildMs: 0);
    await tester.pump(const Duration(milliseconds: 16));
    expect(route.animation!.value, closeTo(16 / 300, 0.001));
    await tester.pump(const Duration(milliseconds: 100));
    expect(route.animation!.value, closeTo(116 / 300, 0.001));
  });

  testWidgets('only the first step: a later stall is real time', (
    tester,
  ) async {
    final TransitionPageRoute<void> route = await _push(tester, buildMs: 0);
    await tester.pump(const Duration(milliseconds: 16));
    await tester.pump(const Duration(milliseconds: 100));
    expect(route.animation!.value, closeTo(116 / 300, 0.001));
  });

  testWidgets('can be turned off', (tester) async {
    RouteTransition.skipSlowFirstFrame = false;
    final TransitionPageRoute<void> route = await _push(tester);
    await tester.pump(const Duration(milliseconds: 100));
    expect(route.animation!.value, closeTo(100 / 300, 0.001));
    await tester.pumpAndSettle();
  });
}
