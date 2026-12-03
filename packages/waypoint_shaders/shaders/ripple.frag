#version 460 core
#include <flutter/runtime_effect.glsl>
#include "common.glsl"

uniform vec2 u_size;
uniform float u_progress;
uniform vec2 u_center; // where the ripple starts, as a fraction of the size
uniform sampler2D u_page;

out vec4 frag_color;

// The page spreads out from the centre as a ring of water: inside the
// ring it shows, at the ring it wobbles, outside it is not there yet.
void main() {
  vec2 pixel = FlutterFragCoord().xy;
  float unit = unitOf(u_size);
  vec2 away = pixel - u_center * u_size;
  float band = 70.0 * unit;
  float d = length(away);
  // Far enough to reach the farthest corner, plus the ring's width.
  vec2 c = u_center * u_size;
  float reach = max(
    max(length(c), length(c - vec2(u_size.x, 0.0))),
    max(length(c - vec2(0.0, u_size.y)), length(c - u_size))
  ) + 40.0 * unit;
  float front = u_progress * reach;
  float amplitude = 14.0 * unit * (1.0 - u_progress);
  float wave = sin((d - front) * 0.09 / unit) * amplitude * exp(-abs(d - front) / band);
  vec2 dir = d > 0.0 ? away / d : vec2(0.0);
  vec4 page = texture(u_page, uvAt(pixel - dir * wave, u_size));
  float shown = 1.0 - smoothstep(front - band * 0.5, front + band * 0.5, d);
  frag_color = page * shown;
}
