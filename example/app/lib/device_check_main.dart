// A self-driving check of the example app on a device you can't script
// from outside (iOS 27). It taps and swipes with synthetic touches, checks
// the router's state and navigation events, and writes PASS/FAIL lines to
// `check.log` in the app's temporary directory (and to the console):
//
//   flutter build ios --profile -t lib/device_check_main.dart
//   xcrun devicectl device install app --device <id> build/ios/iphoneos/Runner.app
//   xcrun devicectl device process launch --device <id> --terminate-existing dev.example.exampleApp
//   xcrun devicectl device copy from --device <id> --domain-type appDataContainer \
//     --domain-identifier dev.example.exampleApp --source tmp/check.log --destination check.log

import 'dart:async';
import 'dart:io' show Directory, File, FileMode;
import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/scheduler.dart';
import 'package:waypoint/waypoint.dart';

import 'main.dart';

final NavController _nav = createNav();
final List<NavigationEvent> _events = [];
final List<String> _lines = [];
int _failures = 0;

void main() {
  NavigationMonitor.logToConsole(printer: _out);
  NavigationMonitor.listen(_events.add);
  runApp(ExampleApp(nav: _nav));
  SchedulerBinding.instance.addPostFrameCallback(
    (_) => Timer(const Duration(seconds: 2), () => unawaited(_run())),
  );
}

Future<void> _run() async {
  _out('CHECK start on ${defaultTargetPlatform.name}');
  try {
    await _profileSwipeBack();
    await _sheetDragDown();
    await _flowSwipes();
    await _tabs();
    await _sharedElements();
  } catch (error, stack) {
    _check('no exception', false, '$error\n$stack');
  }
  _out('CHECK done: ${_failures == 0 ? 'all passed' : '$_failures failed'}');
  _write();
}

// ------------------------------------------------------------- scenarios

Future<void> _profileSwipeBack() async {
  await _tap('Open profile');
  await _wait(1200);
  _check(
    'profile opens above the tabs',
    _nav.root.routes.length == 2 && _visible('Profile feature'),
  );
  final int before = _events.length;
  await _edgeSwipe();
  await _wait(1200);
  _check('edge swipe closes profile', _nav.root.routes.length == 1);
  _check(
    '... reported as a swipe',
    _events
        .skip(before)
        .whereType<RouteChanged>()
        .any(
          (e) => e.action == NavigationAction.pop && e.cause == PopCause.swipe,
        ),
  );
}

Future<void> _sheetDragDown() async {
  await _tap('Open profile');
  await _wait(1200);
  await _tap('Edit profile');
  await _wait(1200);
  _check('edit profile sheet opens', _visible('Weekly summary email'));
  final Rect? title = _rectOf('Edit profile', last: true);
  if (title == null) {
    _check('sheet title found', false);
    return;
  }
  // Drag down from the sheet's title: a list at its top hands the drag
  // over to the sheet.
  await _drag(
    title.center,
    title.center + const Offset(0, 450),
    const Duration(milliseconds: 300),
  );
  await _wait(1200);
  _check(
    'dragging the sheet down closes it',
    !_visible('Weekly summary email'),
  );
  _check('... profile is still open', _visible('Profile feature'));
  await _edgeSwipe();
  await _wait(1200);
  _check('back home', _nav.root.routes.length == 1);
}

Future<void> _flowSwipes() async {
  await _tap('Send money');
  await _wait(1200);
  _check('send money flow opens', _visible('Send to'));
  await _tap('Ada');
  await _wait(1200);
  _check('step 2', _visible('How much to Ada?'));
  await _edgeSwipe();
  await _wait(1200);
  _check('edge swipe goes back one step', _visible('Send to'));
  _check('... still in the flow', _nav.root.routes.length == 2);
  await _edgeSwipe();
  await _wait(1200);
  // A cover has no swipe by default: the flow stays.
  _check('a cover ignores the swipe on its first step', _visible('Send to'));
  await _tap('Ada');
  await _wait(1200);
  await _tap('£20');
  await _wait(1200);
  await _tap('Send');
  await _wait(1500);
  _check('send closes the flow', _nav.root.routes.length == 1);
  _check('... and home got the payment', _visible('Sent £20 to Ada'));
  await _wait(4000); // let the snackbar go
}

Future<void> _tabs() async {
  await _tap('Gallery');
  await _wait(1200);
  _check('gallery tab', _visible('Transition gallery'));
  await _tap('Fluid showcase');
  await _wait(1200);
  _check('fluid showcase opens in the gallery tab', _visible('Send'));
  await _tap('Home');
  await _wait(1200);
  _check('home tab', _visible('Open profile'));
  await _tap('Gallery');
  await _wait(1200);
  _check('the gallery tab kept its page', _nav.visibleStack.routes.length == 2);
  await _edgeSwipe();
  await _wait(1200);
  _check(
    'edge swipe pops inside the tab',
    _nav.visibleStack.routes.length == 1,
  );
  await _tap('Home');
  await _wait(1200);
}

