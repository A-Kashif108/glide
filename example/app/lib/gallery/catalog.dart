import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:waypoint_transitions/waypoint_transitions.dart';

/// One entry in the gallery.
class CatalogEntry {
  const CatalogEntry(this.id, this.label, this.description, this.build);

  final String id;
  final String label;
  final String description;

  /// Builds the transition. [fill] is the theme surface colour, for presets
  /// that cross-fade through a background.
  final RouteTransition Function(Color fill) build;
}

/// Every transition the gallery can show.
final List<CatalogEntry> catalog = [
  CatalogEntry(
    'fadeForwards',
    'Forward and backward (M3, Android)',
    'Down a level: a short slide; the old page fades out, then the new one '
        'fades in. The Android default.',
    (_) => RouteTransitions.fadeForwards(),
  ),
  CatalogEntry(
    'lateral',
    'Lateral (M3)',
    'Between peers (tabs, carousels): both pages slide the full width '
        'together, no fade.',
    (_) => RouteTransitions.lateral(),
  ),
  CatalogEntry(
    'fade',
    'Fade',
    'New page fades in over the old one.',
    (_) => RouteTransitions.fade(),
  ),
  CatalogEntry(
    'slide',
    'Slide',
    'New page slides in from the end edge.',
    (_) => RouteTransitions.slide(),
  ),
  CatalogEntry(
    'slideUp',
    'Slide up',
    'New page slides in from the bottom.',
    (_) => RouteTransitions.slide(from: TransitionEdge.bottom),
  ),
  CatalogEntry(
    'parallax',
    'Parallax',
    'iOS style: the old page drifts back and dims.',
    (_) => RouteTransitions.parallax(),
  ),
  CatalogEntry(
    'scale',
    'Scale',
    'New page grows from 85%.',
    (_) => RouteTransitions.scale(),
  ),
  CatalogEntry(
    'zoom',
    'Zoom',
    'Android style: both pages zoom.',
    (_) => RouteTransitions.zoom(),
  ),
  CatalogEntry(
    'fadeThrough',
    'Fade through',
    'Material: old fades out, then new fades and scales in.',
    (fill) => RouteTransitions.fadeThrough(fillColor: fill),
  ),
  CatalogEntry(
    'sharedX',
    'Shared axis X',
    'Material: both pages move sideways while cross-fading.',
    (fill) =>
        RouteTransitions.sharedAxis(SharedAxis.horizontal, fillColor: fill),
  ),
  CatalogEntry(
    'sharedY',
    'Shared axis Y',
    'Material: both pages move vertically while cross-fading.',
    (fill) => RouteTransitions.sharedAxis(SharedAxis.vertical, fillColor: fill),
  ),
  CatalogEntry(
    'sharedZ',
    'Shared axis Z',
    'Material: both pages scale while cross-fading.',
    (fill) => RouteTransitions.sharedAxis(SharedAxis.scaled, fillColor: fill),
  ),
  CatalogEntry(
    'modal',
    'Modal',
    'Sheet that slides up; drag down to dismiss on iOS.',
    (_) => RouteTransitions.modal(),
  ),
  CatalogEntry(
    'fadeScale',
    'Fade + scale (composed)',
    'Two presets combined with +.',
    (_) => RouteTransitions.fade() + RouteTransitions.scale(begin: 0.92),
  ),
  CatalogEntry(
    'staggered',
    'Staggered (interval)',
    'Fade over the first half, slide over the whole transition.',
    (_) =>
        RouteTransitions.fade().interval(0, 0.5) +
        RouteTransitions.slide(from: TransitionEdge.bottom),
  ),
  CatalogEntry(
    'cube',
    'Cube (custom)',
    'Hand-written builders for both pages: a 3D cube turn.',
    (_) => cube,
  ),
];

/// A custom transition written from scratch: both pages rotate like two
/// faces of a cube, joined at the edge where they meet.
final RouteTransition cube = RouteTransition(
  duration: const Duration(milliseconds: 500),
  enter: (context, animation, child) => AnimatedBuilder(
    animation: animation,
    builder: (context, child) => FractionalTranslation(
      // The incoming face's left edge travels with the outgoing face's
      // right edge.
      translation: Offset(1 - animation.value, 0),
      child: Transform(
        alignment: Alignment.centerLeft,
        transform: Matrix4.identity()
          ..setEntry(3, 2, 0.001)
          ..rotateY((1 - animation.value) * -math.pi / 2),
        child: child,
      ),
    ),
    child: child,
  ),
  exit: (context, animation, child) => AnimatedBuilder(
    animation: animation,
    builder: (context, child) => FractionalTranslation(
      translation: Offset(-animation.value, 0),
      child: Transform(
        alignment: Alignment.centerRight,
        transform: Matrix4.identity()
          ..setEntry(3, 2, 0.001)
          ..rotateY(animation.value * math.pi / 2),
        child: child,
      ),
    ),
    child: child,
  ),
);

CatalogEntry entryFor(String id) =>
    catalog.firstWhere((e) => e.id == id, orElse: () => catalog.first);
