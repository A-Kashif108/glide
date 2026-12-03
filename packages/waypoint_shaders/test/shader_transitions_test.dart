import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:waypoint_shaders/src/shader_filter.dart';
import 'package:waypoint_shaders/waypoint_shaders.dart';
import 'package:waypoint_transitions/waypoint_transitions.dart';

Widget _app(RouteTransition transition) => MaterialApp(
  home: Builder(
    builder: (context) => Scaffold(
      body: Center(
        child: TextButton(
          onPressed: () => Navigator.of(context).push(
            TransitionPageRoute<void>(
              transition: transition,
              builder: (_) => const Scaffold(body: Text('second')),
            ),
          ),
          child: const Text('go'),
        ),
      ),
    ),
  ),
);

bool _hasShaderLayer(WidgetTester tester) {
  bool found = false;
  void visit(Layer layer) {
    if (layer is ImageFilterLayer) found = true;
    if (layer is ContainerLayer) {
      Layer? child = layer.firstChild;
      while (child != null) {
        visit(child);
        child = child.nextSibling;
      }
    }
  }

  visit(tester.binding.renderViews.first.debugLayer!);
  return found;
}

/// In this package's own tests the shaders are the root package's assets,
/// without the `packages/waypoint_shaders/` prefix apps use.
String _key(ShaderEffect effect) =>
    effect.asset.replaceFirst('packages/waypoint_shaders/', '');

void main() {
  tearDown(() {
    ShaderTransitions.debugSupported = () =>
        ui.ImageFilter.isShaderFilterSupported;
    RenderShaderFilter.debugFilterOf = ui.ImageFilter.shader;
    for (final ShaderEffect effect in ShaderEffect.values) {
      ShaderTransitions.debugSetProgram(effect, null);
    }
  });

  test('every shader compiles and loads', () async {
    for (final ShaderEffect effect in ShaderEffect.values) {
      final ui.FragmentProgram program = await ui.FragmentProgram.fromAsset(
        _key(effect),
      );
      // The size, then progress: every effect has at least three floats
      // and the page sampler.
      final ui.FragmentShader shader = program.fragmentShader()
        ..setFloat(0, 1)
        ..setFloat(1, 1)
        ..setFloat(2, 0.5);
      shader.dispose();
    }
  });

  testWidgets('falls back to a fade where shader filters are unsupported', (
    tester,
  ) async {
    ShaderTransitions.debugSupported = () => false;
    final RouteTransition transition = ShaderTransitions.dissolve();
    expect(transition.label, 'dissolve');
    expect(ShaderTransitions.isReady(ShaderEffect.dissolve), isFalse);
    await tester.pumpWidget(_app(transition));
    await tester.tap(find.text('go'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 200));
    expect(find.byType(ShaderFilter), findsNothing);
    final FadeTransition fade = tester.widget(
      find
          .ancestor(
            of: find.text('second'),
            matching: find.byType(FadeTransition),
          )
          .first,
    );
    expect(fade.opacity.value, inExclusiveRange(0, 1));
    await tester.pumpAndSettle();
    expect(find.text('second'), findsOneWidget);
  });

  testWidgets('filters only while it runs, reusing one shader', (tester) async {
    final ui.FragmentProgram program =
        await tester.runAsync(
              () => ui.FragmentProgram.fromAsset(_key(ShaderEffect.ripple)),
            )
            as ui.FragmentProgram;
    ShaderTransitions.debugSupported = () => true;
    ShaderTransitions.debugSetProgram(ShaderEffect.ripple, program);
    // The test renderer has no shader filters: stand in a blur.
    final List<ui.FragmentShader> shaders = [];
    RenderShaderFilter.debugFilterOf = (shader) {
      shaders.add(shader);
      return ui.ImageFilter.blur(sigmaX: 1 + shaders.length.toDouble());
    };
    await tester.pumpWidget(
      _app(ShaderTransitions.ripple(origin: const Rect.fromLTWH(0, 0, 10, 10))),
    );
    expect(_hasShaderLayer(tester), isFalse);

    await tester.tap(find.text('go'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.byType(ShaderFilter), findsOneWidget);
    expect(_hasShaderLayer(tester), isTrue);
    final int framesSoFar = shaders.length;
    await tester.pump(const Duration(milliseconds: 100));
    expect(
      shaders.length,
      greaterThan(framesSoFar),
      reason: 'a new filter a frame',
    );
    expect(shaders.toSet(), hasLength(1), reason: 'one shader, reused');

    await tester.pumpAndSettle();
    expect(_hasShaderLayer(tester), isFalse, reason: 'nothing at rest');
    final int atRest = shaders.length;
    await tester.pump(const Duration(milliseconds: 100));
    expect(shaders.length, atRest);

    // Going back runs it in reverse.
    tester.state<NavigatorState>(find.byType(Navigator)).pop();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    expect(_hasShaderLayer(tester), isTrue);
    await tester.pumpAndSettle();
    expect(find.text('second'), findsNothing);
  });

  for (final bool shaders in [false, true]) {
    testWidgets(
      'every preset runs ${shaders ? 'with its shader' : 'with the fallback'}',
      (tester) async {
        ShaderTransitions.debugSupported = () => shaders;
        if (shaders) {
          for (final ShaderEffect effect in ShaderEffect.values) {
            final ui.FragmentProgram? program = await tester.runAsync(
              () => ui.FragmentProgram.fromAsset(_key(effect)),
            );
            ShaderTransitions.debugSetProgram(effect, program);
          }
          RenderShaderFilter.debugFilterOf = (_) =>
              ui.ImageFilter.blur(sigmaX: 2, sigmaY: 2);
        }
        for (final RouteTransition transition in [
          ShaderTransitions.dissolve(),
          ShaderTransitions.ripple(origin: const Rect.fromLTWH(20, 20, 40, 40)),
          ShaderTransitions.pixelate(),
          ShaderTransitions.glitch(),
          ShaderTransitions.pageCurl(),
        ]) {
          await tester.pumpWidget(_app(transition));
          await tester.tap(find.text('go'));
          await tester.pump();
          await tester.pump(const Duration(milliseconds: 150));
          // Mid-way, its own uniforms are set (a wrong index throws).
          expect(
            find.byType(ShaderFilter),
            shaders ? findsOneWidget : findsNothing,
            reason: transition.label,
          );
          await tester.pumpAndSettle();
          expect(find.text('second'), findsOneWidget, reason: transition.label);
          tester.state<NavigatorState>(find.byType(Navigator)).pop();
          await tester.pumpAndSettle();
          await tester.pumpWidget(const SizedBox());
        }
      },
    );
  }
}
