import 'dart:async';
import 'dart:ui' as ui;

import 'package:flutter/widgets.dart';
import 'package:waypoint_transitions/waypoint_transitions.dart';

import 'shader_filter.dart';

/// The effects in this package, one shader each.
enum ShaderEffect {
  /// The page forms through grainy noise with a glowing edge.
  dissolve('dissolve'),

  /// The page spreads out as a ring of water from a point.
  ripple('ripple'),

  /// The page resolves from big blocks to full detail.
  pixelate('pixelate'),

  /// The page arrives torn and colour-split, settling as it lands.
  glitch('glitch'),

  /// The page unrolls like a turned page of a book.
  pageCurl('page_curl');

  const ShaderEffect(this._file);

  final String _file;

  /// The shader's asset key.
  String get asset => 'packages/waypoint_shaders/shaders/$_file.frag';
}

/// Shader presets: each is a [RouteTransition] whose incoming page runs
/// through a fragment shader; the page underneath stays still.
///
/// Shaders are loaded asynchronously. Call [load] at start-up (it is
/// cheap and can be awaited or not); a transition that runs before its
/// shader is ready, or where shader filters aren't supported (only
/// Impeller has them), fades instead.
///
/// These are for moments that should stand out, not everyday navigation:
/// each filters the whole page every frame.
abstract final class ShaderTransitions {
  static final Map<ShaderEffect, ui.FragmentProgram> _programs = {};
  static final Map<ShaderEffect, Future<void>> _loading = {};

  /// Whether this renderer can run shader filters.
  @visibleForTesting
  static bool Function() debugSupported = () =>
      ui.ImageFilter.isShaderFilterSupported;

  /// Whether shader transitions can run here.
  static bool get supported => debugSupported();

  /// Loads [effects] (all by default). Safe to call more than once; failures
  /// are reported to [FlutterError.onError] and leave that effect fading.
  static Future<void> load([
    Iterable<ShaderEffect> effects = ShaderEffect.values,
  ]) => Future.wait(effects.map(_load));

  static Future<void> _load(ShaderEffect effect) =>
      _loading[effect] ??= () async {
        try {
          _programs[effect] = await ui.FragmentProgram.fromAsset(effect.asset);
        } catch (error, stack) {
          FlutterError.reportError(
            FlutterErrorDetails(
              exception: error,
              stack: stack,
              library: 'waypoint_shaders',
              context: ErrorDescription('loading the ${effect.name} shader'),
            ),
          );
        }
      }();

  /// Whether [effect] is loaded and will run (not fade) now.
  static bool isReady(ShaderEffect effect) =>
      supported && _programs.containsKey(effect);

  /// Registers a loaded program, for tests.
  @visibleForTesting
  static void debugSetProgram(ShaderEffect effect, ui.FragmentProgram? p) {
    if (p == null) {
      _programs.remove(effect);
      _loading.remove(effect);
    } else {
      _programs[effect] = p;
      _loading[effect] = Future<void>.value();
    }
  }

  /// The page forms through grainy noise, with an [edge] glow where it is
  /// forming (transparent for none).
  static RouteTransition dissolve({Color edge = const Color(0xCCFFFFFF)}) =>
      _transition(
        ShaderEffect.dissolve,
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeInOut,
        uniforms: (shader, t, box) {
          // Premultiplied, as the shader adds it to premultiplied colour.
          shader
            ..setFloat(2, t)
            ..setFloat(3, edge.r * edge.a)
            ..setFloat(4, edge.g * edge.a)
            ..setFloat(5, edge.b * edge.a)
            ..setFloat(6, edge.a);
        },
      );

  /// The page spreads out from [origin] (in global coordinates: usually
  /// the tapped widget, see `TransitionOrigin.of`) as a ring of water; from
  /// the centre when null.
  static RouteTransition ripple({Rect? origin}) => _transition(
    ShaderEffect.ripple,
    duration: const Duration(milliseconds: 700),
    curve: Curves.easeOutCubic,
    reverseCurve: Curves.easeInCubic,
    origin: origin,
    uniforms: (shader, t, box) {
      Offset centre = const Offset(0.5, 0.5);
      if (origin != null && box.hasSize && !box.size.isEmpty) {
        final Offset local = box.globalToLocal(origin.center);
        centre = Offset(
          (local.dx / box.size.width).clamp(0.0, 1.0),
          (local.dy / box.size.height).clamp(0.0, 1.0),
        );
      }
      shader
        ..setFloat(2, t)
        ..setFloat(3, centre.dx)
        ..setFloat(4, centre.dy);
    },
  );

  /// The page resolves from big blocks to full detail as it fades in.
  static RouteTransition pixelate() => _transition(
    ShaderEffect.pixelate,
    duration: const Duration(milliseconds: 550),
    curve: Curves.easeOutCubic,
    uniforms: (shader, t, box) => shader.setFloat(2, t),
  );

  /// The page arrives torn and colour-split, settling as it lands.
  static RouteTransition glitch() => _transition(
    ShaderEffect.glitch,
    duration: const Duration(milliseconds: 500),
    curve: Curves.linear,
    uniforms: (shader, t, box) => shader.setFloat(2, t),
  );

  /// The page unrolls over the old one from the end edge like a turned
  /// page of a book, its rolled-up part leading; going back rolls it up
  /// again.
  static RouteTransition pageCurl() => _transition(
    ShaderEffect.pageCurl,
    duration: const Duration(milliseconds: 650),
    curve: Curves.easeInOutCubic,
    uniformsOf: (context) {
      // From the end edge: the right in left-to-right layouts.
      final double mirror = Directionality.of(context) == TextDirection.ltr
          ? 1
          : 0;
      return (shader, t, box) => shader
        ..setFloat(2, t)
        ..setFloat(3, mirror);
    },
  );

  static RouteTransition _transition(
    ShaderEffect effect, {
    required Duration duration,
    required Curve curve,
    ShaderUniforms? uniforms,
    ShaderUniforms Function(BuildContext context)? uniformsOf,
    Curve? reverseCurve,
    Rect? origin,
  }) {
    assert((uniforms == null) != (uniformsOf == null));
    // Start loading on first use, so later transitions get the shader
    // even when the app never called load.
    if (supported) unawaited(_load(effect));
    return RouteTransition(
      label: effect.name,
      duration: duration,
      curve: curve,
      reverseCurve: reverseCurve,
      origin: origin,
      reaction: const ReactionField.settle(),
      enter: (context, animation, child) {
        final ui.FragmentProgram? program = supported
            ? _programs[effect]
            : null;
        if (program == null) {
          return FadeTransition(opacity: animation, child: child);
        }
        return ShaderFilter(
          program: program,
          animation: animation,
          uniforms: uniformsOf?.call(context) ?? uniforms!,
          child: child,
        );
      },
    );
  }
}
