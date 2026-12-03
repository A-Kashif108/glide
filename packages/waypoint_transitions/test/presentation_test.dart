// Pushes are deliberately not awaited: tests pump frames while they run.
// ignore_for_file: unawaited_futures

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:waypoint_transitions/waypoint_transitions.dart';

import 'helpers.dart';

final TargetPlatformVariant android = TargetPlatformVariant.only(
  TargetPlatform.android,
);
final TargetPlatformVariant ios = TargetPlatformVariant.only(
  TargetPlatform.iOS,
);

/// A sheet body of a fixed height.
Widget body(String label, {double height = 200}) => SizedBox(
  height: height,
  child: Material(child: Center(child: Text(label))),
);

Future<TransitionPageRoute<T>> present<T>(
  WidgetTester tester,
  GlobalKey<NavigatorState> nav,
  RoutePresentation presentation, {
  Widget? child,
  RouteTransition? transition,
  bool settle = true,
}) async {
  final route = TransitionPageRoute<T>(
    presentation: presentation,
    transition: transition,
    builder: (_) => child ?? body('sheet'),
  );
  nav.currentState!.push(route);
  if (settle) {
    await tester.pumpAndSettle();
  } else {
    await tester.pump();
  }
  return route;
}

/// The rectangle of the surface around [text]: its closest ClipRRect.
Rect surfaceOf(WidgetTester tester, String text) => tester.getRect(
  find.ancestor(of: find.text(text), matching: find.byType(ClipRRect)).first,
);

