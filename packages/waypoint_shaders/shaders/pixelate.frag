#version 460 core
#include <flutter/runtime_effect.glsl>
#include "common.glsl"

uniform vec2 u_size;
uniform float u_progress;
uniform sampler2D u_page;

out vec4 frag_color;

// The page resolves from big blocks to full detail as it fades in.
void main() {
  vec2 pixel = FlutterFragCoord().xy;
  float block = mix(56.0 * unitOf(u_size), 1.0, smoothstep(0.0, 0.9, u_progress));
  vec2 snapped = (floor(pixel / block) + 0.5) * block;
  vec4 page = texture(u_page, uvAt(min(snapped, u_size - 0.5), u_size));
  frag_color = page * smoothstep(0.0, 0.35, u_progress);
}
