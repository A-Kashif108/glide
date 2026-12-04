part of '../core.dart';

/// A destination, as a typed value: what to show and with which arguments.
/// [R] is what it returns when it closes.
///
/// Routes are small immutable classes, usually kept in a feature's
/// lightweight contract package, so other features can open them without
/// depending on the feature that builds them.
///
/// ```dart
/// // profile_api
/// class ProfileRoute extends NavRoute<bool> {
///   const ProfileRoute({required this.userId});
///   final String userId;
/// }
///
/// // anywhere
/// final bool? followed = await context.nav.push(ProfileRoute(userId: '42'));
/// ```
@immutable
abstract class NavRoute<R> {
  /// Const constructor for subclasses.
  const NavRoute();

  // Defined here so the entry, its completer and its page are typed with
  // the route's real result type, which `push<R>` alone can't guarantee.
  _Entry<R> _createEntry(
    NavStack stack,
    _Registration registration,
    _PushOptions options,
  ) => _Entry<R>(this, stack, registration, options);
}

/// How a route opens, chosen at the push.
@immutable
class _PushOptions {
  const _PushOptions({this.origin, this.transition});

  final Rect? origin;
  final RouteTransition? transition;
}

/// Which stack a route opens on.
enum NavLevel {
  /// The stack of whoever pushes: inside a tab, that tab's stack; inside a
  /// flow, the flow's.
  nearest,

  /// The app's root stack, above any tabs or flows.
  root,
}

int _nextEntryId = 1;

/// One route on a stack: its result, its page, and the stacks nested in it
/// (tabs, flows).
class _Entry<R> {
  _Entry(this.route, this.stack, this.registration, this.options)
    : id = _nextEntryId++;

  final NavRoute<R> route;
  final NavStack stack;
  final _Registration registration;
  final _PushOptions options;
  final int id;

  final Completer<R?> _completer = Completer<R?>();

  /// Completes once, with the popped value or null.
  Future<R?> get result => _completer.future;

  bool get isComplete => _completer.isCompleted;

  /// Throws, naming the route, if [value] isn't what it returns. Checked
  /// before a pop reaches the Navigator, which would otherwise fail with
  /// a TypeError midway and stay broken.
  void checkResult(Object? value) {
    if (value == null || value is R) return;
    throw ArgumentError.value(
      value,
      'result',
      '${registration.name} returns $R?, not ${value.runtimeType}',
    );
  }

  void complete(Object? value) {
    if (_completer.isCompleted) return;
    _completer.complete(value as R?);
  }

  /// The type of the screen, once built, for navigation events.
  String? screenType;

  /// The Flutter route showing this entry, once built.
  ModalRoute<Object?>? flutterRoute;

  /// Stacks nested in this entry's screen, by the key their host gave.
  final Map<Object, NavStack> children = {};

  /// The nested stack the user is looking at, if any.
  NavStack? activeChild;

  /// The live tabs in this entry's screen, once built.
  NavTabsState? tabs;

  /// Tab [index]'s stack, created on first use with [root] at its bottom.
  /// Shared by [NavTabs] and links, so both see the same stacks.
  NavStack tabStack(int index, NavRoute<Object?> root) =>
      children.putIfAbsent(index, () {
        final NavController controller = stack.controller;
        return NavStack._(
          controller,
          label: '${controller._registry._lookup(root).name} tab',
          host: this,
        ).._add(root);
      });

  /// While true, the page is built but held hidden (a prefetch).
  ValueNotifier<bool>? hold;

  /// Whether the entry is a prefetch not opened yet.
  bool get isHeld => hold?.value ?? false;

  Page<R>? _page;

  /// Built once and reused, so pushing or popping other routes never
  /// rebuilds this one's screen.
  Page<R> page(BuildContext context) => _page ??= TransitionPage<R>(
    key: ValueKey<int>(id),
    name: registration.name,
    transition:
        options.transition ??
        registration.transitionFor(context, route, options.origin),
    presentation: registration.presentationFor(route, options.origin),
    onPopInvoked: (bool didPop, R? value) {
      if (didPop) complete(value);
    },
    hold: hold,
    child: _EntryScope(entry: this),
  );

  /// Whether its screen has been counted as shown (for the module's
  /// onExit), whether that screen is built right now (a released page's
  /// isn't), and whether the entry has left its stack.
  bool _counted = false;
  bool _mounted = false;
  bool _disposed = false;

  void _screenMounted() {
    _mounted = true;
    if (_counted) return;
    _counted = true;
    stack.controller._screenShown(this);
  }

  void _screenUnmounted() {
    _mounted = false;
    // Released while still on its stack: not gone.
    if (_disposed) _uncount();
  }

  void _uncount() {
    if (!_counted) return;
    _counted = false;
    stack.controller._screenGone(this);
  }

  void dispose() {
    _disposed = true;
    // A released page has no screen left to tell us it went.
    if (!_mounted) _uncount();
    complete(null);
    hold?.dispose();
    hold = null;
    for (final NavStack child in children.values) {
      child.dispose();
    }
    children.clear();
    activeChild = null;
  }

  @override
  String toString() => '${registration.name}#$id';
}
