// Shared by the transition shaders. ImageFilter.shader sets u_size (the
// first uniform) to the texture's size and the first sampler to the page.

float hash(vec2 p) {
  return fract(sin(dot(p, vec2(127.1, 311.7))) * 43758.5453);
}

float noise(vec2 p) {
  vec2 i = floor(p);
  vec2 f = fract(p);
  vec2 u = f * f * (3.0 - 2.0 * f);
  return mix(
    mix(hash(i), hash(i + vec2(1.0, 0.0)), u.x),
    mix(hash(i + vec2(0.0, 1.0)), hash(i + vec2(1.0, 1.0)), u.x),
    u.y
  );
}

// About one logical pixel on a phone: the texture is in device pixels,
// so sizes scale with its width to look the same at any density.
float unitOf(vec2 size) {
  return size.x / 400.0;
}

// Texture coordinates for a position in pixels. Impeller's OpenGL ES
// backend has the y axis the other way.
vec2 uvAt(vec2 pixel, vec2 size) {
  vec2 uv = pixel / size;
#ifdef IMPELLER_TARGET_OPENGLES
  uv.y = 1.0 - uv.y;
#endif
  return uv;
}
