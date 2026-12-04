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
  /// Inside a scrollable on the same axis, the scrollable scrolls first;
  /// once it reaches its edge (a list at the top, a carousel at its first
  /// item), the same drag carries on and moves the page.
  const BackGesture.anywhere({this.toward = TransitionEdge.end})
    : edgeExtent = null;

  /// A downward drag anywhere on the page, as used by modal sheets.
  ///
  /// A list inside that is scrolled to the top hands the drag over to the
  /// page, so pulling down on the list closes the sheet.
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

  // ------------------------------------------------- scroll hand-over
  //
  // A scrollable's own drag recognizer wins over ours, so a drag that
  // starts on a list never reaches the page. Instead, the list's physics
  // stop at the edge the page is dismissed from (no bounce while a finger
  // is down), and its overscroll moves the page. While the page is pulled,
  // the list is held still; pushing the page back to rest gives the drag
  // back to the list.

  final _Handoff _handoff = _Handoff();
  ScrollBehavior? _innerBehavior;
  ScrollBehavior? _behavior;

  /// The gesture the overscroll is driving, while it is.
  BackGesture? _handingOff;

  /// How far the hand-over has pulled the page, as a fraction of its size.
  double _pulled = 0;

  int? _pointer;
  VelocityTracker? _velocity;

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
    _handingOff = null;
    _handoff.holding = false;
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
        // Often the only recognizer competing for a touch on a sheet or
        // page, it would win the arena as soon as the finger lands and
        // start a drag on a plain tap, or on a touch the system cancels to
        // run its own back gesture, which then blocks predictive back.
        // Start only once the finger has really moved.
        ..onlyAcceptDragOnThreshold = true
        // From where the finger landed, so the page doesn't trail the
        // finger by the threshold distance.
        ..dragStartBehavior = DragStartBehavior.down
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

  /// Which detector has each pointer, so that with nested navigators (a
  /// flow inside a page, a tab inside a shell) the innermost route that can
  /// be dismissed gets the swipe. The outer detector sees the pointer
  /// first, so the inner one takes it over.
  static final Map<int, _BackGestureDetectorState> _owners = {};

  int get _depth => (context as Element).depth;

  void _addPointer(
    PointerDownEvent event,
    Iterable<DragGestureRecognizer> recognizers,
  ) {
    if (!widget.callbacks.canStart()) return;
    final _BackGestureDetectorState? owner = _owners[event.pointer];
    if (owner != null && !identical(owner, this) && owner.mounted) {
      if (owner._depth > _depth) return; // a deeper detector has it
      owner._giveUp(event.pointer);
    }
    _owners[event.pointer] = this;
    for (final DragGestureRecognizer recognizer in recognizers) {
      recognizer.addPointer(event);
    }
  }

  void _giveUp(int pointer) {
    for (final DragGestureRecognizer recognizer in _recognizers) {
      (recognizer as _Yielding).yieldPointer(pointer);
    }
  }

  static void _forget(PointerEvent event) => _owners.remove(event.pointer);

  /// The first full-page gesture (no edge strip) for each scroll
  /// direction that would move content towards dismissal.
  Map<AxisDirection, BackGesture> _handoffGestures(TextDirection direction) {
    final Map<AxisDirection, BackGesture> result = {};
    for (final BackGesture gesture in widget.gestures) {
      if (gesture.edgeExtent != null) continue;
      final Offset unit = gesture.toward.toOffset(direction);
      final AxisDirection axis = unit.dy > 0
          ? AxisDirection.down
          : unit.dy < 0
          ? AxisDirection.up
          : unit.dx > 0
          ? AxisDirection.right
          : AxisDirection.left;
      result.putIfAbsent(axis, () => gesture);
    }
    return result;
  }

  ScrollBehavior _scrollBehavior(BuildContext context) {
    final ScrollBehavior inner = ScrollConfiguration.of(context);
    // Cached: a new behaviour on every frame would make every scrollable
    // inside rebuild its scroll position while the transition runs.
    if (!identical(inner, _innerBehavior) || _behavior == null) {
      _innerBehavior = inner;
      _behavior = inner.copyWith(
        physics: _HandoffPhysics(
          _handoff,
          parent: inner.getScrollPhysics(context),
        ),
      );
    }
    return _behavior!;
  }

  bool _onScroll(ScrollNotification notification) {
    if (notification is! OverscrollNotification) return false;
    final DragUpdateDetails? drag = notification.dragDetails;
    final BackGesture? gesture =
        _handoff.gestures[notification.metrics.axisDirection];
    if (drag == null || gesture == null) return false;
    final double along = _alongDismiss(gesture, drag.delta);
    if (_handingOff == null) {
      if (along <= 0 || _dragging || !widget.callbacks.canStart()) {
        return false;
      }
      _handingOff = gesture;
      _handoff.holding = true;
      _dragging = true;
      _pulled = 0;
      widget.callbacks.onStart();
    } else if (_handingOff != gesture) {
      return false;
    }
    final double fraction = along / _pageExtent(gesture);
    _pulled += fraction;
    widget.callbacks.onUpdate(fraction);
    if (_pulled <= 0) _endHandoff(0); // back at rest: the list takes over
    return false;
  }

  void _endHandoff(double velocityTowardsDismiss) {
    final BackGesture? gesture = _handingOff;
    if (gesture == null) return;
    _handingOff = null;
    _handoff.holding = false;
    if (!_dragging) return;
    _dragging = false;
    widget.callbacks.onEnd(velocityTowardsDismiss);
  }

  void _pointerDown(PointerDownEvent event) {
    if (_pointer != null) return;
    _pointer = event.pointer;
    _handoff.fingerDown = true;
    _velocity = VelocityTracker.withKind(event.kind)
      ..addPosition(event.timeStamp, event.position);
  }

  void _pointerMove(PointerMoveEvent event) {
    if (event.pointer == _pointer) {
      _velocity?.addPosition(event.timeStamp, event.position);
    }
  }

  void _pointerUp(PointerEvent event) {
    if (event.pointer != _pointer) return;
    _pointer = null;
    _handoff.fingerDown = false;
    final BackGesture? gesture = _handingOff;
    if (gesture == null) return;
    final Offset velocity = event is PointerUpEvent
        ? _velocity?.getVelocity().pixelsPerSecond ?? Offset.zero
        : Offset.zero;
    _endHandoff(_alongDismiss(gesture, velocity) / _pageExtent(gesture));
  }

  Widget _withHandoff(BuildContext context, Widget child) {
    _handoff.gestures = _handoffGestures(Directionality.of(context));
    if (_handoff.gestures.isEmpty) return child;
    return Listener(
      onPointerDown: _pointerDown,
      onPointerMove: _pointerMove,
      onPointerUp: _pointerUp,
      onPointerCancel: _pointerUp,
      child: NotificationListener<ScrollNotification>(
        onNotification: _onScroll,
        child: ScrollConfiguration(
          behavior: _scrollBehavior(context),
          child: child,
        ),
      ),
    );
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
            onPointerUp: _forget,
            onPointerCancel: _forget,
          ),
        ),
      );
    }

    Widget result = _withHandoff(context, widget.child);
    if (anywhere.isNotEmpty) {
      result = Listener(
        behavior: HitTestBehavior.translucent,
        onPointerDown: (PointerDownEvent e) => _addPointer(e, anywhere),
        onPointerUp: _forget,
        onPointerCancel: _forget,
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

/// Shared between a detector and the physics it gives the scrollables
/// inside it.
class _Handoff {
  /// Scroll directions that hand over at their leading edge, and to which
  /// gesture.
  Map<AxisDirection, BackGesture> gestures = const {};

  /// A finger is on the content: stop at the leading edge rather than
  /// bounce, so the overscroll can move the page.
  bool fingerDown = false;

  /// The page is pulled: hold the scrollable still.
  bool holding = false;
}

class _HandoffPhysics extends ScrollPhysics {
  const _HandoffPhysics(this.handoff, {super.parent});

  final _Handoff handoff;

  @override
  _HandoffPhysics applyTo(ScrollPhysics? ancestor) =>
      _HandoffPhysics(handoff, parent: buildParent(ancestor));

  @override
  double applyBoundaryConditions(ScrollMetrics position, double value) {
    if (handoff.gestures.containsKey(position.axisDirection)) {
      if (handoff.holding) return value - position.pixels;
      if (handoff.fingerDown) {
        final double min = position.minScrollExtent;
        if (value < position.pixels && position.pixels <= min) {
          return value - position.pixels;
        }
        if (value < min && min < position.pixels) return value - min;
      }
    }
    return super.applyBoundaryConditions(position, value);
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

/// A recognizer that can step back from a pointer it was given.
abstract interface class _Yielding {
  void yieldPointer(int pointer);
}

class _HorizontalRecognizer extends HorizontalDragGestureRecognizer
    implements _Yielding {
  _HorizontalRecognizer(this.gate, {super.debugOwner});

  final _DirectionGate gate;

  @override
  void yieldPointer(int pointer) {
    gate.forget(pointer);
    resolvePointer(pointer, GestureDisposition.rejected);
  }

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

class _VerticalRecognizer extends VerticalDragGestureRecognizer
    implements _Yielding {
  _VerticalRecognizer(this.gate, {super.debugOwner});

  final _DirectionGate gate;

  @override
  void yieldPointer(int pointer) {
    gate.forget(pointer);
    resolvePointer(pointer, GestureDisposition.rejected);
  }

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
