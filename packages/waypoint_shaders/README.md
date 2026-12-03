# waypoint_shaders (working name)

Shader transitions for [`waypoint_transitions`](../waypoint_transitions): **dissolve**, **ripple**, **pixelate**, **glitch** and **page curl**.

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

The incoming page is filtered as one texture, and its picture is reused while the effect runs, so only the filter is redrawn each frame. Nothing is filtered at rest. On an iPhone 16 Pro, every effect stays well inside the 120 Hz budget; see [`docs/benchmarks`](../../docs/benchmarks/README.md).

## Writing your own

`ShaderFilter` runs any fragment program over a widget, driven by an animation. The program's first uniform must be a `vec2`, which the engine sets to the texture size, and it needs a sampler for the page. Set your own uniforms from index 2.
