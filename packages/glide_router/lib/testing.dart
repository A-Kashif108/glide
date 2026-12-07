/// Test helpers for code that navigates.
///
/// ```dart
/// testWidgets('tapping a user opens their profile', (tester) async {
///   final FakeNav nav = FakeNav();
///   await tester.pumpWidget(MaterialApp(
///     home: NavScope(nav: nav, child: const UserList()),
///   ));
///   await tester.tap(find.text('Ada'));
///   expect(nav.pushed.single, isA<ProfileRoute>());
///   nav.completeTop(true); // what the profile returns
/// });
/// ```
library;

import 'dart:async';
import 'dart:ui' show Rect;

import 'package:glide_transitions/glide_transitions.dart';

import 'src/core.dart';

/// A [Nav] that shows nothing and records what is pushed and popped.
/// Provide it with `NavScope(nav: fake, child: ...)`, or inject it where
/// code expects a [Nav] (a bloc, a service).
class FakeNav implements Nav {
  /// Starts with [routes] on the stack (none by default).
  FakeNav([List<NavRoute<Object?>> routes = const []])
    : _stack = [for (final route in routes) _FakeEntry(route, null)];

  final List<_FakeEntry> _stack;

  /// Every route pushed (or put in place with [replace]), in order.
  final List<NavRoute<Object?>> pushed = [];

  /// The result of every pop, in order.
  final List<Object?> popped = [];

  /// The origin given with each push, by route.
  final Map<NavRoute<Object?>, Rect?> origins = {};

  @override
  List<NavRoute<Object?>> get routes => [for (final e in _stack) e.route];

  @override
  bool get canPop => _stack.isNotEmpty;

  @override
  Future<R?> push<R>(
    NavRoute<R> route, {
    Rect? origin,
    RouteTransition? transition,
    NavLevel? level,
  }) {
    final Completer<R?> completer = Completer<R?>();
    _stack.add(
      _FakeEntry(route, (Object? value) => completer.complete(value as R?)),
    );
    pushed.add(route);
    origins[route] = origin;
    return completer.future;
  }

  /// Closes the top route as if it returned [result]: the push that opened
  /// it completes with [result].
  void completeTop([Object? result]) => pop(result);

  @override
  void pop([Object? result]) {
    if (_stack.isEmpty) return;
    popped.add(result);
    _stack.removeLast().complete?.call(result);
  }

  @override
  Future<bool> maybePop([Object? result]) async {
    if (!canPop) return false;
    pop(result);
    return true;
  }

  @override
  Future<R?> replace<R>(
    NavRoute<R> route, {
    Rect? origin,
    RouteTransition? transition,
  }) {
    if (_stack.isNotEmpty) _stack.removeLast().complete?.call(null);
    return push(route, origin: origin);
  }

  @override
  void popUntil(bool Function(NavRoute<Object?> route) keep) {
    while (_stack.isNotEmpty && !keep(_stack.last.route)) {
      pop();
    }
  }

  /// Resolves links for [resolveLink] and [pushLink]; null (the default)
  /// takes no link.
  List<NavRoute<Object?>>? Function(Uri link)? linkResolver;

  /// Every link pushed with [pushLink], in order (pushed or not).
  final List<Uri> pushedLinks = [];

  /// Every link opened with [openLink], in order.
  final List<Uri> openedLinks = [];

  @override
  List<NavRoute<Object?>>? resolveLink(Uri link) => linkResolver?.call(link);

  @override
  Future<Object?>? pushLink(
    Uri link, {
    bool replace = false,
    Rect? origin,
    RouteTransition? transition,
  }) {
    pushedLinks.add(link);
    final NavRoute<Object?>? route = resolveLink(link)?.last;
    if (route == null) return null;
    return replace
        ? this.replace<Object?>(route, origin: origin)
        : push<Object?>(route, origin: origin);
  }

  @override
  Future<void> openLink(Uri link) async {
    openedLinks.add(link);
    final List<NavRoute<Object?>>? routes = resolveLink(link);
    if (routes == null) return;
    popUntil((_) => false);
    for (final NavRoute<Object?> route in routes) {
      unawaited(push<Object?>(route));
    }
  }

  /// Every route given to [resetTo], in order.
  final List<NavRoute<Object?>> resets = [];

  @override
  Future<void> resetTo(
    NavRoute<Object?> route, {
    RouteTransition? transition,
  }) async {
    resets.add(route);
    // Closed, not popped: their pushes complete with null.
    while (_stack.isNotEmpty) {
      _stack.removeLast().complete?.call(null);
    }
    unawaited(push<Object?>(route));
  }

  /// Every route prefetched, in order.
  final List<NavRoute<Object?>> prefetched = [];

  @override
  NavPrefetch<R> prefetch<R>(
    NavRoute<R> route, {
    Rect? origin,
    RouteTransition? transition,
    NavLevel? level,
  }) {
    prefetched.add(route);
    return _FakePrefetch<R>(this, route, origin);
  }
}

class _FakePrefetch<R> implements NavPrefetch<R> {
  _FakePrefetch(this.nav, this.route, this.origin);

  final FakeNav nav;
  @override
  final NavRoute<R> route;
  final Rect? origin;

  @override
  bool isPending = true;

  @override
  Future<R?> push() {
    isPending = false;
    return nav.push(route, origin: origin);
  }

  @override
  void cancel() => isPending = false;
}

class _FakeEntry {
  _FakeEntry(this.route, this.complete);

  final NavRoute<Object?> route;
  final void Function(Object? value)? complete;
}

/// The route types in [expected] that [controller] has no screen for.
/// Use it to check that every contract route is registered:
///
/// ```dart
/// test('every route has a screen', () {
///   expect(missingRoutes(createNav(), profileApiRoutes), isEmpty);
/// });
/// ```
List<Type> missingRoutes(NavController controller, Iterable<Type> expected) => [
  for (final Type type in expected)
    if (!controller.registry.isRegistered(type)) type,
];
