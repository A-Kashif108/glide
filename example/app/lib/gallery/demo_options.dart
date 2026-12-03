import 'package:flutter/material.dart';
import 'package:waypoint_transitions/waypoint_transitions.dart';

import 'catalog.dart';

/// How the gallery navigates to the demo page.
enum PushMode {
  /// A typed route through the app's router (`context.nav.push`).
  router('Typed route'),

  /// `Navigator.push` with a TransitionPageRoute.
  navigator('Navigator.push');

  const PushMode(this.label);
  final String label;
}

/// Which back gesture the demo page uses.
enum GestureChoice {
  platform('Platform default'),
  edge('Edge swipe'),
  anywhere('Swipe anywhere'),
  dragDown('Drag down'),
  none('None');

  const GestureChoice(this.label);
  final String label;

  List<BackGesture>? get gestures => switch (this) {
    GestureChoice.platform => null,
    GestureChoice.edge => const [BackGesture.edge()],
    GestureChoice.anywhere => const [BackGesture.anywhere()],
    GestureChoice.dragDown => const [BackGesture.dragToDismiss()],
    GestureChoice.none => const [],
  };
}

/// Everything the gallery lets you vary, serialisable to a query string so
/// go_router can carry it.
@immutable
class DemoOptions {
  const DemoOptions({
    this.preset = 'parallax',
    this.mode = PushMode.router,
    this.gesture = GestureChoice.platform,
    this.spring = false,
    this.heavy = false,
    this.depth = 1,
  });

  factory DemoOptions.fromQuery(Map<String, String> query) => DemoOptions(
    preset: query['preset'] ?? 'parallax',
    mode: PushMode.router,
    gesture:
        GestureChoice.values.asNameMap()[query['gesture']] ??
        GestureChoice.platform,
    spring: query['spring'] == '1',
    heavy: query['heavy'] == '1',
    depth: int.tryParse(query['depth'] ?? '') ?? 1,
  );

  final String preset;
  final PushMode mode;
  final GestureChoice gesture;
  final bool spring;
  final bool heavy;
  final int depth;

  Map<String, String> toQuery() => {
    'preset': preset,
    'gesture': gesture.name,
    if (spring) 'spring': '1',
    if (heavy) 'heavy': '1',
    'depth': '$depth',
  };

  DemoOptions copyWith({
    String? preset,
    PushMode? mode,
    GestureChoice? gesture,
    bool? spring,
    bool? heavy,
    int? depth,
  }) => DemoOptions(
    preset: preset ?? this.preset,
    mode: mode ?? this.mode,
    gesture: gesture ?? this.gesture,
    spring: spring ?? this.spring,
    heavy: heavy ?? this.heavy,
    depth: depth ?? this.depth,
  );

  RouteTransition transition(BuildContext context) {
    RouteTransition t = entryFor(
      preset,
    ).build(Theme.of(context).colorScheme.surface);
    final List<BackGesture>? gestures = gesture.gestures;
    if (gestures != null) t = t.withGestures(gestures);
    if (spring) t = t.withSpring();
    return t;
  }
}
