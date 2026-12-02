import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/widgets.dart';

import 'route_transition.dart';

/// A finger gesture that drives a route's transition and pops it on release.
///
/// Every gesture works with every transition: the gesture moves the route's
/// progress, and the transition decides what that progress looks like.
@immutable
class BackGesture {
  /// A swipe that must start within [edgeExtent] of the edge opposite
  /// [toward]. The iOS-style back swipe is `BackGesture.edge()`.
  const BackGesture.edge({
    this.toward = TransitionEdge.end,
    double this.edgeExtent = 20,
  });

  /// A swipe towards [toward] that can start anywhere on the page.
  ///
  /// Scrollables inside the page that scroll along the same axis win over
  /// this gesture.
  const BackGesture.anywhere({this.toward = TransitionEdge.end})
    : edgeExtent = null;

  /// A downward drag anywhere on the page, as used by modal sheets.
  const BackGesture.dragToDismiss({this.toward = TransitionEdge.bottom})
    : edgeExtent = null;

  /// The edge the finger moves towards to dismiss the page.
  final TransitionEdge toward;

  /// Width of the strip the gesture must start in, plus the safe-area
  /// padding on that side. Null means anywhere on the page.
  final double? edgeExtent;

  @override
  bool operator ==(Object other) =>
      other is BackGesture &&
      other.toward == toward &&
      other.edgeExtent == edgeExtent;

  @override
  int get hashCode => Object.hash(toward, edgeExtent);

  @override
  String toString() => edgeExtent == null
      ? 'BackGesture.anywhere(toward: ${toward.name})'
      : 'BackGesture.edge(toward: ${toward.name}, edgeExtent: $edgeExtent)';
}

/// Callbacks from [BackGestureDetector] to the route it drives.
///
/// Progress deltas and velocities are fractions of the page size, positive
/// towards dismissal.
@immutable
class BackGestureCallbacks {
  /// Creates the callbacks.
  const BackGestureCallbacks({
    required this.canStart,
    required this.onStart,
    required this.onUpdate,
    required this.onEnd,
    required this.onAbandon,
  });

  /// Whether a new gesture may start now.
  final bool Function() canStart;

  /// A gesture has been claimed.
  final VoidCallback onStart;

  /// The finger moved by this fraction of the page towards dismissal.
  final ValueChanged<double> onUpdate;

  /// The finger lifted with this velocity, in page fractions per second.
  final ValueChanged<double> onEnd;

  /// The detector went away mid-gesture.
  final VoidCallback onAbandon;
}

/// Wraps a page and turns [gestures] into progress updates on a route.
///
/// Internal to the package; routes add it in their `buildTransitions`.
class BackGestureDetector extends StatefulWidget {
  /// Creates a detector.
  const BackGestureDetector({
    required this.gestures,
    required this.callbacks,
    required this.child,
    super.key,
  });

  /// The gestures to listen for. Empty means none.
  final List<BackGesture> gestures;

  /// Where progress goes.
  final BackGestureCallbacks callbacks;

  /// The page.
  final Widget child;

  @override
  State<BackGestureDetector> createState() => _BackGestureDetectorState();
}

class _BackGestureDetectorState extends State<BackGestureDetector> {
  final List<DragGestureRecognizer> _recognizers = [];
  bool _dragging = false;

  @override
  void initState() {
    super.initState();
    _createRecognizers();
  }

  @override
  void didUpdateWidget(BackGestureDetector oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Routes rebuild their transitions every frame, so only recreate when
    // the gesture list really changed.
    if (!listEquals(oldWidget.gestures, widget.gestures)) {
      _disposeRecognizers();
      _createRecognizers();
    }
  }

  @override
  void dispose() {
    _disposeRecognizers();
    if (_dragging) {
      _dragging = false;
      widget.callbacks.onAbandon();
    }
    super.dispose();
  }

  void _createRecognizers() {
    for (final BackGesture gesture in widget.gestures) {
      final _DirectionGate gate = _DirectionGate()
        ..towardsDismiss = ((Offset d) => _alongDismiss(gesture, d));
      final DragGestureRecognizer recognizer = gesture.toward.isHorizontal
          ? _HorizontalRecognizer(gate, debugOwner: this)
          : _VerticalRecognizer(gate, debugOwner: this);
      recognizer
        ..onStart = _handleStart
        ..onUpdate = ((DragUpdateDetails details) =>
            _handleUpdate(gesture, details))
        ..onEnd = ((DragEndDetails details) => _handleEnd(gesture, details))
        ..onCancel = _handleCancel;
      _recognizers.add(recognizer);
    }
  }

  void _disposeRecognizers() {
    for (final DragGestureRecognizer recognizer in _recognizers) {
      recognizer.dispose();
    }
    _recognizers.clear();
  }

  /// Projects [delta] onto the dismiss direction of [gesture].
  double _alongDismiss(BackGesture gesture, Offset delta) {
    final Offset unit = gesture.toward.toOffset(Directionality.of(context));
    return delta.dx * unit.dx + delta.dy * unit.dy;
  }

  double get _extentAlong => context.size?.width ?? 1;
  double get _extentDown => context.size?.height ?? 1;

  double _pageExtent(BackGesture gesture) =>
      gesture.toward.isHorizontal ? _extentAlong : _extentDown;

  void _handleStart(DragStartDetails details) {
    if (_dragging) return;
    _dragging = true;
    widget.callbacks.onStart();
  }

  void _handleUpdate(BackGesture gesture, DragUpdateDetails details) {
    if (!_dragging) return;
    final double extent = _pageExtent(gesture);
    widget.callbacks.onUpdate(_alongDismiss(gesture, details.delta) / extent);
  }

