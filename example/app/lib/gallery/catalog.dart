import 'package:flutter/material.dart';
import 'package:waypoint_shaders/waypoint_shaders.dart';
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
    'Cube',
    'Expressive: both pages turn like two faces of a cube.',
    (_) => RouteTransitions.cube(),
  ),
  CatalogEntry(
    'flip',
    'Flip',
    'Expressive: the old page turns away edge-on, the new one turns in.',
    (_) => RouteTransitions.flip(),
  ),
  CatalogEntry(
    'door',
    'Door',
    'Expressive: the new page swings shut over the old one.',
    (_) => RouteTransitions.door(),
  ),
  CatalogEntry(
    'carousel',
    'Carousel',
    'Expressive: pages on a turning carousel.',
    (_) => RouteTransitions.carousel(),
  ),
  CatalogEntry(
    'wipe',
    'Wipe',
    'A straight edge sweeps the new page across.',
    (_) => RouteTransitions.wipe(),
  ),
  CatalogEntry(
    'depth',
    'Depth',
    'The new page settles in from the front as the old one sinks back.',
    (_) => RouteTransitions.depth(),
  ),
  CatalogEntry(
    'blurScrim',
    'Slide + blur',
    'The page underneath blurs as it is covered (expensive).',
    (_) => RouteTransitions.parallax() + RouteTransitions.blurScrim(),
  ),
  CatalogEntry(
    'dissolve',
    'Dissolve (shader)',
    'The page forms through grainy noise with a glowing edge.',
    (_) => ShaderTransitions.dissolve(),
  ),
  CatalogEntry(
    'ripple',
    'Ripple (shader)',
    'The page spreads out as a ring of water.',
    (_) => ShaderTransitions.ripple(),
  ),
  CatalogEntry(
    'pixelate',
    'Pixelate (shader)',
    'The page resolves from big blocks to full detail.',
    (_) => ShaderTransitions.pixelate(),
  ),
  CatalogEntry(
    'glitch',
    'Glitch (shader)',
    'The page arrives torn and colour-split.',
    (_) => ShaderTransitions.glitch(),
  ),
  CatalogEntry(
    'pageCurl',
    'Page curl (shader)',
    'The page unrolls like a turned page of a book.',
    (_) => ShaderTransitions.pageCurl(),
  ),
];

CatalogEntry entryFor(String id) =>
    catalog.firstWhere((e) => e.id == id, orElse: () => catalog.first);
