part of '../core.dart';

/// How a route appears as a deep link: its path pattern, and how to turn a
/// link into the route (and back).
///
/// ```dart
/// routes.add<ProfileRoute>(
///   (context, route) => ProfileScreen(userId: route.userId),
///   link: RouteLink(
///     '/users/:id',
///     decode: (args) => ProfileRoute(userId: args['id']),
///     encode: (route) => {'id': route.userId},
///   ),
/// );
/// ```
///
/// Links are only parsed when one arrives; pushing never touches paths.
@immutable
class RouteLink<T extends NavRoute<Object?>> {
  /// A link pattern: literal segments and `:name` parameters.
  const RouteLink(
    this.pattern, {
    required this.decode,
    this.encode,
    this.parent,
  });

  /// The path, such as `/users/:id`.
  final String pattern;

  /// Builds the route from a matching link. Throw (for example with
  /// [LinkArgs.integer] on a bad number) to reject the link: it is then
  /// treated as unknown.
  final T Function(LinkArgs args) decode;

  /// The route's values for a link: `:name` parameters fill the path, the
  /// rest become query parameters. Needed for `NavController.linkTo`.
  final Map<String, String> Function(T route)? encode;

  /// The route that should be underneath when a link opens this one, so
  /// back leads somewhere sensible: `/profile/edit` puts the profile
  /// below the editor. A tab's root route opens that tab. Null puts it on
  /// the app's initial route (or the open tab).
  final NavRoute<Object?>? Function(T route)? parent;
}

/// A link's values: path parameters and query parameters.
@immutable
class LinkArgs {
  const LinkArgs._(this.path, this.query);

  /// The `:name` parameters.
  final Map<String, String> path;

  /// The query parameters.
  final Map<String, String> query;

  /// A value by name, from the path or else the query. Throws a
  /// FormatException if it is missing, which rejects the link.
  String operator [](String name) =>
      path[name] ??
      query[name] ??
      (throw FormatException('The link has no "$name".'));

  /// A value by name, or null.
  String? optional(String name) => path[name] ?? query[name];

  /// A whole number by name. Throws a FormatException (rejecting the link)
  /// if it is missing or not a number.
  int integer(String name) {
    final String value = this[name];
    return int.tryParse(value) ??
        (throw FormatException('"$name" is not a number: $value'));
  }
}

/// A deep link arrived.
class LinkOpened extends NavigationEvent {
  /// Creates the event.
  const LinkOpened({
    required super.time,
    required super.route,
    required this.pattern,
    required this.stack,
    this.pushed = false,
  });

  /// The pattern it matched, or null if no route took it. (Never the link
  /// itself, which may carry tokens.)
  final String? pattern;

  /// The routes it asked for, bottom first, by name.
  final List<String> stack;

  /// Whether it was pushed onto what is open (`Nav.pushLink`) rather than
  /// opened in its place (`openLink`).
  final bool pushed;

  @override
  String describe() {
    final String how = pushed ? ' (pushed)' : '';
    return pattern == null
        ? 'link   unknown$how${stack.isEmpty ? '' : ' → ${stack.join(' › ')}'}'
        : 'link   $pattern → ${stack.join(' › ')}$how';
  }
}

class _LinkPattern {
  _LinkPattern(this.registration, this.link)
    : segments = Uri.parse(
        link.pattern,
      ).pathSegments.where((s) => s.isNotEmpty).toList();

  final _Registration registration;
  final _ErasedLink link;
  final List<String> segments;

  /// Path parameters if [path] matches, else null.
  Map<String, String>? match(List<String> path) {
    if (path.length != segments.length) return null;
    final Map<String, String> params = {};
    for (int i = 0; i < segments.length; i++) {
      final String segment = segments[i];
      if (segment.startsWith(':')) {
        params[segment.substring(1)] = path[i];
      } else if (segment != path[i]) {
        return null;
      }
    }
    return params;
  }

