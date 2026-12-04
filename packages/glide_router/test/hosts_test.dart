// Pushes are deliberately not awaited: tests pump frames while they run.
// ignore_for_file: unawaited_futures

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:glide_router/glide_router.dart';

import 'helpers.dart';

class ShellRoute extends NavRoute<void> {
  const ShellRoute();
}

class FeedRoute extends NavRoute<void> {
  const FeedRoute();
}

class SearchRoute extends NavRoute<void> {
  const SearchRoute();
}

class CoverAllRoute extends NavRoute<void> {
  const CoverAllRoute();
}

class SignUpFlow extends NavRoute<String> {
  const SignUpFlow();
}

class NameStep extends NavRoute<void> {
  const NameStep();
}

class EmailStep extends NavRoute<void> {
  const EmailStep();
}

/// Keeps a count in its state, to prove tabs keep their state.
class Counter extends StatefulWidget {
  const Counter(this.label, {super.key});
  final String label;
  @override
  State<Counter> createState() => _CounterState();
}

class _CounterState extends State<Counter> {
  int count = 0;
  @override
  Widget build(BuildContext context) {
    builds[widget.label] = (builds[widget.label] ?? 0) + 1;
    return Material(
      child: Center(
        child: TextButton(
          onPressed: () => setState(() => count++),
          child: Text('${widget.label} $count'),
        ),
      ),
    );
  }
}

class HostsModule extends NavModule {
  const HostsModule();

  @override
  void register(NavRegistry routes) {
    routes
      ..add<ShellRoute>(
        (context, _) => NavTabs(
          tabs: const [FeedRoute(), SearchRoute()],
          builder: (context, tabs) => Column(
            children: [
              Expanded(child: tabs.view),
              Row(
                children: [
                  for (final String label in const ['Feed', 'Search'])
                    TextButton(
                      key: ValueKey('tab-$label'),
                      onPressed: () => tabs.select(label == 'Feed' ? 0 : 1),
                      child: Text('go $label'),
                    ),
                ],
              ),
            ],
          ),
        ),
      )
      ..add<FeedRoute>((context, _) => const Counter('feed'))
      ..add<SearchRoute>((context, _) => const Counter('search'))
      ..add<CoverAllRoute>(
        (context, _) => const Screen('cover all'),
        level: NavLevel.root,
      )
      ..addFlow<SignUpFlow>(
        (route) => const NameStep(),
        transition: RouteTransitions.slide(from: TransitionEdge.bottom),
      )
      ..add<NameStep>((context, _) => const Screen('name step'))
      ..add<EmailStep>((context, _) => const Screen('email step'));
  }
}

Future<NavController> pumpShell(
  WidgetTester tester, {
  List<NavGuard> guards = const [],
}) => pumpNav(
  tester,
  modules: const [TestModule(), HostsModule()],
  initial: const ShellRoute(),
  guards: guards,
);

Future<void> goTab(WidgetTester tester, String label) async {
  await tester.tap(find.byKey(ValueKey('tab-$label')));
  await tester.pumpAndSettle();
}

List<Object?> watch<T>(Future<T> future) {
  final List<Object?> values = [];
  future.then(values.add);
  return values;
}

