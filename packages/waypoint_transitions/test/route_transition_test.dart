import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:waypoint_transitions/waypoint_transitions.dart';

PageAnimationBuilder tag(String name) =>
    (context, animation, child) =>
        KeyedSubtree(key: ValueKey(name), child: child);

void main() {
  test('a + b wraps b inside a for both halves', () {
    final combined =
        RouteTransition(enter: tag('a-in'), exit: tag('a-out')) +
        RouteTransition(enter: tag('b-in'), exit: tag('b-out'));

    final enter =
        combined.enter!(
              _FakeContext(),
              kAlwaysCompleteAnimation,
              const SizedBox(),
            )
            as KeyedSubtree;
    expect(enter.key, const ValueKey('a-in'));
    expect((enter.child as KeyedSubtree).key, const ValueKey('b-in'));

    final exit =
        combined.exit!(
              _FakeContext(),
              kAlwaysCompleteAnimation,
              const SizedBox(),
            )
            as KeyedSubtree;
    expect(exit.key, const ValueKey('a-out'));
    expect((exit.child as KeyedSubtree).key, const ValueKey('b-out'));
  });

  test('a + b keeps timing, gestures and fallback from the left side', () {
    const left = RouteTransition(
      duration: Duration(milliseconds: 123),
      gestures: [BackGesture.dragToDismiss()],
      predictiveBack: false,
    );
    final combined = left + RouteTransitions.fade();
    expect(combined.duration, const Duration(milliseconds: 123));
    expect(combined.gestures, const [BackGesture.dragToDismiss()]);
    expect(combined.predictiveBack, isFalse);
  });

  test('a missing half on one side keeps the other side', () {
    final combined = RouteTransitions.fade() + RouteTransitions.zoom();
    expect(combined.enter, isNotNull);
    expect(combined.exit, isNotNull);
  });

  test('withSpring, withTiming and withGestures change only their fields', () {
    final base = RouteTransitions.slide();
    expect(base.withSpring().spring, RouteTransition.defaultSpring);
    expect(
      base.withTiming(duration: const Duration(seconds: 1)).duration,
      const Duration(seconds: 1),
    );
    expect(base.withGestures(const []).gestures, isEmpty);
    expect(base.withGestures(const []).enter, same(base.enter));
  });

  test('TransitionEdge mirrors start and end in RTL', () {
    expect(TransitionEdge.end.toOffset(TextDirection.ltr), const Offset(1, 0));
    expect(TransitionEdge.end.toOffset(TextDirection.rtl), const Offset(-1, 0));
    expect(TransitionEdge.start.opposite, TransitionEdge.end);
    expect(TransitionEdge.bottom.isHorizontal, isFalse);
  });
}

class _FakeContext extends Fake implements BuildContext {}
