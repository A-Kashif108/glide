# glide_shaders

Shader transitions for [`glide_transitions`](https://pub.dev/packages/glide_transitions) (and so for [`glide_router`](https://pub.dev/packages/glide_router)): **dissolve**, **ripple**, **pixelate**, **glitch** and **page curl**.

They are a separate package because a package's shaders ship inside every app that depends on it, used or not.

```dart
void main() {
  unawaited(ShaderTransitions.load()); // optional: before this, the first use fades
  runApp(const MyApp());
}

context.nav.push(
  const DetailRoute(),
  transition: ShaderTransitions.ripple(origin: TransitionOrigin.of(context)),
);
```

Each preset is an ordinary `RouteTransition`, so `+`, `withTiming`, `withGestures`, swipe-back and predictive back all work as with the built-in presets. Going back runs the effect in reverse.

## Where it runs

Shader filters (`ImageFilter.shader`) are only available under **Impeller**, the default renderer on iOS and Android. A preset fades instead when:

- the renderer has no shader filters (`ShaderTransitions.supported` is false), or
- its shader hasn't loaded yet (`ShaderTransitions.isReady(effect)`).

Reduced motion uses the usual cross-fade.

## Cost

The incoming page is filtered as one texture, and its picture is reused while the effect runs, so only the filter is redrawn each frame. Nothing is filtered at rest. On an iPhone 16 Pro, every effect stays well inside the 120 Hz budget; see the [benchmarks](https://github.com/A-Kashif108/glide/blob/main/docs/benchmarks/README.md). On a low-end Android phone (moto g06 power) the shaders cost about what a plain slide does.

## Writing your own

`ShaderFilter` runs any fragment program over a widget, driven by an animation. The program's first uniform must be a `vec2`, which the engine sets to the texture size, and it needs a sampler for the page. Set your own uniforms from index 2.