  /// Literal segments outrank parameters, left to right: `/profile/edit`
  /// wins over `/profile/:id`.
  int compareSpecificity(_LinkPattern other) {
    for (int i = 0; i < segments.length; i++) {
      final bool literal = !segments[i].startsWith(':');
      final bool otherLiteral = !other.segments[i].startsWith(':');
      if (literal != otherLiteral) return literal ? 1 : -1;
    }
    return 0;
  }

  String encode(NavRoute<Object?> route) {
    final Map<String, String> values = {...?link.encode?.call(route)};
    final List<String> path = [
      for (final String segment in segments)
        segment.startsWith(':')
            ? (values.remove(segment.substring(1)) ??
                  (throw StateError(
                    '${registration.name}: encode gave no "${segment.substring(1)}" '
                    'for ${link.pattern}.',
                  )))
            : segment,
    ];
    return Uri(
      path: '/${path.join('/')}',
      queryParameters: values.isEmpty ? null : values,
    ).toString();
  }
}

/// A [RouteLink] with its route type erased, for the registry.
class _ErasedLink {
  _ErasedLink({
    required this.pattern,
    required this.decode,
    required this.encode,
    required this.parent,
  });

  final String pattern;
  final NavRoute<Object?> Function(LinkArgs args) decode;
  final Map<String, String> Function(NavRoute<Object?> route)? encode;
  final NavRoute<Object?>? Function(NavRoute<Object?> route)? parent;
}

extension _Links on NavController {
  /// Opens [uri]: see [NavController.openLink].
  /// The route a pushed link opens (its target, without parents), after
  /// reporting it; null when no route takes it.
  NavRoute<Object?>? _linkTarget(Uri uri, {required bool replace}) {
    final (List<NavRoute<Object?>>, String)? resolved = _resolve(uri);
    NavigationMonitor.report(
      (time) => LinkOpened(
        time: time,
        route: const RouteInfo(id: 0, name: 'link', kind: 'link'),
        pattern: resolved?.$2,
        stack: [if (resolved != null) _registry._lookup(resolved.$1.last).name],
        pushed: true,
      ),
    );
    return resolved?.$1.last;
  }

