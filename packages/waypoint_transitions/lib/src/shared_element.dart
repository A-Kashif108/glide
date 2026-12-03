import 'package:flutter/foundation.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/widgets.dart';

import 'transition_route.dart';

/// An element that flies to the matching element (same [tag]) on the next
/// page when a route of this package opens, and back when it closes.
///
/// The flight follows the route's progress, so swipe-back and predictive
/// back carry it with the finger, halfway and back. It crosses navigators:
/// an avatar in a tab can fly to a page opened above the tabs. On the way
/// it morphs between the two ends' sizes, [borderRadius] and [color].
///
/// ```dart
/// // list
/// SharedElement(tag: 'user-$id', borderRadius: 24, child: Avatar(user))
/// // profile
/// SharedElement(tag: 'user-$id', borderRadius: 0, child: Header(user))
/// ```
///
/// During the flight both ends are hidden and a copy of each is drawn
/// over the pages, scaled to the flight's rect and cross-faded. The copies
/// are drawn above the pages, outside them: themes come along, but a child
/// that needs an ancestor such as `Material` (a `ListTile`) must include
/// it. The child must not contain a GlobalKey, since it is shown twice at
/// once.
class SharedElement extends StatefulWidget {
  /// Marks [child] as shared under [tag].
  const SharedElement({
    required this.tag,
    required this.child,
    this.borderRadius,
    this.color,
    super.key,
  });

  /// The key of a flight's widget in the overlay, for tests and tools
  /// that look for flights in progress.
  static const Key flightKey = ValueKey<String>('shared-element-flight');

  /// Matches this element with the one on the other page.
  final Object tag;

  /// The element.
  final Widget child;

  /// Corner radius, applied to the element here and morphed in flight.
  final double? borderRadius;

  /// Background colour, applied here and morphed in flight.
  final Color? color;

  @override
  State<SharedElement> createState() => _SharedElementState();
}

class _SharedElementState extends State<SharedElement> {
  /// Every mounted shared element.
  static final Set<_SharedElementState> all = {};

  ModalRoute<Object?>? route;

  /// Where it sat the last time its page was at rest, in global
  /// coordinates. A page underneath may be displaced (an exit transition,
  /// reactions) when a pop starts, so pops fly back to this.
  Rect? restRect;

  int _hidden = 0;
  bool _measurePending = false;

  @override
  void initState() {
    super.initState();
    all.add(this);
  }

  @override
  void dispose() {
    all.remove(this);
    SharedFlights._elementGone(this);
    super.dispose();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    route = ModalRoute.of(context);
    _scheduleMeasure();
  }

  void hide() {
    if (_hidden++ == 0 && mounted) setState(() {});
  }

  void show() {
    if (_hidden == 0) return;
    if (--_hidden == 0 && mounted) setState(() {});
  }

  /// Whether this element is shown within its page: not in a hidden tab
  /// (a `TickerMode` switched off between it and [page]). The page itself
  /// may be hidden behind the one above it (its overlay entry offstage)
  /// when a pop starts; that doesn't count.
  bool shownWithin(Element page) {
    if (!mounted) return false;
    bool shown = true;
    (context as Element).visitAncestorElements((Element ancestor) {
      if (identical(ancestor, page)) return false;
      final Widget widget = ancestor.widget;
      if (widget is TickerMode && !widget.enabled) shown = false;
      if (widget is Offstage && widget.offstage) shown = false;
      return shown;
    });
    return shown;
  }

  /// Where it is now, in global coordinates, if laid out.
  Rect? get rectNow {
    final RenderObject? box = context.findRenderObject();
    if (box is! RenderBox || !box.attached || !box.hasSize) return null;
    return MatrixUtils.transformRect(
      box.getTransformTo(null),
      Offset.zero & box.size,
    );
  }

  /// Whether its page is at rest: arrived, and nothing of ours covering it.
  bool get _atRest {
    final ModalRoute<Object?>? route = this.route;
    if (route == null || !route.isActive) return false;
    if (route.animation?.status != AnimationStatus.completed) return false;
    if (!(route.secondaryAnimation?.isDismissed ?? true)) return false;
    return RouteTransitionMixin.coveringRouteFor(context) == null;
  }

  void _scheduleMeasure() {
    if (_measurePending) return;
    _measurePending = true;
    SchedulerBinding.instance.addPostFrameCallback((_) {
      _measurePending = false;
      if (mounted && _hidden == 0 && _atRest) restRect = rectNow ?? restRect;
    });
  }

