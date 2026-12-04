// The example app, also writing its navigation log to `nav.log` in the
// app's temporary directory: for checking on a device whose console you
// can't read (iOS 27), for example how deep links arrive.
//
//   xcrun devicectl device process launch --device <id> \
//     --payload-url 'glide://example/profile/edit' dev.example.exampleApp
//   xcrun devicectl device copy from --device <id> --domain-type appDataContainer \
//     --domain-identifier dev.example.exampleApp --source tmp/nav.log --destination nav.log

import 'dart:io' show Directory, File, FileMode;

import 'package:flutter/material.dart';
import 'package:glide_router/glide_router.dart';

import 'main.dart';

void main() {
  // Appended to, not cleared: the iOS host writes its own lines here too.
  final File log = File('${Directory.systemTemp.path}/nav.log');
  NavigationMonitor.logToConsole(
    printer: (line) {
      debugPrint(line);
      log.writeAsStringSync('$line\n', mode: FileMode.append);
    },
  );
  WidgetsFlutterBinding.ensureInitialized().addObserver(_Trace(log));
  runApp(ExampleApp(nav: createNav()));
}

/// Logs what the platform asks of the router (back, links), before the
/// router handles it.
class _Trace with WidgetsBindingObserver {
  _Trace(this.log);

  final File log;

  void _line(String line) =>
      log.writeAsStringSync('[dart] $line\n', mode: FileMode.append);

  @override
  Future<bool> didPopRoute() async {
    _line('popRoute');
    return false;
  }

  @override
  Future<bool> didPushRouteInformation(RouteInformation info) async {
    _line('pushRouteInformation ${info.uri.path}');
    return false;
  }
}