void main() {
  group('sheet', () {
    testWidgets('sizes to its content and sits on the bottom edge', (
      tester,
    ) async {
      final nav = await pumpApp(tester);
      await present<void>(tester, nav, const SheetPresentation());
      final Rect sheet = surfaceOf(tester, 'sheet');
      expect(sheet.bottom, 600);
      // 200 of content plus the handle (16 + 4 + 8).
      expect(sheet.height, 228);
      // The page underneath is still there, behind the barrier.
      expect(find.text('home'), findsOneWidget);
    });

    testWidgets('moves by its own height, not the screen\'s', (tester) async {
      final nav = await pumpApp(tester);
      await present<void>(tester, nav, const SheetPresentation());
      // Pin the progress at 50% with predictive back.
      await sendBackGesture(tester, 'startBackGesture', 0.5);
      await tester.pump();
      // At 50%, half of the 228-pixel sheet is on screen.
      expect(surfaceOf(tester, 'sheet').top, closeTo(600 - 114, 1));
      await sendBackGesture(tester, 'cancelBackGesture');
      await tester.pumpAndSettle();
      expect(surfaceOf(tester, 'sheet').top, 600 - 228);
    }, variant: android);

    testWidgets('a fixed height factor takes that share of the room', (
      tester,
    ) async {
      final nav = await pumpApp(tester);
      await present<void>(
        tester,
        nav,
        const SheetPresentation(heightFactor: 0.5),
      );
      // Room is the screen minus a 12-pixel gap (no status bar in tests).
      expect(surfaceOf(tester, 'sheet').height, closeTo((600 - 12) / 2, 0.5));
    });

    testWidgets('stays above the keyboard', (tester) async {
      final nav = await pumpApp(tester);
      tester.view.viewInsets = const FakeViewPadding(bottom: 300 * 3);
      addTearDown(tester.view.resetViewInsets);
      await present<void>(tester, nav, const SheetPresentation());
      expect(surfaceOf(tester, 'sheet').bottom, 300);
    });

    testWidgets('a tap on the barrier closes it with no result', (
      tester,
    ) async {
      final nav = await pumpApp(tester);
      final route = await present<String>(
        tester,
        nav,
        const SheetPresentation(),
      );
      String? result = 'unset';
      route.popped.then((value) => result = value);
      await tester.tapAt(const Offset(400, 50));
      await tester.pumpAndSettle();
      expect(route.isActive, isFalse);
      expect(result, isNull);
    });

    testWidgets('returns a result like any route', (tester) async {
      final nav = await pumpApp(tester);
      final route = await present<String>(
        tester,
        nav,
        const SheetPresentation(),
        child: Builder(
          builder: (context) => Material(
            child: TextButton(
              onPressed: () => Navigator.of(context).pop('picked'),
              child: const Text('pick'),
            ),
          ),
        ),
      );
      await tester.tap(find.text('pick'));
      await tester.pumpAndSettle();
      expect(await route.popped, 'picked');
    });

    testWidgets('a non-dismissible sheet ignores the barrier and drags', (
      tester,
    ) async {
      final nav = await pumpApp(tester);
      final route = await present<void>(
        tester,
        nav,
        const SheetPresentation(dismissible: false),
      );
      await tester.tapAt(const Offset(400, 50));
      await tester.pumpAndSettle();
      await tester.drag(find.text('sheet'), const Offset(0, 300));
      await tester.pumpAndSettle();
      expect(route.isActive, isTrue);
    });

    testWidgets(
      'dragging it down closes it, on any platform',
      (tester) async {
        final nav = await pumpApp(tester);
        final route = await present<void>(
          tester,
          nav,
          const SheetPresentation(),
        );
        await tester.timedDrag(
          find.text('sheet'),
          const Offset(0, 200),
          const Duration(milliseconds: 300),
        );
        await tester.pumpAndSettle();
        expect(route.isActive, isFalse);
      },
      variant: TargetPlatformVariant.mobile(),
    );

    testWidgets('a short drag that is let go slowly springs back', (
      tester,
    ) async {
      final nav = await pumpApp(tester);
      final route = await present<void>(tester, nav, const SheetPresentation());
      await tester.timedDrag(
        find.text('sheet'),
        const Offset(0, 40),
        const Duration(seconds: 1),
      );
      await tester.pumpAndSettle();
      expect(route.isActive, isTrue);
      expect(surfaceOf(tester, 'sheet').top, 600 - 228);
    });

    testWidgets(
      'pulling down on a list at the top closes it',
      (tester) async {
        final nav = await pumpApp(tester);
        final route = await present<void>(
          tester,
          nav,
          const SheetPresentation(heightFactor: 0.8),
          child: Material(
            child: ListView(
              children: [
                for (int i = 0; i < 50; i++)
                  SizedBox(height: 50, child: Text('row $i')),
              ],
            ),
          ),
        );
        await tester.timedDrag(
          find.text('row 2'),
          const Offset(0, 400),
          const Duration(milliseconds: 400),
        );
        await tester.pumpAndSettle();
        expect(route.isActive, isFalse);
      },
      variant: TargetPlatformVariant.mobile(),
    );

    testWidgets('a tap on the sheet is not a drag', (tester) async {
      final nav = await pumpApp(tester);
      await present<void>(tester, nav, const SheetPresentation());
      final List<NavigationEvent> events = [];
      addTearDown(NavigationMonitor.listen(events.add));
      await tester.tap(find.text('sheet'));
      await tester.pumpAndSettle();
      expect(events.whereType<TransitionStarted>(), isEmpty);
    });

    testWidgets('a touch the system takes over (its back gesture) leaves '
        'predictive back free to drive the sheet', (tester) async {
      final nav = await pumpApp(tester);
      final route = await present<void>(tester, nav, const SheetPresentation());
      // Android sends the touch, then cancels it when its back gesture
      // claims it, then starts predictive back.
      final TestGesture touch = await tester.startGesture(
        tester.getCenter(find.text('sheet')),
      );
      await touch.cancel();
      await tester.pump();
      expect(route.navigator!.userGestureInProgress, isFalse);
      await sendBackGesture(tester, 'startBackGesture');
      await sendBackGesture(tester, 'updateBackGestureProgress', 0.5);
      await tester.pump();
      expect(surfaceOf(tester, 'sheet').top, greaterThan(600 - 228 + 50));
      await sendBackGesture(tester, 'commitBackGesture');
      await tester.pumpAndSettle();
      expect(route.isActive, isFalse);
    }, variant: android);

    testWidgets('on iOS a sheet has no edge swipe', (tester) async {
      final nav = await pumpApp(tester);
      final route = await present<void>(
        tester,
        nav,
        const SheetPresentation(heightFactor: 1),
      );
      await tester.timedDragFrom(
        const Offset(5, 400),
        const Offset(500, 0),
        const Duration(seconds: 1),
      );
      await tester.pumpAndSettle();
      expect(route.isActive, isTrue);
    }, variant: ios);

    testWidgets('elements underneath stay still while it opens', (
      tester,
    ) async {
      final nav = await pumpApp(
        tester,
        home: Screen(
          label: 'home',
          child: Center(child: const Text('home').reactToTransitions()),
        ),
      );
      final Offset rest = tester.getCenter(find.text('home'));
      await present<void>(
        tester,
        nav,
        const SheetPresentation(),
        settle: false,
      );
      await tester.pump(const Duration(milliseconds: 100));
      expect(tester.getCenter(find.text('home')), rest);
      await tester.pumpAndSettle();
      expect(tester.getCenter(find.text('home')), rest);
    });

    testWidgets('stacked: the page underneath shrinks back, and returns', (
      tester,
    ) async {
      final nav = await pumpApp(tester);
      final double before = tester.getSize(find.byType(Screen)).width;
      final route = await present<void>(
        tester,
        nav,
        const SheetPresentation(stacked: true),
      );
      final Rect behind = tester.getRect(find.byType(Screen));
      expect(behind.width, closeTo(800 * 0.92, 1)); // shrunk back
      expect(behind.top, 10); // and moved down a little
      route.navigator!.pop();
      await tester.pumpAndSettle();
      expect(tester.getSize(find.byType(Screen)).width, before);
    });

    testWidgets('stacked also works over a plain MaterialPageRoute', (
      tester,
    ) async {
      final nav = await pumpApp(tester);
      nav.currentState!.push(
        MaterialPageRoute<void>(builder: (_) => const Screen(label: 'mat')),
      );
      await tester.pumpAndSettle();
      Finder mat() =>
          find.ancestor(of: find.text('mat'), matching: find.byType(Screen));
      expect(tester.getRect(mat()).width, 800);
      await present<void>(tester, nav, const SheetPresentation(stacked: true));
      expect(tester.getRect(mat()).width, closeTo(800 * 0.92, 1));
    });

    testWidgets('works as a Pages API page', (tester) async {
      List<Page<void>> pages = const [
        TransitionPage<void>(
          key: ValueKey('home'),
          child: Screen(label: 'home'),
        ),
      ];
      late StateSetter update;
      await tester.pumpWidget(
        MaterialApp(
          home: StatefulBuilder(
            builder: (context, setState) {
              update = setState;
              return Navigator(
                pages: pages,
                onDidRemovePage: (page) =>
                    setState(() => pages = [...pages]..remove(page)),
              );
            },
          ),
        ),
      );
      update(
        () => pages = [
          ...pages,
          TransitionPage<void>(
            key: const ValueKey('sheet'),
            presentation: const SheetPresentation(),
            child: body('sheet'),
          ),
        ],
      );
      await tester.pumpAndSettle();
      expect(surfaceOf(tester, 'sheet').bottom, 600);
      expect(find.text('home'), findsOneWidget);
      // The barrier closes it, and the router hears about it.
      await tester.tapAt(const Offset(400, 50));
      await tester.pumpAndSettle();
      expect(find.text('sheet'), findsNothing);
      expect(pages, hasLength(1));
    });
  });

  testWidgets('surfaces follow PresentationTheme, else the phone', (
    tester,
  ) async {
    Color sheetColor() => tester
        .widget<ColoredBox>(
          find
              .ancestor(
                of: find.text('sheet'),
                matching: find.byType(ColoredBox),
              )
              .last,
        )
        .color;
    tester.platformDispatcher.platformBrightnessTestValue = Brightness.dark;
    addTearDown(tester.platformDispatcher.clearPlatformBrightnessTestValue);
    final nav = await pumpApp(tester);
    final route = await present<void>(tester, nav, const SheetPresentation());
    expect(sheetColor(), const Color(0xFF2B2930)); // the phone is dark
    route.navigator!.pop();
    await tester.pumpAndSettle();

    final themed = GlobalKey<NavigatorState>();
    await tester.pumpWidget(
      MaterialApp(
        navigatorKey: themed,
        builder: (context, child) => PresentationTheme(
          surfaceColor: const Color(0xFFFFEEDD),
          child: child!,
        ),
        home: const Screen(label: 'home'),
      ),
    );
    await present<void>(tester, themed, const SheetPresentation());
    expect(sheetColor(), const Color(0xFFFFEEDD)); // the app's, not dark
  });

  group('dialog', () {
    testWidgets('is centred and closes from the barrier', (tester) async {
      final nav = await pumpApp(tester);
      final route = await present<void>(
        tester,
        nav,
        const DialogPresentation(),
        child: body('dialog', height: 120),
      );
      final Rect dialog = surfaceOf(tester, 'dialog');
      expect(dialog.center, const Offset(400, 300));
      expect(dialog.width, 560);
      await tester.tapAt(const Offset(20, 20));
      await tester.pumpAndSettle();
      expect(route.isActive, isFalse);
    });

    testWidgets('a non-dismissible dialog stays', (tester) async {
      final nav = await pumpApp(tester);
      final route = await present<void>(
        tester,
        nav,
        const DialogPresentation(dismissible: false),
        child: body('dialog', height: 120),
      );
      await tester.tapAt(const Offset(20, 20));
      await tester.pumpAndSettle();
      expect(route.isActive, isTrue);
    });

    testWidgets('Android: expands vertically from its centre, never '
        'scaled', (tester) async {
      final nav = await pumpApp(tester);
      await present<void>(
        tester,
        nav,
        const DialogPresentation(),
        child: body('dialog', height: 120),
        settle: false,
      );
      await tester.pump(const Duration(milliseconds: 1));
      // Full width from the start: the container opens, it doesn't grow.
      expect(surfaceOf(tester, 'dialog').width, 560);
      final RenderClipRect clip = tester.renderObject(
        find
            .ancestor(of: find.text('dialog'), matching: find.byType(ClipRect))
            .first,
      );
      final Rect open = clip.clipper!.getClip(clip.size);
      expect(open.height, lessThan(clip.size.height));
      expect(open.center.dy, closeTo(clip.size.height / 2, 0.01));
      await tester.pumpAndSettle();
      expect(surfaceOf(tester, 'dialog').width, 560);
    }, variant: android);

    testWidgets('iOS: scales in uniformly, then only fades out', (
      tester,
    ) async {
      final nav = await pumpApp(tester);
      final route = await present<void>(
        tester,
        nav,
        const DialogPresentation(),
        child: body('dialog', height: 120),
        settle: false,
      );
      await tester.pump(const Duration(milliseconds: 1));
      expect(surfaceOf(tester, 'dialog').width, greaterThan(560));
      await tester.pumpAndSettle();
      route.navigator!.pop();
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 60));
      expect(surfaceOf(tester, 'dialog').width, 560); // no scale on exit
      await tester.pumpAndSettle();
    }, variant: ios);
  });

  group('side panel', () {
    testWidgets('sits on the end edge and swipes away towards it', (
      tester,
    ) async {
      final nav = await pumpApp(tester);
      final route = await present<void>(
        tester,
        nav,
        const SidePanelPresentation(width: 300),
        child: const Material(child: Center(child: Text('panel'))),
      );
      final Rect panel = surfaceOf(tester, 'panel');
      expect(panel, const Rect.fromLTWH(500, 0, 300, 600));
      await tester.timedDrag(
        find.text('panel'),
        const Offset(200, 0),
        const Duration(milliseconds: 300),
      );
      await tester.pumpAndSettle();
      expect(route.isActive, isFalse);
    });

    testWidgets('start edge mirrors in RTL', (tester) async {
      final nav = await pumpApp(tester, direction: TextDirection.rtl);
      await present<void>(
        tester,
        nav,
        const SidePanelPresentation(edge: TransitionEdge.start, width: 300),
        child: const Material(child: Center(child: Text('panel'))),
      );
      expect(surfaceOf(tester, 'panel').left, 500);
    });
  });

  group('popover', () {
    testWidgets('opens below an anchor in the top half, lined up with it', (
      tester,
    ) async {
      final nav = await pumpApp(tester);
      const Rect anchor = Rect.fromLTWH(40, 60, 100, 40);
      await present<void>(
        tester,
        nav,
        const PopoverPresentation(anchor: anchor),
        child: body('menu', height: 150),
      );
      final Rect menu = surfaceOf(tester, 'menu');
      expect(menu.top, anchor.bottom + 8);
      expect(menu.left, anchor.left);
    });

    testWidgets('opens above an anchor in the bottom right', (tester) async {
      final nav = await pumpApp(tester);
      const Rect anchor = Rect.fromLTWH(660, 500, 100, 40);
      await present<void>(
        tester,
        nav,
        const PopoverPresentation(anchor: anchor),
        child: body('menu', height: 150),
      );
      final Rect menu = surfaceOf(tester, 'menu');
      expect(menu.bottom, anchor.top - 8);
      expect(menu.right, anchor.right);
    });

    testWidgets('stays on screen when the anchor is near the edge', (
      tester,
    ) async {
      final nav = await pumpApp(tester);
      const Rect anchor = Rect.fromLTWH(760, 20, 30, 30);
      await present<void>(
        tester,
        nav,
        const PopoverPresentation(anchor: anchor),
        child: body('menu', height: 150),
      );
      final Rect menu = surfaceOf(tester, 'menu');
      expect(menu.right, lessThanOrEqualTo(800 - 12));
    });
  });

  group('cover', () {
    testWidgets('hides the page underneath once it has arrived', (
      tester,
    ) async {
      final nav = await pumpApp(tester);
      await present<void>(
        tester,
        nav,
        const CoverPresentation(),
        child: const Screen(label: 'cover'),
      );
      expect(find.text('cover'), findsOneWidget);
      expect(find.text('home'), findsNothing);
    });
  });

  testWidgets('a reveal on a sheet shapes the sheet; the page underneath '
      'stays still and undimmed', (tester) async {
    final nav = await pumpApp(
      tester,
      home: Screen(
        label: 'home',
        child: Align(
          alignment: Alignment.topCenter,
          child: const SizedBox(
            height: 60,
            child: Center(child: Text('row')),
          ).reactToTransitions(),
        ),
      ),
    );
    final Rect row = tester.getRect(find.text('row'));
    Finder dimBelow() => find.byWidgetPredicate(
      (w) => w is ColoredBox && w.color == const Color.fromRGBO(0, 0, 0, 0.25),
    );
    double rowOpacity() => tester
        .widget<Opacity>(
          find
              .ancestor(of: find.text('row'), matching: find.byType(Opacity))
              .first,
        )
        .opacity;

    await present<void>(
      tester,
      nav,
      const SheetPresentation(),
      transition: RouteTransitions.blob(origin: row),
      settle: false,
    );
    for (final int ms in [100, 300, 1000]) {
      await tester.pump(Duration(milliseconds: ms));
      // The tapped row neither moves nor hides: the page is still in view.
      expect(tester.getRect(find.text('row')), row, reason: '$ms ms');
      expect(rowOpacity(), 1, reason: '$ms ms');
    }
    await tester.pumpAndSettle();
    expect(dimBelow(), findsNothing); // only the barrier dims
    expect(surfaceOf(tester, 'sheet').bottom, 600);
  });

  testWidgets('a reveal on a full page still moves the page underneath', (
    tester,
  ) async {
    final nav = await pumpApp(
      tester,
      home: Screen(
        label: 'home',
        child: Align(
          alignment: Alignment.topCenter,
          child: const SizedBox(
            height: 60,
            child: Center(child: Text('row')),
          ).reactToTransitions(),
        ),
      ),
    );
    final Rect row = tester.getRect(find.text('row'));
    await present<void>(
      tester,
      nav,
      const PagePresentation(),
      child: const Screen(label: 'page'),
      transition: RouteTransitions.blob(
        origin: const Rect.fromLTWH(0, 500, 80, 80),
      ),
      settle: false,
    );
    await tester.pump(const Duration(milliseconds: 300));
    expect(tester.getRect(find.text('row')), isNot(row));
  });

  testWidgets('any transition works on a presented surface', (tester) async {
    final nav = await pumpApp(tester);
    await present<void>(
      tester,
      nav,
      const SheetPresentation(),
      transition: RouteTransitions.fade(),
      settle: false,
    );
    await tester.pump(const Duration(milliseconds: 150));
    final FadeTransition fade = tester.widget(
      find
          .ancestor(
            of: find.text('sheet'),
            matching: find.byType(FadeTransition),
          )
          .first,
    );
    expect(fade.opacity.value, inExclusiveRange(0, 1));
    // Still placed by the sheet.
    await tester.pumpAndSettle();
    expect(surfaceOf(tester, 'sheet').bottom, 600);
  });
}