  Future<void> _openLink(Uri uri) async {
    final int run = ++_linkRun;
    _cancelPrefetches();
    final (List<NavRoute<Object?>>, String)? resolved = _resolve(uri);
    final List<NavRoute<Object?>> chain;
    final String? pattern;
    if (resolved == null) {
      final NavRoute<Object?>? fallback = _onUnknownLink?.call(uri);
      chain = [?fallback];
      pattern = null;
    } else {
      (chain, pattern) = resolved;
    }
    NavigationMonitor.report(
      (time) => LinkOpened(
        time: time,
        route: const RouteInfo(id: 0, name: 'link', kind: 'link'),
        pattern: pattern,
        stack: [for (final r in chain) _registry._lookup(r).name],
      ),
    );
    if (chain.isEmpty || _disposed) return;

    final _Entry<Object?> first = root._entries.first;
    final List<NavRoute<Object?>>? tabs = first.registration.tabsOf?.call(
      first.route,
    );

    // A link that selects a tab (names its root) passes that tab root's
    // guards first. Blocked, nothing changes; redirected, the link still
    // clears what is open (back to the tabs), then the redirect opens.
    if (tabs != null) {
      final int named = tabs.indexWhere(
        (tab) => tab.runtimeType == chain.first.runtimeType,
      );
      if (named >= 0) {
        final NavRoute<Object?> tabRoot = tabs[named];
        final _Registration registration = _registry._lookup(tabRoot);
        final NavStack tabStack = first.tabStack(named, tabRoot);
        final FutureOr<GuardResult> pending = _decide(
          tabStack,
          tabRoot,
          registration,
          fromLink: true,
        );
        final GuardResult result = pending is GuardResult
            ? pending
            : await pending;
        if (run != _linkRun || _disposed) return;
        if (!result.allowed) {
          _reportGuard(tabRoot, registration, tabStack, result, true, false);
          final NavRoute<Object?>? redirect = result.redirectTo;
          if (redirect == null) return;
          root._popUntil((_) => false);
          final NavStack open = first.activeChild ?? root;
          unawaited(
            _open<Object?>(
              _stackFor(open, redirect, null),
              redirect,
              const _PushOptions(),
              fromLink: true,
              redirects: [registration.name],
            ),
          );
          return;
        }
      }
    }

    // Like go_router's go: the link replaces what is open. Closed routes'
    // pushes complete with null; PopScope isn't consulted.
    root._popUntil((_) => false);
    NavStack stack = root;
    int start = 0;
    if (tabs != null) {
      int index = tabs.indexWhere(
        (tab) => tab.runtimeType == chain.first.runtimeType,
      );
      if (index >= 0) {
        start = 1; // the tab's root is already there
      } else {
        index = first.tabs?.index ?? first.registration.initialTab;
      }
      stack = first.tabStack(index, tabs[index]).._popUntil((_) => false);
      final NavTabsState? live = first.tabs;
      if (live != null && live.mounted) {
        if (live.index != index) live._switchTo(index);
      } else {
        first.activeChild = stack;
      }
    }

    for (int i = start; i < chain.length; i++) {
      final NavRoute<Object?> route = chain[i];
      final NavStack target = _stackFor(stack, route, null);
      final _Registration registration = _registry._lookup(route);
      final FutureOr<GuardResult> pending = _decide(
        target,
        route,
        registration,
        fromLink: true,
      );
      final GuardResult result = pending is GuardResult
          ? pending
          : await pending;
      // A newer link, or the app going away, wins.
      if (run != _linkRun || _disposed || target._disposed) return;
      if (!result.allowed) {
        _reportGuard(route, registration, target, result, true, false);
        final NavRoute<Object?>? redirect = result.redirectTo;
        if (redirect != null) {
          unawaited(
            _open<Object?>(
              _stackFor(target, redirect, null),
              redirect,
              const _PushOptions(),
              fromLink: true,
              redirects: [registration.name],
            ),
          );
        }
        return; // nothing above a refused route
      }
      target._push<Object?>(route, registration, const _PushOptions()).ignore();
      stack = target;
    }
  }

  /// A link to [route], from its registration's [RouteLink].
  String _linkTo(NavRoute<Object?> route) {
    final _Registration registration = _registry._lookup(route);
    for (final _LinkPattern pattern in _registry._links) {
      if (identical(pattern.registration, registration)) {
        return pattern.encode(route);
      }
    }
    throw StateError(
      '${registration.name} has no link: give its registration a RouteLink.',
    );
  }

  /// The routes [uri] asks for, bottom first, and the pattern it matched;
  /// or null if nothing takes it.
  (List<NavRoute<Object?>>, String)? _resolve(Uri uri) {
    final List<String> path = uri.pathSegments
        .where((s) => s.isNotEmpty)
        .toList();
    _LinkPattern? best;
    Map<String, String>? params;
    void search() {
      for (final _LinkPattern candidate in _registry._links) {
        final Map<String, String>? found = candidate.match(path);
        if (found == null) continue;
        if (best == null || candidate.compareSpecificity(best!) > 0) {
          best = candidate;
          params = found;
        }
      }
    }

    search();
    if (best == null && _registry._pending.isNotEmpty) {
      // Lazy modules haven't told us their links yet.
      _registry._registerAll();
      search();
    }
    final _LinkPattern? matched = best;
    if (matched == null) return null;
    final NavRoute<Object?> route;
    try {
      route = matched.link.decode(LinkArgs._(params!, uri.queryParameters));
    } catch (_) {
      return null; // a malformed link is an unknown one
    }
    final List<NavRoute<Object?>> chain = [route];
    for (int i = 0; i < 16; i++) {
      final _Registration registration = _registry._lookup(chain.first);
      final NavRoute<Object?>? parent = registration.link?.parent?.call(
        chain.first,
      );
      if (parent == null) break;
      chain.insert(0, parent);
    }
    return (chain, matched.link.pattern);
  }
}
