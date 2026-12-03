/// Shader transitions for waypoint_transitions: dissolve, ripple,
/// pixelate, glitch and page curl.
///
/// They run as `ImageFilter.shader`, which needs the Impeller renderer
/// (the default on iOS and Android). Where it isn't available, or before
/// the shaders have loaded, each falls back to a plain fade. Call
/// [ShaderTransitions.load] at start-up so the first transition already
/// has them.
library;

export 'src/shader_filter.dart' show ShaderFilter, ShaderUniforms;
export 'src/shader_transitions.dart' show ShaderEffect, ShaderTransitions;
