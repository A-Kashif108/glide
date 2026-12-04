// Pushes are deliberately not awaited: tests pump frames while they run.
// ignore_for_file: unawaited_futures

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:glide_transitions/glide_transitions.dart';

import 'helpers.dart';

const Duration half = Duration(milliseconds: 150);

void main() {
  testWidgets('push and pop with a typed result', (tester) async {
    final nav = await pumpApp(tester);
    final Future<int?> result = nav.currentState!.push(
      TransitionPageRoute<int>(
        transition: RouteTransitions.fade(),
        builder: (_) => const Screen(label: 'b'),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('b'), findsOneWidget);
    expect(find.text('home'), findsNothing); // covered and offstage

    nav.currentState!.pop(7);
    await tester.pumpAndSettle();
    expect(await result, 7);
    expect(find.text('b'), findsNothing);
  });

  testWidgets('enter half animates the incoming page', (tester) async {
    final nav = await pumpApp(tester);
    nav.currentState!.push(
      TransitionPageRoute<void>(
        transition: RouteTransitions.slide(),
        builder: (_) => const Screen(label: 'b'),
      ),
    );
    await tester.pump(); // first frame is offstage, for measuring
    await tester.pump(const Duration(milliseconds: 50));
    final double start = xOf(tester, 'b');
    await tester.pump(const Duration(milliseconds: 100));
    final double mid = xOf(tester, 'b');
    await tester.pumpAndSettle();
    final double end = xOf(tester, 'b');
    expect(start, greaterThan(mid));
    expect(mid, greaterThan(end));
  });

  testWidgets('exit half moves a plain MaterialPageRoute underneath', (
    tester,
  ) async {
    final nav = await pumpApp(tester);
    final double rest = xOf(tester, 'home');
    nav.currentState!.push(
      TransitionPageRoute<void>(
        transition: RouteTransitions.parallax(),
        builder: (_) => const Screen(label: 'b'),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 200));
    expect(xOf(tester, 'home'), lessThan(rest));

    nav.currentState!.pop();
    await tester.pumpAndSettle();
    expect(xOf(tester, 'home'), rest);
  });

  testWidgets('exit half works between our routes with different result '
      'types', (tester) async {
    final nav = await pumpApp(tester);
    nav.currentState!.push(
      TransitionPageRoute<int>(
        transition: RouteTransitions.none(),
        builder: (_) => const Screen(label: 'a'),
      ),
    );
    await tester.pumpAndSettle();
    final double rest = xOf(tester, 'a');

    nav.currentState!.push(
      TransitionPageRoute<String>(
        transition: RouteTransitions.parallax(),
        builder: (_) => const Screen(label: 'b'),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 200));
    expect(xOf(tester, 'a'), lessThan(rest));
  });

  testWidgets('two stacked routes sharing one transition object still '
      'animate the lower page', (tester) async {
    final nav = await pumpApp(tester);
    final RouteTransition shared = RouteTransitions.parallax();
    nav.currentState!.push(
      TransitionPageRoute<void>(
        transition: shared,
        builder: (_) => const Screen(label: 'a'),
      ),
    );
    await tester.pumpAndSettle();
    final double rest = xOf(tester, 'a');

    nav.currentState!.push(
      TransitionPageRoute<void>(
        transition: shared,
        builder: (_) => const Screen(label: 'b'),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 200));
    expect(xOf(tester, 'a'), lessThan(rest));
    // Applied once, not twice: a parallax shift is a third of the width.
    expect(rest - xOf(tester, 'a'), lessThan(800 / 3));
  });

  testWidgets('TransitionPage works with the Pages API', (tester) async {
    final pages = ValueNotifier<List<Page<Object?>>>([
      const TransitionPage<void>(
        key: ValueKey('a'),
        child: Screen(label: 'a'),
      ),
    ]);
    await tester.pumpWidget(
      MaterialApp(
        home: ValueListenableBuilder(
          valueListenable: pages,
          builder: (context, value, _) => Navigator(
            pages: value,
            onDidRemovePage: (page) {
              if (pages.value.contains(page)) {
                pages.value = [...pages.value]..remove(page);
              }
            },
          ),
        ),
      ),
    );
    final double rest = xOf(tester, 'a');

    pages.value = [
      ...pages.value,
      TransitionPage<void>(
        key: const ValueKey('b'),
        transition: RouteTransitions.parallax(),
        child: const Screen(label: 'b'),
      ),
    ];
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 200));
    expect(xOf(tester, 'a'), lessThan(rest));
    expect(find.text('b'), findsOneWidget);
    await tester.pumpAndSettle();

    pages.value = [pages.value.first];
    await tester.pumpAndSettle();
    expect(find.text('b'), findsNothing);
    expect(xOf(tester, 'a'), rest);
  });

  for (final bool spring in [false, true]) {
    testWidgets('popping mid-push reverses without a jump (spring: $spring)', (
      tester,
    ) async {
      final nav = await pumpApp(tester);
      final RouteTransition slide = RouteTransitions.slide();
      nav.currentState!.push(
        TransitionPageRoute<void>(
          transition: spring ? slide.withSpring() : slide,
          builder: (_) => const Screen(label: 'b'),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 120));
      double last = xOf(tester, 'b');

      nav.currentState!.pop();
      await tester.pump();
      // No jump on the first frame after reversing...
      expect((xOf(tester, 'b') - last).abs(), lessThan(40));
      // ...and it only moves back out from there.
      for (int i = 0; i < 10; i++) {
        await tester.pump(const Duration(milliseconds: 16));
        if (find.text('b').evaluate().isEmpty) break;
        final double now = xOf(tester, 'b');
        expect(now, greaterThanOrEqualTo(last - 1));
        last = now;
      }
      await tester.pumpAndSettle();
      expect(find.text('b'), findsNothing);
    });
  }

  testWidgets('reduced motion swaps visuals for a fade', (tester) async {
    final nav = await pumpApp(tester, disableAnimations: true);
    nav.currentState!.push(
      TransitionPageRoute<void>(
        transition: RouteTransitions.slide(),
        builder: (_) => const Screen(label: 'b'),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 5));
    // Around the new page only: Flutter's own default page transition
    // (for the home page) slides too, since Flutter 3.47.
    expect(
      find.ancestor(of: find.text('b'), matching: find.byType(SlideTransition)),
      findsNothing,
    );
    final double mid = xOf(tester, 'b');
    await tester.pumpAndSettle();
    expect(xOf(tester, 'b'), mid);
  });

  testWidgets('spring timing settles on push and pop', (tester) async {
    final nav = await pumpApp(tester);
    nav.currentState!.push(
      TransitionPageRoute<void>(
        transition: RouteTransitions.slide().withSpring(),
        builder: (_) => const Screen(label: 'b'),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 50));
    expect(xOf(tester, 'b'), greaterThan(0));
    await tester.pumpAndSettle();
    expect(xOf(tester, 'b'), lessThan(400));

    nav.currentState!.pop();
    await tester.pumpAndSettle();
    expect(find.text('b'), findsNothing);
  });

  testWidgets('slide from the end edge comes from the left in RTL', (
    tester,
  ) async {
    final nav = await pumpApp(tester, direction: TextDirection.rtl);
    nav.currentState!.push(
      TransitionPageRoute<void>(
        transition: RouteTransitions.slide(),
        builder: (_) => const Screen(label: 'b'),
      ),
    );
    await tester.pump();
    await tester.pump(half);
    final double mid = xOf(tester, 'b');
    await tester.pumpAndSettle();
    expect(mid, lessThan(xOf(tester, 'b')));
  });

  group('every preset pushes and pops cleanly', () {
    final Map<String, RouteTransition Function()> presets = {
      'fade': RouteTransitions.fade,
      'slide': RouteTransitions.slide,
      'parallax': RouteTransitions.parallax,
      'scale': RouteTransitions.scale,
      'zoom': RouteTransitions.zoom,
      'fadeThrough': RouteTransitions.fadeThrough,
      'sharedAxis.horizontal': () =>
          RouteTransitions.sharedAxis(SharedAxis.horizontal),
      'sharedAxis.vertical': () =>
          RouteTransitions.sharedAxis(SharedAxis.vertical),
      'sharedAxis.scaled': () => RouteTransitions.sharedAxis(SharedAxis.scaled),
      'modal': RouteTransitions.modal,
      'adaptive': RouteTransitions.adaptive,
      'none': RouteTransitions.none,
      'composed': () =>
          RouteTransitions.fade() + RouteTransitions.scale(begin: 0.9),
      'interval': () => RouteTransitions.slide().interval(0.2, 0.8),
    };
    for (final MapEntry<String, RouteTransition Function()> preset
        in presets.entries) {
      testWidgets(preset.key, (tester) async {
        final nav = await pumpApp(tester);
        nav.currentState!.push(
          TransitionPageRoute<void>(
            transition: preset.value(),
            builder: (_) => const Screen(label: 'b'),
          ),
        );
        for (int i = 0; i < 4; i++) {
          await tester.pump(const Duration(milliseconds: 100));
        }
        await tester.pumpAndSettle();
        expect(find.text('b'), findsOneWidget);
        expect(tester.takeException(), isNull);

        nav.currentState!.pop();
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 100));
        await tester.pumpAndSettle();
        expect(find.text('b'), findsNothing);
        expect(find.text('home'), findsOneWidget);
        expect(tester.takeException(), isNull);
      });
    }
  });
}