  @override
  Widget build(BuildContext context) {
    _scheduleMeasure();
    Widget result = widget.child;
    final Color? color = widget.color;
    if (color != null) result = ColoredBox(color: color, child: result);
    final double? radius = widget.borderRadius;
    if (radius != null && radius > 0) {
      result = ClipRRect(
        borderRadius: BorderRadius.circular(radius),
        child: result,
      );
    }
    return Visibility(
      visible: _hidden == 0,
      maintainState: true,
      maintainAnimation: true,
      maintainSize: true,
      child: result,
    );
  }
}

/// Starts and ends shared element flights for routes of this package.
/// Internal to the package.
abstract final class SharedFlights {
  static final List<_Flight> _flights = [];

  /// Whether any shared element exists (else there is nothing to do).
  static bool get anyElements => _SharedElementState.all.isNotEmpty;

  /// Starts flights for [route], which is arriving (or, with [arriving]
  /// false, leaving): from the elements on the page it covers to its own.
  static void start(
    RouteTransitionMixin<Object?> route, {
    required bool arriving,
  }) {
    if (!anyElements) return;
    final BuildContext? context = route.subtreeContext;
    final NavigatorState? navigator = route.navigator;
    final OverlayState? overlay = navigator?.overlay;
    if (context == null || overlay == null || !context.mounted) return;
    if (MediaQuery.maybeDisableAnimationsOf(context) ?? false) return;
    // A flight already following this route (a pop mid-push) carries on.
    if (_flights.any((f) => identical(f.route, route))) return;

    final Element subtree = context as Element;
    final Route<dynamic>? below = route.coveredRoute;
    final Element? belowSubtree = below is ModalRoute<dynamic>
        ? below.subtreeContext as Element?
        : null;
    final Map<Object, _SharedElementState> own = {};
    final Map<Object, _SharedElementState> under = {};
    for (final _SharedElementState element in _SharedElementState.all) {
      if (!element.mounted) continue;
      if (_isInside(element.context as Element, subtree)) {
        _put(own, element);
      } else if (belowSubtree != null &&
          _isInside(element.context as Element, belowSubtree) &&
          element.shownWithin(belowSubtree)) {
        _put(under, element);
      }
    }
    for (final MapEntry<Object, _SharedElementState> pair in own.entries) {
      final _SharedElementState? source = under[pair.key];
      if (source == null) continue;
      final _SharedElementState target = pair.value;
      // The page underneath is at rest when a push starts, but displaced
      // when a pop starts: use where it last rested.
      final Rect? from = arriving
          ? (source.rectNow ?? source.restRect)
          : (source.restRect ?? source.rectNow);
      final Rect? to = target.rectNow;
      if (from == null || to == null) continue;
      _end((f) => identical(f.source, source) || identical(f.target, target));
      _flights.add(_Flight(route, source, target, from, to, overlay));
    }
  }

  /// [route] is going away: end its flights.
  static void routeGone(RouteTransitionMixin<Object?> route) =>
      _end((f) => identical(f.route, route));

  static void _elementGone(_SharedElementState element) =>
      _end((f) => identical(f.source, element) || identical(f.target, element));

  static void _end(bool Function(_Flight flight) which) {
    for (final _Flight flight in [..._flights]) {
      if (which(flight)) flight.end();
    }
  }

  static void _put(
    Map<Object, _SharedElementState> map,
    _SharedElementState element,
  ) {
    final _SharedElementState? other = map[element.widget.tag];
    if (other != null && !identical(other, element)) {
      throw FlutterError(
        'Two SharedElements on one page share the tag '
        '"${element.widget.tag}". Each tag must be unique on its page.',
      );
    }
    map[element.widget.tag] = element;
  }

  static bool _isInside(Element element, Element ancestor) {
    if (identical(element, ancestor)) return true;
    bool found = false;
    element.visitAncestorElements((Element parent) {
      found = identical(parent, ancestor);
      return !found;
    });
    return found;
  }
}

/// One element flying between two pages, following [route]'s progress:
/// 0 is the page underneath ([source]), 1 the route's own page ([target]).
class _Flight {
  _Flight(
    this.route,
    this.source,
    this.target,
    Rect from,
    Rect to,
    OverlayState overlay,
  ) : _overlay = overlay {
    final RenderBox? box = overlay.context.findRenderObject() as RenderBox?;
    _from = box == null ? from : _toLocal(box, from);
    _to = box == null ? to : _toLocal(box, to);
    _sourceSize = from.size;
    _targetSize = to.size;
    source.hide();
    target.hide();
    _entry = OverlayEntry(builder: _build);
    overlay.insert(_entry);
    route.animation!.addStatusListener(_onStatus);
    // A released swipe settles before the gesture flag drops: check again
    // when it does.
    _gestures = route.navigator?.userGestureInProgressNotifier
      ?..addListener(_onGestureFlag);
  }

