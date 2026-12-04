#version 460 core
#include <flutter/runtime_effect.glsl>
#include "common.glsl"

uniform vec2 u_size;
uniform float u_progress;
uniform sampler2D u_page;

out vec4 frag_color;

// The page arrives as a glitch: torn horizontal slices and split colour
// channels, settling as it lands.
void main() {
  vec2 pixel = FlutterFragCoord().xy;
  float unit = unitOf(u_size);
  float strength = 1.0 - smoothstep(0.2, 0.95, u_progress);
  float frame = floor(u_progress * 14.0);
  float row = floor(pixel.y / ((10.0 + 30.0 * hash(vec2(frame, 3.0))) * unit));
  float tear = (hash(vec2(row, frame)) - 0.5) * 90.0 * unit * strength;
  tear *= step(0.55, hash(vec2(row * 1.7, frame + 1.0)));
  float split = 9.0 * unit * strength;
  vec2 at = pixel + vec2(tear, 0.0);
  vec4 r = texture(u_page, uvAt(at + vec2(split, 0.0), u_size));
  vec4 g = texture(u_page, uvAt(at, u_size));
  vec4 b = texture(u_page, uvAt(at - vec2(split, 0.0), u_size));
  vec4 page = vec4(r.r, g.g, b.b, g.a);
  frag_color = page * smoothstep(0.0, 0.3, u_progress);
}
