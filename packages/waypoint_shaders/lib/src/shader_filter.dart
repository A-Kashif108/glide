import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';

/// Sets a shader's own uniforms for progress [t] (0 to 1), after the two
/// floats the engine fills with the page's size. [box] is the filtered
/// widget, for anything positional.
typedef ShaderUniforms =
    void Function(ui.FragmentShader shader, double t, RenderBox box);

/// Runs [child] through [program] as an image filter, driven by
/// [animation]. At 1 (and when [enabled] is false) the child is drawn
/// untouched, so a page at rest costs nothing.
///
/// Paint only: each frame updates the filter on the layer and reuses the
/// child's picture.
class ShaderFilter extends SingleChildRenderObjectWidget {
  /// Creates the filter.
  const ShaderFilter({
    required this.program,
    required this.animation,
    required this.uniforms,
    this.enabled = true,
    super.child,
    super.key,
  });

  /// The compiled shader. Its first uniform must be a `vec2` (the size)
  /// and it must have a sampler (the child).
  final ui.FragmentProgram program;

  /// Progress: 0 the start of the effect, 1 the child as it is.
  final Animation<double> animation;

  /// Sets the shader's own uniforms each frame.
  final ShaderUniforms uniforms;

  /// Whether to filter at all.
  final bool enabled;

  @override
  RenderShaderFilter createRenderObject(BuildContext context) =>
      RenderShaderFilter(
        program: program,
        animation: animation,
        uniforms: uniforms,
        enabled: enabled,
      );

  @override
  void updateRenderObject(
    BuildContext context,
    RenderShaderFilter renderObject,
  ) {
    renderObject
      ..program = program
      ..animation = animation
      ..uniforms = uniforms
      ..enabled = enabled;
  }
}

/// Paints a [ShaderFilter].
class RenderShaderFilter extends RenderProxyBox {
  /// Creates the render object.
  RenderShaderFilter({
    required ui.FragmentProgram program,
    required Animation<double> animation,
    required this.uniforms,
    required bool enabled,
  }) : _program = program,
       _animation = animation,
       _enabled = enabled;

  ui.FragmentProgram _program;
  set program(ui.FragmentProgram value) {
    if (identical(value, _program)) return;
    _program = value;
    _shader?.dispose();
    _shader = null;
    markNeedsCompositedLayerUpdate();
  }

  Animation<double> _animation;
  set animation(Animation<double> value) {
    if (identical(value, _animation)) return;
    if (attached) _animation.removeListener(_tick);
    _animation = value;
    if (attached) _animation.addListener(_tick);
    _tick();
  }

  /// Sets the shader's own uniforms.
  ShaderUniforms uniforms;

  bool _enabled;
  set enabled(bool value) {
    if (value == _enabled) return;
    _enabled = value;
    _tick();
  }

  ui.FragmentShader? _shader;

  /// Makes the filter from the shader. Tests swap it: only Impeller has
  /// shader filters.
  @visibleForTesting
  static ui.ImageFilter Function(ui.FragmentShader shader) debugFilterOf =
      ui.ImageFilter.shader;

  /// Whether the filter is on now: enabled, mid-way and with a child.
  bool get _filtering => _enabled && child != null && _animation.value < 1;

  // Becoming or stopping being a repaint boundary needs a repaint;
  // otherwise only the layer's filter changes.
  bool _wasFiltering = false;
  void _tick() {
    final bool filtering = _filtering;
    if (filtering != _wasFiltering) {
      _wasFiltering = filtering;
      markNeedsCompositingBitsUpdate();
      markNeedsPaint();
    } else if (filtering) {
      markNeedsCompositedLayerUpdate();
    }
  }

  @override
  bool get isRepaintBoundary => _filtering;

  @override
  bool get alwaysNeedsCompositing => _filtering;

  @override
  void attach(PipelineOwner owner) {
    super.attach(owner);
    _animation.addListener(_tick);
    _wasFiltering = _filtering;
  }

  @override
  void detach() {
    _animation.removeListener(_tick);
    super.detach();
  }

  @override
  void dispose() {
    _shader?.dispose();
    _shader = null;
    super.dispose();
  }

  @override
  OffsetLayer updateCompositedLayer({
    required covariant ImageFilterLayer? oldLayer,
  }) {
    final _ShaderLayer layer = oldLayer as _ShaderLayer? ?? _ShaderLayer();
    final ui.FragmentShader shader = _shader ??= _program.fragmentShader();
    uniforms(shader, _animation.value.clamp(0.0, 1.0), this);
    layer.filter = debugFilterOf(shader);
    return layer;
  }
}

/// An image filter layer that always re-adds itself when given a filter:
/// a shader filter's uniforms change every frame, and filters on the same
/// shader may compare equal.
class _ShaderLayer extends ImageFilterLayer {
  set filter(ui.ImageFilter value) {
    imageFilter = value;
    markNeedsAddToScene();
  }
}