void main() {
  group('tabs', () {
    testWidgets('build lazily and keep their state and stacks', (tester) async {
      await pumpShell(tester);
      expect(find.text('feed 0'), findsOneWidget);
      expect(builds['search'], isNull); // not built until shown
      await tester.tap(find.text('feed 0'));
      await tester.pump();
      navOf(tester, 'feed 1').push(const DetailRoute(1));
      await tester.pumpAndSettle();
      expect(find.text('detail 1'), findsOneWidget);
      expect(find.text('go Feed'), findsOneWidget); // pushed inside the tab

      await goTab(tester, 'Search');
      expect(find.text('search 0'), findsOneWidget);
      expect(find.text('detail 1'), findsNothing);

      await goTab(tester, 'Feed');
      expect(find.text('detail 1'), findsOneWidget);
      navOf(tester, 'detail 1').pop();
      await tester.pumpAndSettle();
      expect(find.text('feed 1'), findsOneWidget); // state kept
    });

    testWidgets('selecting the open tab goes back to its root', (tester) async {
      await pumpShell(tester);
      final results = watch(navOf(tester, 'feed 0').push(const DetailRoute(1)));
      await tester.pumpAndSettle();
      await goTab(tester, 'Feed');
      expect(find.text('detail 1'), findsNothing);
      expect(find.text('feed 0'), findsOneWidget);
      expect(results, [null]);
    });

    testWidgets('a root-level route covers the tabs', (tester) async {
      await pumpShell(tester);
      navOf(tester, 'feed 0').push(const CoverAllRoute());
      await tester.pumpAndSettle();
      expect(find.text('cover all'), findsOneWidget);
      expect(find.text('go Feed'), findsNothing);
    });

    testWidgets('sheets open above the tabs by default', (tester) async {
      final NavController nav = await pumpShell(tester);
      navOf(tester, 'feed 0').push(const SheetRoute());
      await tester.pumpAndSettle();
      expect(nav.root.routes.last, isA<SheetRoute>());
    });

    testWidgets('the controller pushes on the open tab', (tester) async {
      final NavController nav = await pumpShell(tester);
      await goTab(tester, 'Search');
      nav.push(const DetailRoute(3));
      await tester.pumpAndSettle();
      expect(find.text('detail 3'), findsOneWidget);
      expect(nav.visibleStack.routes, [isA<SearchRoute>(), isA<DetailRoute>()]);
      expect(find.text('go Feed'), findsOneWidget);
    });

    testWidgets('back: the open tab first, then the first tab, then out', (
      tester,
    ) async {
      final NavController nav = await pumpShell(tester);
      await goTab(tester, 'Search');
      navOf(tester, 'search 0').push(const DetailRoute(1));
      await tester.pumpAndSettle();

      await pressBack(tester);
      expect(find.text('search 0'), findsOneWidget);
      await pressBack(tester);
      expect(find.text('feed 0'), findsOneWidget); // back to the first tab
      expect(await nav.maybePop(), isFalse); // and then the system's
    });

    testWidgets(
      'Android keeps sending back while back would switch tabs',
      (tester) async {
        // What the app tells Android: whether it wants back presses at all.
        final List<bool> handlesBack = [];
        tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
          SystemChannels.platform,
          (MethodCall call) async {
            if (call.method == 'SystemNavigator.setFrameworkHandlesBack') {
              handlesBack.add(call.arguments as bool);
            }
            return null;
          },
        );
        addTearDown(
          () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
            SystemChannels.platform,
            null,
          ),
        );
        // The app only tells Android while it is in the foreground.
        tester.binding.handleAppLifecycleStateChanged(
          AppLifecycleState.resumed,
        );
        await pumpShell(tester);
        await goTab(tester, 'Search');
        navOf(tester, 'search 0').push(const DetailRoute(1));
        await tester.pumpAndSettle();
        navOf(tester, 'detail 1').pop();
        await tester.pumpAndSettle();
        // At the root of the second tab: back should still come to the app,
        // to return to the first tab.
        expect(handlesBack.last, isTrue);
        await goTab(tester, 'Feed');
        await tester.pumpAndSettle();
        expect(handlesBack.last, isFalse); // first tab's root: the system's
      },
      variant: TargetPlatformVariant.only(TargetPlatform.android),
    );

    testWidgets(
      'predictive back closes the open tab\'s page only',
      (tester) async {
        await pumpShell(tester);
        navOf(tester, 'feed 0').push(const DetailRoute(1));
        await tester.pumpAndSettle();
        await goTab(tester, 'Search');
        navOf(tester, 'search 0').push(const DetailRoute(2));
        await tester.pumpAndSettle();

        await sendBackGesture(tester, 'startBackGesture');
        await sendBackGesture(tester, 'updateBackGestureProgress', 0.5);
        await tester.pump();
        await sendBackGesture(tester, 'commitBackGesture');
        await tester.pumpAndSettle();
        expect(find.text('search 0'), findsOneWidget);
        await goTab(tester, 'Feed');
        expect(find.text('detail 1'), findsOneWidget);
      },
      variant: TargetPlatformVariant.only(TargetPlatform.android),
    );

    testWidgets('a switch animates both tabs, then hides the old one', (
      tester,
    ) async {
      await pumpShell(tester);
      await tester.tap(find.byKey(const ValueKey('tab-Search')));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 100));
      expect(find.text('feed 0'), findsOneWidget); // leaving, still shown
      expect(find.text('search 0'), findsOneWidget);
      await tester.pumpAndSettle();
      expect(find.text('feed 0'), findsNothing); // offstage now
      expect(find.text('feed 0', skipOffstage: false), findsOneWidget);
    });

    testWidgets('tab switches and tab navigators show in events', (
      tester,
    ) async {
      final List<NavigationEvent> events = [];
      addTearDown(NavigationMonitor.listen(events.add));
      await pumpShell(tester);
      await goTab(tester, 'Search');
      navOf(tester, 'search 0').push(const DetailRoute(1));
      await tester.pumpAndSettle();
      expect(
        events.whereType<TabSelected>().single.describe(),
        'tab    FeedRoute tab → SearchRoute tab (in ShellRoute)',
      );
      final RouteChanged push = events.whereType<RouteChanged>().lastWhere(
        (e) => e.action == NavigationAction.push,
      );
      expect(push.route.navigator!.name, 'SearchRoute tab');
      expect(push.route.navigator!.depth, 1);
    });
  });

  testWidgets('switching back mid-switch still animates, then settles', (
    tester,
  ) async {
    await pumpShell(tester);
    await tester.tap(find.byKey(const ValueKey('tab-Search')));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 50));
    await tester.tap(find.byKey(const ValueKey('tab-Feed')));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 50));
    // The second switch is animating: both tabs on screen.
    expect(find.text('feed 0'), findsOneWidget);
    expect(find.text('search 0'), findsOneWidget);
    await tester.pumpAndSettle();
    expect(find.text('feed 0'), findsOneWidget);
    expect(find.text('search 0'), findsNothing);
  });

  group('flows', () {
    testWidgets('steps stack inside the flow; complete closes it with a '
        'result', (tester) async {
      final NavController nav = await pumpShell(tester);
      final results = watch(navOf(tester, 'feed 0').push(const SignUpFlow()));
      await tester.pumpAndSettle();
      expect(find.text('name step'), findsOneWidget);
      navOf(tester, 'name step').push(const EmailStep());
      await tester.pumpAndSettle();
      expect(nav.visibleStack.routes, [isA<NameStep>(), isA<EmailStep>()]);

      NavFlow.of(tester.element(find.text('email step'))).complete('done');
      await tester.pumpAndSettle();
      expect(results, ['done']);
      expect(find.text('feed 0'), findsOneWidget);
    });

    testWidgets('back walks the steps, then leaves the flow', (tester) async {
      await pumpShell(tester);
      final results = watch(navOf(tester, 'feed 0').push(const SignUpFlow()));
      await tester.pumpAndSettle();
      navOf(tester, 'name step').push(const EmailStep());
      await tester.pumpAndSettle();
      await pressBack(tester);
      expect(find.text('name step'), findsOneWidget);
      await pressBack(tester);
      expect(find.text('feed 0'), findsOneWidget);
      expect(results, [null]);
    });

    testWidgets('pop on the first step leaves the flow', (tester) async {
      await pumpShell(tester);
      final results = watch(navOf(tester, 'feed 0').push(const SignUpFlow()));
      await tester.pumpAndSettle();
      navOf(tester, 'name step').pop();
      await tester.pumpAndSettle();
      expect(find.text('feed 0'), findsOneWidget);
      expect(results, [null]);
    });

    testWidgets(
      'predictive back on the first step takes the whole flow',
      (tester) async {
        await pumpShell(tester);
        final results = watch(navOf(tester, 'feed 0').push(const SignUpFlow()));
        await tester.pumpAndSettle();
        await sendBackGesture(tester, 'startBackGesture');
        await sendBackGesture(tester, 'updateBackGestureProgress', 0.5);
        await tester.pump();
        // The flow is sliding away as a whole.
        expect(tester.getTopLeft(find.text('name step')).dy, greaterThan(300));
        await sendBackGesture(tester, 'commitBackGesture');
        await tester.pumpAndSettle();
        expect(results, [null]);
      },
      variant: TargetPlatformVariant.only(TargetPlatform.android),
    );

    testWidgets(
      'an iOS edge swipe closes one step, then the flow',
      (tester) async {
        await pumpShell(tester);
        final results = watch(navOf(tester, 'feed 0').push(const SignUpFlow()));
        await tester.pumpAndSettle();
        final step = watch(navOf(tester, 'name step').push(const EmailStep()));
        await tester.pumpAndSettle();

        Future<void> swipe() async {
          await tester.timedDragFrom(
            const Offset(5, 300),
            const Offset(600, 0),
            const Duration(milliseconds: 500),
          );
          await tester.pumpAndSettle();
        }

        await swipe();
        expect(find.text('name step'), findsOneWidget);
        expect(step, [null]);
        expect(results, isEmpty); // still in the flow
        await swipe();
        expect(find.text('feed 0'), findsOneWidget);
        expect(results, [null]);
      },
      variant: TargetPlatformVariant.only(TargetPlatform.iOS),
    );

    testWidgets('closing a flow completes its steps\' pushes', (tester) async {
      await pumpShell(tester);
      navOf(tester, 'feed 0').push(const SignUpFlow());
      await tester.pumpAndSettle();
      final step = watch(navOf(tester, 'name step').push(const EmailStep()));
      await tester.pumpAndSettle();
      NavFlow.of(tester.element(find.text('email step'))).complete('done');
      await tester.pumpAndSettle();
      expect(step, [null]);
    });

    testWidgets('a push waiting on a guard in a flow that closes gets null', (
      tester,
    ) async {
      final Completer<GuardResult> gate = Completer();
      await pumpShell(
        tester,
        guards: [
          (request) => request.route is EmailStep
              ? gate.future
              : const GuardResult.allow(),
        ],
      );
      navOf(tester, 'feed 0').push(const SignUpFlow());
      await tester.pumpAndSettle();
      final step = watch(navOf(tester, 'name step').push(const EmailStep()));
      NavFlow.of(tester.element(find.text('name step'))).complete('done');
      await tester.pumpAndSettle();
      gate.complete(const GuardResult.allow());
      await tester.pumpAndSettle();
      expect(step, [null]);
      expect(find.text('email step'), findsNothing);
      expect(find.text('feed 0'), findsOneWidget);
    });

    testWidgets('a result of the wrong type is refused', (tester) async {
      await pumpShell(tester);
      navOf(tester, 'feed 0').push(const SignUpFlow());
      await tester.pumpAndSettle();
      expect(
        () => NavFlow.of(tester.element(find.text('name step'))).complete(42),
        throwsArgumentError,
      );
    });
  });
}