  ValueListenable<bool>? _gestures;

  void _onGestureFlag() => _onStatus(route.animation!.status);

  final RouteTransitionMixin<Object?> route;
  final _SharedElementState source;
  final _SharedElementState target;
  final OverlayState _overlay;
  late final Rect _from;
  late final Rect _to;
  late final Size _sourceSize;
  late final Size _targetSize;
  late final OverlayEntry _entry;
  bool _ended = false;

  static Rect _toLocal(RenderBox box, Rect global) =>
      box.globalToLocal(global.topLeft) & global.size;

  void _onStatus(AnimationStatus status) {
    // While a finger holds the page, reaching either end isn't the end.
    if (route.navigator?.userGestureInProgress ?? false) return;
    if (status.isCompleted || status.isDismissed) end();
  }

  void end() {
    if (_ended) return;
    _ended = true;
    // Ending can be triggered while the tree is being built or torn down
    // (a page removed, an element disposed), when nothing may be marked
    // for rebuild: finish right after the frame then.
    if (SchedulerBinding.instance.schedulerPhase ==
        SchedulerPhase.persistentCallbacks) {
      SchedulerBinding.instance
        ..addPostFrameCallback((_) => _finish())
        ..ensureVisualUpdate();
      SharedFlights._flights.remove(this);
      return;
    }
    _finish();
  }

  void _finish() {
    SharedFlights._flights.remove(this);
    route.animation?.removeStatusListener(_onStatus);
    _gestures?.removeListener(_onGestureFlag);
    if (_entry.mounted) _entry.remove();
    _entry.dispose();
    source.show();
    target.show();
  }

  Widget _copy(_SharedElementState end, Size size) => SizedBox.fromSize(
    size: size,
    child: InheritedTheme.captureAll(end.context, end.widget.child),
  );

  Widget _build(BuildContext context) {
    if (!_overlay.mounted) return const SizedBox.shrink();
    return AnimatedBuilder(
      animation: route.progress,
      builder: (context, _) {
        final double t = route.progress.value.clamp(0.0, 1.0);
        final Rect rect = Rect.lerp(_from, _to, t)!;
        final double radius = _lerp(
          source.widget.borderRadius,
          target.widget.borderRadius,
          t,
        );
        final Color? color = Color.lerp(
          source.widget.color,
          target.widget.color,
          t,
        );
        final (double fadeOut, double fadeIn) = _fades(t, color != null);
        Widget flying = Stack(
          fit: StackFit.expand,
          children: [
            if (color != null) ColoredBox(color: color),
            if (fadeOut > 0)
              Opacity(
                opacity: fadeOut,
                child: FittedBox(
                  fit: BoxFit.fill,
                  child: _copy(source, _sourceSize),
                ),
              ),
            if (fadeIn > 0)
              Opacity(
                opacity: fadeIn,
                child: FittedBox(
                  fit: BoxFit.fill,
                  child: _copy(target, _targetSize),
                ),
              ),
          ],
        );
        if (radius > 0) {
          flying = ClipRRect(
            borderRadius: BorderRadius.circular(radius),
            child: flying,
          );
        }
        return Positioned.fromRect(
          key: SharedElement.flightKey,
          rect: rect,
          child: IgnorePointer(child: flying),
        );
      },
    );
  }

  /// How opaque the two ends' contents are at [t]. Material's clean fades:
  /// with a container (a colour) to carry the shape, the old content fades
  /// out completely before the new fades in (fade through); without one, a
  /// quick cross-fade early on, in the fastest part of the motion, so
  /// half-transparent overlaps barely show.
  static (double, double) _fades(double t, bool container) {
    double between(double begin, double end) =>
        ((t - begin) / (end - begin)).clamp(0.0, 1.0);
    if (container) return (1 - between(0, 0.3), between(0.3, 0.8));
    final double crossed = between(0.15, 0.4);
    return (1 - crossed, crossed);
  }

  static double _lerp(double? a, double? b, double t) =>
      (a ?? b ?? 0) + ((b ?? a ?? 0) - (a ?? b ?? 0)) * t;
}
