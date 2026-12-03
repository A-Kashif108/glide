// Pushes are deliberately not awaited: tests pump frames while they run.
// ignore_for_file: unawaited_futures

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:waypoint_transitions/waypoint_transitions.dart';

import 'helpers.dart';

final TargetPlatformVariant ios = TargetPlatformVariant.only(
  TargetPlatform.iOS,
);
final TargetPlatformVariant android = TargetPlatformVariant.only(
  TargetPlatform.android,
);

/// Records events for one test.
List<NavigationEvent> record() {
  final List<NavigationEvent> events = [];
  final VoidCallback stop = NavigationMonitor.listen(events.add);
  addTearDown(stop);
  return events;
}

Iterable<RouteChanged> changes(List<NavigationEvent> events) =>
    events.whereType<RouteChanged>();

TransitionPageRoute<T> page<T>(
  String name, {
  RoutePresentation presentation = const PagePresentation(),
  RouteTransition? transition,
}) => TransitionPageRoute<T>(
  settings: RouteSettings(name: name),
  presentation: presentation,
  transition: transition ?? RouteTransitions.slide(),
  builder: (_) => Screen(label: name),
);

void main() {
  testWidgets('push and pop: where, what, and how long', (tester) async {
    final nav = await pumpApp(tester);
    final events = record();

    nav.currentState!.push(page<void>('/detail'));
    await tester.pumpAndSettle();
    nav.currentState!.pop();
    await tester.pumpAndSettle();

    final List<RouteChanged> routes = changes(events).toList();
    expect(routes.map((e) => e.action), [
      NavigationAction.push,
      NavigationAction.pop,
    ]);
    final RouteChanged push = routes.first;
    expect(push.route.name, '/detail');
    expect(push.route.widget, 'Screen');
    expect(push.route.kind, 'page');
    expect(push.route.transition, 'slide');
    expect(push.route.navigator!.name, 'root');
    expect(push.route.navigator!.depth, 0);
    expect(push.other!.label, '/'); // MaterialApp's home route
    expect(routes.last.cause, PopCause.code);
    expect(routes.last.route.id, push.route.id);

    final List<TransitionEnded> ends = events
        .whereType<TransitionEnded>()
        .toList();
    expect(ends.map((e) => (e.forward, e.completed)), [
      (true, true),
      (false, true),
    ]);
    expect(ends.first.elapsed, greaterThan(Duration.zero));
    expect(ends.first.driver, TransitionDriver.curve);
  });

  testWidgets('a push ends when its animation does, not on the measuring '
      'frame', (tester) async {
    // MaterialApp has a HeroController, which builds a new page offstage at
    // full progress for one frame before it animates.
    final nav = await pumpApp(tester);
    final events = record();
    nav.currentState!.push(page<void>('/a')); // 300ms slide
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 150));
    expect(events.whereType<TransitionStarted>(), hasLength(1));
    expect(events.whereType<TransitionEnded>(), isEmpty);
    await tester.pump(const Duration(milliseconds: 200));
    expect(events.whereType<TransitionEnded>().single.completed, isTrue);
  });

  testWidgets('every event reads as one line', (tester) async {
    final nav = await pumpApp(tester);
    final events = record();
    nav.currentState!.push(
      page<void>('/profile', presentation: const SheetPresentation()),
    );
    await tester.pumpAndSettle();
    expect(
      changes(events).single.describe(),
      'push   /profile (Screen, sheet, slide) on root, over /',
    );
    expect(
      events.whereType<TransitionEnded>().single.describe(),
      startsWith('enter done /profile in '),
    );
  });

  testWidgets('a builder route is named after its widget', (tester) async {
    final nav = await pumpApp(tester);
    final events = record();
    nav.currentState!.push(
      TransitionPageRoute<void>(builder: (_) => const Screen(label: 'x')),
    );
    await tester.pumpAndSettle();
    expect(changes(events).single.route.label, 'Screen');
  });

  testWidgets('a back swipe is a swipe; letting go early is cancelled', (
    tester,
  ) async {
    final nav = await pumpApp(tester);
    nav.currentState!.push(page<void>('/a'));
    await tester.pumpAndSettle();
    final events = record();

    // Not far enough: comes back.
    await tester.timedDragFrom(
      const Offset(5, 300),
      const Offset(100, 0),
      const Duration(seconds: 1),
    );
    await tester.pumpAndSettle();
    expect(changes(events), isEmpty);
    final TransitionEnded cancelled = events
        .whereType<TransitionEnded>()
        .single;
    expect(cancelled.completed, isFalse);
    expect(cancelled.driver, TransitionDriver.gesture);

    // Far enough: pops.
    events.clear();
    await tester.timedDragFrom(
      const Offset(5, 300),
      const Offset(600, 0),
      const Duration(seconds: 1),
    );
    await tester.pumpAndSettle();
    expect(changes(events).single.cause, PopCause.swipe);
    expect(events.whereType<TransitionEnded>().single.completed, isTrue);
  }, variant: ios);

  testWidgets('predictive back is reported as such', (tester) async {
    final nav = await pumpApp(tester);
    nav.currentState!.push(page<void>('/a'));
    await tester.pumpAndSettle();
    final events = record();
    await sendBackGesture(tester, 'startBackGesture');
    await sendBackGesture(tester, 'updateBackGestureProgress', 0.4);
    await tester.pump();
    await sendBackGesture(tester, 'commitBackGesture');
    await tester.pumpAndSettle();
    expect(changes(events).single.cause, PopCause.predictiveBack);
    expect(
      events.whereType<TransitionStarted>().single.driver,
      TransitionDriver.predictiveBack,
    );
  }, variant: android);

  testWidgets('a barrier tap is reported as such', (tester) async {
    final nav = await pumpApp(tester);
    nav.currentState!.push(
      page<void>(
        '/sheet',
        presentation: const SheetPresentation(),
        transition: const SheetPresentation().transition,
      ),
    );
    await tester.pumpAndSettle();
    final events = record();
    await tester.tapAt(const Offset(400, 5)); // above the sheet
    await tester.pumpAndSettle();
    expect(changes(events).single.cause, PopCause.barrier);

    // A later pop from code isn't mistaken for a barrier tap.
    nav.currentState!.push(
      page<void>('/sheet2', presentation: const SheetPresentation()),
    );
    await tester.pumpAndSettle();
    events.clear();
    nav.currentState!.pop();
    await tester.pumpAndSettle();
    expect(changes(events).single.cause, PopCause.code);
  });

  testWidgets('a pop that only closes a local history entry is not a pop', (
    tester,
  ) async {
    final nav = await pumpApp(tester);
    final route = page<void>('/a');
    nav.currentState!.push(route);
    await tester.pumpAndSettle();
    final events = record();
    // What an open drawer or persistent bottom sheet does.
    route.addLocalHistoryEntry(LocalHistoryEntry());
    nav.currentState!.pop();
    await tester.pumpAndSettle();
    expect(route.isActive, isTrue);
    expect(changes(events), isEmpty);
    expect(events.whereType<TransitionStarted>(), isEmpty);

    nav.currentState!.pop();
    await tester.pumpAndSettle();
    expect(changes(events).single.action, NavigationAction.pop);
    expect(events.whereType<TransitionEnded>().single.completed, isTrue);
  });

  testWidgets('listening after a push is safe when the navigator goes', (
    tester,
  ) async {
    final nav = await pumpApp(tester);
    nav.currentState!.push(page<void>('/a'));
    await tester.pumpAndSettle();
    final events = record();
    // The whole app goes, routes and navigator together.
    await tester.pumpWidget(const SizedBox());
    await tester.pump();
    expect(
      changes(events).map((e) => e.action),
      contains(NavigationAction.remove),
    );
  });

  testWidgets('pushReplacement reports the push and the removal', (
    tester,
  ) async {
    final nav = await pumpApp(tester);
    nav.currentState!.push(page<void>('/a'));
    await tester.pumpAndSettle();
    final events = record();
    nav.currentState!.pushReplacement(page<void>('/b'));
    await tester.pumpAndSettle();
    expect(changes(events).map((e) => '${e.action.name} ${e.route.label}'), [
      'push /b',
      'remove /a',
    ]);
  });

  testWidgets('routes from elsewhere are reported through the observer', (
    tester,
  ) async {
    final events = record();
    final nav = GlobalKey<NavigatorState>();
    await tester.pumpWidget(
      MaterialApp(
        navigatorKey: nav,
        navigatorObservers: [NavigationMonitor.observer()],
        home: const Screen(label: 'home'),
      ),
    );
    await tester.pumpAndSettle();
    events.clear();

    nav.currentState!.push(
      MaterialPageRoute<void>(
        settings: const RouteSettings(name: '/material'),
        builder: (_) => const Screen(label: 'm'),
      ),
    );
    await tester.pumpAndSettle();
    // Ours are reported once, not again by the observer.
    nav.currentState!.push(page<void>('/ours'));
    await tester.pumpAndSettle();
    nav.currentState!.pop();
    await tester.pumpAndSettle();
    nav.currentState!.pop();
    await tester.pumpAndSettle();

    expect(changes(events).map((e) => '${e.action.name} ${e.route.label}'), [
      'push /material',
      'push /ours',
      'pop /ours',
      'pop /material',
    ]);
    final RouteChanged material = changes(events).first;
    expect(material.route.kind, 'MaterialPageRoute');
    expect(material.route.navigator!.name, 'root');
  });

  testWidgets('nested navigators are told apart', (tester) async {
    final events = record();
    final inner = GlobalKey<NavigatorState>(debugLabel: 'home-tab');
    final other = GlobalKey<NavigatorState>();
    NavigationMonitor.nameNavigator(other, 'search-tab');
    await tester.pumpWidget(
      MaterialApp(
        home: Row(
          children: [
            Expanded(
              child: Navigator(
                key: inner,
                onGenerateRoute: (_) => page<void>('/inner-root'),
              ),
            ),
            Expanded(
              child: Navigator(
                key: other,
                onGenerateRoute: (_) => page<void>('/other-root'),
              ),
            ),
          ],
        ),
      ),
    );
    await tester.pumpAndSettle();
    events.clear();
    inner.currentState!.push(page<void>('/feed'));
    other.currentState!.push(page<void>('/results'));
    await tester.pumpAndSettle();
    final List<RouteChanged> routes = changes(events).toList();
    expect(routes[0].route.navigator!.name, 'home-tab');
    expect(routes[0].route.navigator!.depth, 1);
    expect(routes[1].route.navigator!.name, 'search-tab');
  });

  testWidgets('history keeps recent events; nothing is kept when no one '
      'listens', (tester) async {
    final nav = await pumpApp(tester);
    nav.currentState!.push(page<void>('/unheard'));
    await tester.pumpAndSettle();
    expect(
      NavigationMonitor.history.whereType<RouteChanged>().where(
        (e) => e.route.label == '/unheard',
      ),
      isEmpty,
    );
    record();
    nav.currentState!.push(page<void>('/heard'));
    await tester.pumpAndSettle();
    expect(
      NavigationMonitor.history.whereType<RouteChanged>().last.route.label,
      '/heard',
    );
  });

  testWidgets('logToConsole prints route changes and endings', (tester) async {
    final List<String> lines = [];
    final VoidCallback stop = NavigationMonitor.logToConsole(
      frames: false,
      printer: lines.add,
    );
    addTearDown(stop);
    final nav = await pumpApp(tester);
    nav.currentState!.push(page<void>('/a'));
    await tester.pumpAndSettle();
    expect(lines, [
      '[nav] push   /a (Screen, slide) on root, over /',
      startsWith('[nav]   enter done /a in '),
    ]);
  });

  testWidgets('a throwing listener does not break navigation', (tester) async {
    final nav = await pumpApp(tester);
    bool thrown = false;
    final VoidCallback stop = NavigationMonitor.listen((_) {
      if (thrown) return;
      thrown = true;
      throw StateError('oops');
    });
    addTearDown(stop);
    final events = record();
    nav.currentState!.push(page<void>('/a'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNotNull);
    expect(changes(events), isNotEmpty);
    expect(find.text('/a'), findsOneWidget);
  });
}
