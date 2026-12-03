// Pins every preset at exactly 50% progress (predictive back sets progress
// directly and linearly) and checks what both pages look like there.

// ignore_for_file: unawaited_futures

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:waypoint_transitions/waypoint_transitions.dart';

import 'helpers.dart';

/// Product of every fade between [text] and the root.
double opacityOf(WidgetTester tester, String text) {
  double opacity = 1;
  tester.element(find.text(text)).visitAncestorElements((element) {
    final Widget widget = element.widget;
    if (widget is FadeTransition) opacity *= widget.opacity.value;
    return true;
  });
  return opacity;
}

Rect rectOf(WidgetTester tester, String text) =>
    tester.getRect(find.text(text));

/// Pushes [transition], records both pages at rest, then holds the
/// transition at exactly 50%.
Future<({Rect homeRest, Rect bRest})> holdAtHalf(
  WidgetTester tester,
  RouteTransition transition,
) async {
  final nav = await pumpApp(tester);
  final Rect homeRest = rectOf(tester, 'home');
  nav.currentState!.push(
    TransitionPageRoute<void>(
      transition: transition,
      builder: (_) => const Screen(label: 'b'),
    ),
  );
  await tester.pumpAndSettle();
  final Rect bRest = rectOf(tester, 'b');
  await sendBackGesture(tester, 'startBackGesture');
  await sendBackGesture(tester, 'updateBackGestureProgress', 0.5);
  await tester.pump();
  return (homeRest: homeRest, bRest: bRest);
}

final TargetPlatformVariant android = TargetPlatformVariant.only(
  TargetPlatform.android,
);

void main() {
  testWidgets('fade', (tester) async {
    final rest = await holdAtHalf(tester, RouteTransitions.fade());
    expect(opacityOf(tester, 'b'), closeTo(0.5, 1e-6));
    expect(rectOf(tester, 'b'), rest.bRest);
    expect(rectOf(tester, 'home'), rest.homeRest);
  }, variant: android);

  testWidgets('slide', (tester) async {
    final rest = await holdAtHalf(tester, RouteTransitions.slide());
    expect(rectOf(tester, 'b').left - rest.bRest.left, closeTo(400, 1e-6));
    expect(opacityOf(tester, 'b'), 1);
    expect(rectOf(tester, 'home'), rest.homeRest);
  }, variant: android);

  testWidgets('slide from the bottom', (tester) async {
    final rest = await holdAtHalf(
      tester,
      RouteTransitions.slide(from: TransitionEdge.bottom),
    );
    expect(rectOf(tester, 'b').top - rest.bRest.top, closeTo(300, 1e-6));
  }, variant: android);

  testWidgets('parallax moves the page underneath a sixth of the width', (
    tester,
  ) async {
    final rest = await holdAtHalf(tester, RouteTransitions.parallax());
    expect(rectOf(tester, 'b').left - rest.bRest.left, closeTo(400, 1e-6));
    expect(
      rectOf(tester, 'home').left - rest.homeRest.left,
      closeTo(-800 / 3 / 2, 1e-6),
    );
  }, variant: android);

  testWidgets('scale', (tester) async {
    final rest = await holdAtHalf(tester, RouteTransitions.scale());
    expect(rectOf(tester, 'b').width / rest.bRest.width, closeTo(0.925, 1e-6));
    expect(rectOf(tester, 'b').center, rest.bRest.center);
  }, variant: android);

  testWidgets('zoom', (tester) async {
    final rest = await holdAtHalf(tester, RouteTransitions.zoom());
    expect(opacityOf(tester, 'b'), closeTo(0.5 / 0.6, 1e-6));
    expect(rectOf(tester, 'b').width / rest.bRest.width, closeTo(0.925, 1e-6));
    expect(
      rectOf(tester, 'home').width / rest.homeRest.width,
      closeTo(1.025, 1e-6),
    );
  }, variant: android);

  testWidgets('fade through', (tester) async {
    await holdAtHalf(tester, RouteTransitions.fadeThrough());
    expect(opacityOf(tester, 'b'), closeTo(0.15 / 0.65, 1e-6));
    expect(opacityOf(tester, 'home'), closeTo(0, 1e-6));
  }, variant: android);

  testWidgets('shared axis horizontal', (tester) async {
    final rest = await holdAtHalf(
      tester,
      RouteTransitions.sharedAxis(SharedAxis.horizontal),
    );
    expect(rectOf(tester, 'b').left - rest.bRest.left, closeTo(15, 1e-6));
    expect(opacityOf(tester, 'b'), closeTo(0.2 / 0.7, 1e-6));
    expect(
      rectOf(tester, 'home').left - rest.homeRest.left,
      closeTo(-15, 1e-6),
    );
    expect(opacityOf(tester, 'home'), closeTo(0, 1e-6));
  }, variant: android);

  testWidgets('shared axis vertical', (tester) async {
    final rest = await holdAtHalf(
      tester,
      RouteTransitions.sharedAxis(SharedAxis.vertical),
    );
    expect(rectOf(tester, 'b').top - rest.bRest.top, closeTo(15, 1e-6));
    expect(rectOf(tester, 'home').top - rest.homeRest.top, closeTo(-15, 1e-6));
  }, variant: android);

  testWidgets('shared axis scaled', (tester) async {
    final rest = await holdAtHalf(
      tester,
      RouteTransitions.sharedAxis(SharedAxis.scaled),
    );
    expect(rectOf(tester, 'b').width / rest.bRest.width, closeTo(0.9, 1e-6));
    expect(
      rectOf(tester, 'home').width / rest.homeRest.width,
      closeTo(1.05, 1e-6),
    );
  }, variant: android);

  testWidgets('modal', (tester) async {
    final rest = await holdAtHalf(tester, RouteTransitions.modal());
    expect(rectOf(tester, 'b').top - rest.bRest.top, closeTo(300, 1e-6));
  }, variant: android);

  testWidgets('adaptive on Android is Material\'s forward and backward: '
      'the old page has faded out by half way, the new one is fading in', (
    tester,
  ) async {
    expect(RouteTransitions.adaptive().label, 'fadeForwards');
    await holdAtHalf(tester, RouteTransitions.adaptive());
    expect(opacityOf(tester, 'home'), 0); // gone before...
    expect(opacityOf(tester, 'b'), inExclusiveRange(0, 1)); // ...b fades in
  }, variant: android);

  testWidgets('lateral: both pages slide the full width together, no fade', (
    tester,
  ) async {
    final rest = await holdAtHalf(tester, RouteTransitions.lateral());
    expect(rectOf(tester, 'b').left - rest.bRest.left, closeTo(400, 1e-6));
    expect(
      rectOf(tester, 'home').left - rest.homeRest.left,
      closeTo(-400, 1e-6),
    );
    expect(opacityOf(tester, 'b'), 1);
    expect(opacityOf(tester, 'home'), 1);
  }, variant: android);

  testWidgets('composed fade + scale applies both', (tester) async {
    final rest = await holdAtHalf(
      tester,
      RouteTransitions.fade() + RouteTransitions.scale(begin: 0.9),
    );
    expect(opacityOf(tester, 'b'), closeTo(0.5, 1e-6));
    expect(rectOf(tester, 'b').width / rest.bRest.width, closeTo(0.95, 1e-6));
  }, variant: android);

  testWidgets('interval plays only inside its window', (tester) async {
    await holdAtHalf(tester, RouteTransitions.fade().interval(0, 0.25));
    expect(opacityOf(tester, 'b'), 1); // window already finished at 50%
  }, variant: android);
}
