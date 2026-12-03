// The example app, also writing its navigation log to `nav.log` in the
// app's temporary directory: for checking on a device whose console you
// can't read (iOS 27), for example how deep links arrive.
//
//   xcrun devicectl device process launch --device <id> \
//     --payload-url 'waypoint://example/profile/edit' dev.example.exampleApp
//   xcrun devicectl device copy from --device <id> --domain-type appDataContainer \
//     --domain-identifier dev.example.exampleApp --source tmp/nav.log --destination nav.log

import 'dart:io' show Directory, File, FileMode;

import 'package:flutter/material.dart';
import 'package:waypoint/waypoint.dart';

import 'main.dart';

void main() {
  final File log = File('${Directory.systemTemp.path}/nav.log')
    ..writeAsStringSync('');
  NavigationMonitor.logToConsole(
    printer: (line) {
      debugPrint(line);
      log.writeAsStringSync('$line\n', mode: FileMode.append);
    },
  );
  runApp(ExampleApp(nav: createNav()));
}
