import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

/// Pumps a MaterialApp whose home page shows [homeLabel].
Future<GlobalKey<NavigatorState>> pumpApp(
  WidgetTester tester, {
  String homeLabel = 'home',
  Widget? home,
  TextDirection direction = TextDirection.ltr,
  bool disableAnimations = false,
}) async {
  final navigatorKey = GlobalKey<NavigatorState>();
  await tester.pumpWidget(
    MaterialApp(
      navigatorKey: navigatorKey,
      builder: (context, child) => Directionality(
        textDirection: direction,
        child: MediaQuery(
          data: MediaQuery.of(
            context,
          ).copyWith(disableAnimations: disableAnimations),
          child: child!,
        ),
      ),
      home: home ?? Screen(label: homeLabel),
    ),
  );
  return navigatorKey;
}

/// A plain full-screen page with a centred label.
class Screen extends StatelessWidget {
  const Screen({required this.label, super.key, this.child});

  final String label;
  final Widget? child;

  @override
  Widget build(BuildContext context) => ColoredBox(
    color: Colors.white,
    child: child ?? Center(child: Text(label)),
  );
}

/// Sends an Android predictive back event the way the engine does.
Future<void> sendBackGesture(
  WidgetTester tester,
  String method, [
  double progress = 0,
]) async {
  final ByteData message = const StandardMethodCodec().encodeMethodCall(
    MethodCall(
      method,
      method == 'startBackGesture' || method == 'updateBackGestureProgress'
          ? <String, dynamic>{
              'touchOffset': <double>[5, 300],
              'progress': progress,
              'swipeEdge': 0,
            }
          : null,
    ),
  );
  await tester.binding.defaultBinaryMessenger.handlePlatformMessage(
    'flutter/backgesture',
    message,
    (_) {},
  );
}

double xOf(WidgetTester tester, String text) =>
    tester.getTopLeft(find.text(text)).dx;

double yOf(WidgetTester tester, String text) =>
    tester.getTopLeft(find.text(text)).dy;
