#version 460 core
#include <flutter/runtime_effect.glsl>
#include "common.glsl"

uniform vec2 u_size;
uniform float u_progress;
uniform float u_mirror; // 1 to arrive from the right edge, 0 from the left
uniform sampler2D u_page;

out vec4 frag_color;

const float PI = 3.14159265;

// The page is laid down like a turned page of a book: it unrolls across
// the old one from one edge, its rolled-up part leading. The roll is a cylinder whose
// axis sweeps across the page; the part on the cylinder is drawn
// foreshortened and shaded, the part beyond it is not there yet.
void main() {
  vec2 pixel = FlutterFragCoord().xy;
  if (u_mirror > 0.5) pixel.x = u_size.x - pixel.x;
  // Fold direction: towards the bottom-right corner, slightly tilted.
  vec2 dir = normalize(vec2(1.0, 0.35));
  vec2 corner = vec2(0.0, 0.0);
  float span = dot(u_size, dir);
  float radius = 0.12 * u_size.x;
  // The fold line sweeps from beyond the start to beyond the far corner.
  float fold = mix(-radius, span + radius * 1.6, u_progress);
  float s = dot(pixel - corner, dir);
  vec2 sampleAt = pixel;
  float shade = 1.0;
  if (s > fold) {
    float into = s - fold;
    if (into > radius) {
      frag_color = vec4(0.0);
      return;
    }
    // On the roll: map back along the arc to where it came from.
    float angle = asin(into / radius);
    float arc = angle * radius;
    sampleAt = pixel - dir * (into - arc);
    shade = 1.0 - 0.45 * (angle / (PI * 0.5));
  } else {
    // A soft shadow cast by the roll on the flat part near the fold.
    shade = 1.0 - 0.18 * smoothstep(-radius * 0.8, 0.0, s - fold);
  }
  if (u_mirror > 0.5) sampleAt.x = u_size.x - sampleAt.x;
  vec4 page = texture(u_page, uvAt(sampleAt, u_size));
  frag_color = vec4(page.rgb * shade, page.a);
}