Future<void> _sharedElements() async {
  // An activity card flies out of the home tab into a page above it.
  await _tap('Activity 1');
  await _wait(120);
  _check('a flight is in the air mid-push', _flights() == 1);
  await _wait(1200);
  _check('... and gone once arrived', _flights() == 0);
  _check('the activity page is above the tabs', _nav.root.routes.length == 2);
  await _edgeSwipe();
  await _wait(60);
  final bool swipeFlight = _flights() == 1;
  await _wait(1200);
  _check('an edge swipe flies it back', swipeFlight);
  _check('... and lands it: no flight left', _flights() == 0);
  _check('the card is visible again', _visible('Activity 1'));

  // The app bar avatar flies into the profile's.
  await _tapTooltip('Profile');
  await _wait(120);
  _check('the avatar flies to profile', _flights() == 1);
  await _wait(1200);
  _check('... and lands', _flights() == 0 && _visible('Profile feature'));
  await _edgeSwipe();
  await _wait(1200);
  _check('back home', _nav.root.routes.length == 1 && _flights() == 0);
}

/// Shared element flights on screen now.
int _flights() {
  int count = 0;
  void visit(Element element) {
    final Widget widget = element.widget;
    if (widget is Positioned && widget.child is IgnorePointer) count++;
    element.visitChildElements(visit);
  }

  WidgetsBinding.instance.rootElement!.visitChildElements(visit);
  return count;
}

Future<void> _tapTooltip(String tooltip) async {
  Rect? found;
  void visit(Element element) {
    final Widget widget = element.widget;
    if (found == null && widget is IconButton && widget.tooltip == tooltip) {
      final RenderObject? box = element.renderObject;
      if (box is RenderBox && box.attached && box.hasSize) {
        final Rect rect = box.localToGlobal(Offset.zero) & box.size;
        if (_hits(box, rect.center)) found = rect;
      }
    }
    element.visitChildElements(visit);
  }

  WidgetsBinding.instance.rootElement!.visitChildElements(visit);
  final Rect? rect = found;
  if (rect == null) {
    _check('find tooltip "$tooltip"', false);
    return;
  }
  await _drag(rect.center, rect.center, const Duration(milliseconds: 50));
}

// -------------------------------------------------------------- helpers

void _check(String name, bool ok, [String? detail]) {
  if (!ok) _failures++;
  _out(
    'CHECK ${ok ? 'PASS' : 'FAIL'} $name${detail == null ? '' : ': $detail'}',
  );
}

void _out(String line) {
  _lines.add(line);
  debugPrint(line);
}

void _write() => File(
  '${Directory.systemTemp.path}/check.log',
).writeAsStringSync('${_lines.join('\n')}\n', mode: FileMode.write);

Future<void> _wait(int ms) => Future<void>.delayed(Duration(milliseconds: ms));

/// Where a Text showing [text] is on screen and hittable, if anywhere.
Rect? _rectOf(String text, {bool last = false}) {
  Rect? found;
  void visit(Element element) {
    if (found != null && !last) return;
    final Widget widget = element.widget;
    if (widget is Text && widget.data == text) {
      final RenderObject? box = element.renderObject;
      if (box is RenderBox && box.attached && box.hasSize) {
        final Rect rect = box.localToGlobal(Offset.zero) & box.size;
        if (_hits(box, rect.center)) found = rect;
      }
    }
    element.visitChildElements(visit);
  }

  WidgetsBinding.instance.rootElement!.visitChildElements(visit);
  return found;
}

bool _hits(RenderBox box, Offset position) {
  final HitTestResult result = HitTestResult();
  WidgetsBinding.instance.hitTestInView(
    result,
    position,
    WidgetsBinding.instance.platformDispatcher.implicitView!.viewId,
  );
  return result.path.any((entry) => identical(entry.target, box));
}

bool _visible(String text) => _rectOf(text) != null;

Future<void> _tap(String text) async {
  final Rect? rect = _rectOf(text);
  if (rect == null) {
    _check('find "$text"', false);
    return;
  }
  await _drag(rect.center, rect.center, const Duration(milliseconds: 50));
}

/// From the left edge across, as a finger does to go back on iOS.
Future<void> _edgeSwipe() {
  final Size size =
      WidgetsBinding.instance.platformDispatcher.implicitView!.physicalSize /
      WidgetsBinding.instance.platformDispatcher.implicitView!.devicePixelRatio;
  return _drag(
    Offset(4, size.height / 2),
    Offset(size.width * 0.8, size.height / 2),
    const Duration(milliseconds: 350),
  );
}

final Stopwatch _clock = Stopwatch()..start();
int _pointer = 2000;

Future<void> _drag(Offset from, Offset to, Duration duration) async {
  final int pointer = ++_pointer;
  final int steps = math.max(1, duration.inMilliseconds ~/ 8);
  final Offset step = (to - from) / steps.toDouble();
  final GestureBinding gestures = GestureBinding.instance;
  Offset at = from;
  gestures.handlePointerEvent(
    PointerDownEvent(pointer: pointer, position: at, timeStamp: _clock.elapsed),
  );
  for (int i = 0; i < steps; i++) {
    await _wait(8);
    if (step != Offset.zero) {
      at += step;
      gestures.handlePointerEvent(
        PointerMoveEvent(
          pointer: pointer,
          position: at,
          delta: step,
          timeStamp: _clock.elapsed,
        ),
      );
    }
  }
  gestures.handlePointerEvent(
    PointerUpEvent(pointer: pointer, position: at, timeStamp: _clock.elapsed),
  );
}