  void _handleEnd(BackGesture gesture, DragEndDetails details) {
    if (!_dragging) return;
    _dragging = false;
    final double extent = _pageExtent(gesture);
    widget.callbacks.onEnd(
      _alongDismiss(gesture, details.velocity.pixelsPerSecond) / extent,
    );
  }

  void _handleCancel() {
    if (!_dragging) return;
    _dragging = false;
    widget.callbacks.onEnd(0);
  }

  void _addPointer(
    PointerDownEvent event,
    Iterable<DragGestureRecognizer> recognizers,
  ) {
    if (!widget.callbacks.canStart()) return;
    for (final DragGestureRecognizer recognizer in recognizers) {
      recognizer.addPointer(event);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (widget.gestures.isEmpty) return widget.child;

    final List<DragGestureRecognizer> anywhere = [];
    final List<Widget> strips = [];
    final TextDirection direction = Directionality.of(context);
    final EdgeInsets padding =
        MediaQuery.maybePaddingOf(context) ?? EdgeInsets.zero;

    for (int i = 0; i < widget.gestures.length; i++) {
      final BackGesture gesture = widget.gestures[i];
      final DragGestureRecognizer recognizer = _recognizers[i];
      final double? extent = gesture.edgeExtent;
      if (extent == null) {
        anywhere.add(recognizer);
        continue;
      }
      strips.add(
        _edgeStrip(
          // The finger starts at the edge opposite the dismiss direction.
          edge: gesture.toward.opposite,
          extent: extent,
          direction: direction,
          padding: padding,
          child: Listener(
            behavior: HitTestBehavior.translucent,
            onPointerDown: (PointerDownEvent e) => _addPointer(e, [recognizer]),
          ),
        ),
      );
    }

    Widget result = widget.child;
    if (anywhere.isNotEmpty) {
      result = Listener(
        behavior: HitTestBehavior.translucent,
        onPointerDown: (PointerDownEvent e) => _addPointer(e, anywhere),
        child: result,
      );
    }
    if (strips.isNotEmpty) {
      result = Stack(fit: StackFit.passthrough, children: [result, ...strips]);
    }
    return result;
  }

  static Widget _edgeStrip({
    required TransitionEdge edge,
    required double extent,
    required TextDirection direction,
    required EdgeInsets padding,
    required Widget child,
  }) {
    final bool startIsLeft = direction == TextDirection.ltr;
    return switch (edge) {
      TransitionEdge.start || TransitionEdge.end => Positioned(
        top: 0,
        bottom: 0,
        left: (edge == TransitionEdge.start) == startIsLeft ? 0 : null,
        right: (edge == TransitionEdge.start) == startIsLeft ? null : 0,
        width:
            extent +
            ((edge == TransitionEdge.start) == startIsLeft
                ? padding.left
                : padding.right),
        child: child,
      ),
      TransitionEdge.top => Positioned(
        left: 0,
        right: 0,
        top: 0,
        height: extent + padding.top,
        child: child,
      ),
      TransitionEdge.bottom => Positioned(
        left: 0,
        right: 0,
        bottom: 0,
        height: extent + padding.bottom,
        child: child,
      ),
    };
  }
}

/// Makes a drag recognizer give up as soon as the finger moves the wrong
/// way, so it never steals a drag in the non-dismiss direction from its
/// ancestors.
///
/// Composition rather than a mixin because `DragGestureRecognizer` is
/// sealed.
class _DirectionGate {
  late double Function(Offset delta) towardsDismiss;
  final Map<int, Offset> _origins = {};

  void down(PointerDownEvent event) => _origins[event.pointer] = event.position;

  void forget(int pointer) => _origins.remove(pointer);

  /// Whether [event] moved far enough the wrong way to reject the pointer.
  bool rejects(PointerEvent event, DeviceGestureSettings? settings) {
    final Offset? origin = _origins[event.pointer];
    if (event is PointerUpEvent || event is PointerCancelEvent) {
      _origins.remove(event.pointer);
      return false;
    }
    if (origin == null || event is! PointerMoveEvent) return false;
    final double along = towardsDismiss(event.position - origin);
    if (along < -computeHitSlop(event.kind, settings)) {
      _origins.remove(event.pointer);
      return true;
    }
    return false;
  }
}

class _HorizontalRecognizer extends HorizontalDragGestureRecognizer {
  _HorizontalRecognizer(this.gate, {super.debugOwner});

  final _DirectionGate gate;

  @override
  void addAllowedPointer(PointerDownEvent event) {
    gate.down(event);
    super.addAllowedPointer(event);
  }

  @override
  void handleEvent(PointerEvent event) {
    if (gate.rejects(event, gestureSettings)) {
      resolvePointer(event.pointer, GestureDisposition.rejected);
      return;
    }
    super.handleEvent(event);
  }

  @override
  void acceptGesture(int pointer) {
    gate.forget(pointer);
    super.acceptGesture(pointer);
  }

  @override
  void rejectGesture(int pointer) {
    gate.forget(pointer);
    super.rejectGesture(pointer);
  }
}

class _VerticalRecognizer extends VerticalDragGestureRecognizer {
  _VerticalRecognizer(this.gate, {super.debugOwner});

  final _DirectionGate gate;

  @override
  void addAllowedPointer(PointerDownEvent event) {
    gate.down(event);
    super.addAllowedPointer(event);
  }

  @override
  void handleEvent(PointerEvent event) {
    if (gate.rejects(event, gestureSettings)) {
      resolvePointer(event.pointer, GestureDisposition.rejected);
      return;
    }
    super.handleEvent(event);
  }

  @override
  void acceptGesture(int pointer) {
    gate.forget(pointer);
    super.acceptGesture(pointer);
  }

  @override
  void rejectGesture(int pointer) {
    gate.forget(pointer);
    super.rejectGesture(pointer);
  }
}
