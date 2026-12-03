#version 460 core
#include <flutter/runtime_effect.glsl>
#include "common.glsl"

uniform vec2 u_size;
uniform float u_progress;
uniform vec4 u_edge; // premultiplied glow colour at the dissolving edge
uniform sampler2D u_page;

out vec4 frag_color;

// The page appears through a soft, grainy dissolve, with a thin glowing
// edge where it is forming.
void main() {
  vec2 pixel = FlutterFragCoord().xy;
  vec4 page = texture(u_page, uvAt(pixel, u_size));
  vec2 q = pixel / unitOf(u_size);
  float n = noise(q / 28.0) * 0.7 + noise(q / 6.0) * 0.3;
  float p = u_progress * 1.2 - 0.1;
  float shown = smoothstep(n - 0.03, n + 0.03, p);
  float edge = smoothstep(n - 0.1, n - 0.03, p) - shown;
  frag_color = page * shown + u_edge * max(edge, 0.0);
}
