// Captures frames of each shader transition on a device, to see that the
// shaders run (Impeller only) and what they look like. Writes PNGs and
// shaders.log to the app's temporary directory:
//
//   flutter build ios --profile -t lib/shader_check_main.dart
//   xcrun devicectl device install app --device <id> build/ios/iphoneos/Runner.app
//   xcrun devicectl device process launch --device <id> --terminate-existing dev.example.exampleApp
//   xcrun devicectl device copy from --device <id> --domain-type appDataContainer \
//     --domain-identifier dev.example.exampleApp --source tmp --destination shots

import 'dart:async';
import 'dart:io' show Directory, File, stderr;
import 'dart:typed_data' show ByteData;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/scheduler.dart';
import 'package:waypoint/waypoint.dart';
import 'package:waypoint_shaders/waypoint_shaders.dart';

import 'gallery/demo_options.dart';
import 'main.dart';
import 'routes.dart';

final NavController _nav = createNav();
final List<String> _lines = [];
final GlobalKey _screen = GlobalKey();

void main() {
  _out('main');
  runApp(
    RepaintBoundary(
      key: _screen,
      child: ExampleApp(nav: _nav),
    ),
  );
  SchedulerBinding.instance.addPostFrameCallback(
    (_) => Timer(const Duration(seconds: 2), () => unawaited(_run())),
  );
}

Future<void> _run() async {
  _out('start');
  try {
    await _shots();
  } catch (error, stack) {
    _out('error: $error\n$stack');
  }
}

Future<void> _shots() async {
  await ShaderTransitions.load();
  _out('supported: ${ShaderTransitions.supported}');
  for (final ShaderEffect effect in ShaderEffect.values) {
    _out('${effect.name} ready: ${ShaderTransitions.isReady(effect)}');
  }
  for (final String id in [
    'dissolve',
    'ripple',
    'pixelate',
    'glitch',
    'pageCurl',
  ]) {
    final DemoRoute demo = DemoRoute(DemoOptions(preset: id));
    unawaited(_nav.push(demo));
    // Durations are 500-700 ms: early, middle and late frames.
    for (final int at in [120, 220, 320]) {
      await _until(at);
      await _shot('${id}_$at');
    }
    await _wait(1200);
    _nav.pop();
    await _wait(1200);
  }
  _out('done');
}

final Stopwatch _since = Stopwatch();
Future<void> _until(int ms) async {
  if (ms == 120) _since.reset();
  if (!_since.isRunning) _since.start();
  final int left = ms - _since.elapsedMilliseconds;
  if (left > 0) await _wait(left);
}

Future<void> _shot(String name) async {
  final RenderRepaintBoundary screen =
      _screen.currentContext!.findRenderObject()! as RenderRepaintBoundary;
  final ui.Image image = await screen.toImage();
  final ByteData? png = await image.toByteData(format: ui.ImageByteFormat.png);
  image.dispose();
  File(
    '${Directory.systemTemp.path}/$name.png',
  ).writeAsBytesSync(png!.buffer.asUint8List());
  _out('shot $name');
}

void _out(String line) {
  _lines.add(line);
  debugPrint(line);
  try {
    stderr.writeln(line);
  } on Object {
    // Not every platform gives an app a usable stderr.
  }
  _flush();
}

void _flush() => File(
  '${Directory.systemTemp.path}/shaders.log',
).writeAsStringSync('${_lines.join('\n')}\n');

Future<void> _wait(int ms) => Future<void>.delayed(Duration(milliseconds: ms));
