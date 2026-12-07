part of '../core.dart';

/// The navigation state saved for state restoration (and reported to the
/// platform as the current location). Each route is saved as its link,
/// so only routes with a [RouteLink] are saved; a stack is saved up to its
/// first route without one.
@immutable
class _Snapshot {
  const _Snapshot(this.state, this.location);

  /// Plain values only (lists, maps, strings, ints), as restoration needs.
  final Map<String, Object?> state;

  /// The top route's link, for the platform's idea of the location.
  final String location;
}

const String _snapshotKey = 'glide';

extension _Restoration on NavController {
  _Snapshot _snapshot() {
    String location = '/';
    List<Object?> save(NavStack stack) {
      final List<Object?> entries = [];
      for (int i = 0; i < stack._entries.length; i++) {
        final _Entry<Object?> entry = stack._entries[i];
        if (entry.isHeld) break; // a prefetch isn't open
        final Map<String, Object?> saved = {};
        if (i > 0) {
          // A stack's first route is known without saving it.
          final String? link = _savedLink(entry.route);
          if (link == null) break; // can't restore past this one
          saved['link'] = link;
          location = link;
        }
        final Map<String, Object?> tabs = {};
        entry.children.forEach((Object key, NavStack child) {
          if (key is int && !child._disposed) tabs['$key'] = save(child);
        });
        if (tabs.isNotEmpty) {
          saved['tabs'] = tabs;
          final NavStack? active = entry.activeChild;
          entry.children.forEach((Object key, NavStack child) {
            if (key is int && identical(child, active)) saved['tab'] = key;
          });
        }
        entries.add(saved);
      }
      return entries;
    }

    final List<Object?> rootState = save(root);
    return _Snapshot({_snapshotKey: 1, 'root': rootState}, location);
  }

  String? _savedLink(NavRoute<Object?> route) {
    final _Registration registration = _registry._lookup(route);
    if (registration.link == null) return null;
    try {
      return _linkTo(route);
    } catch (_) {
      return null; // encode failed: treat as unsaveable
    }
  }

  /// Rebuilds the stacks from a [_Snapshot]'s state. Each restored route
  /// passes its guards again (a route the user may no longer see stays
  /// closed, with nothing above it); without its link, restoring stops.
  Future<void> _restore(Map<Object?, Object?> state) async {
    final Object? rootState = state['root'];
    if (rootState is! List || _disposed) return;
    final int run = ++_linkRun; // a link arriving meanwhile wins
    root._popUntil((_) => false);

    Future<void> restore(NavStack stack, List<Object?> entries) async {
      for (int i = 0; i < entries.length; i++) {
        final Object? saved = entries[i];
        if (saved is! Map) return;
        _Entry<Object?> entry;
        if (i == 0) {
          entry = stack._entries.first;
        } else {
          final Object? link = saved['link'];
          if (link is! String) return;
          final (List<NavRoute<Object?>>, String)? resolved = _resolve(
            Uri.parse(link),
          );
          if (resolved == null) return;
          final NavRoute<Object?> route = resolved.$1.last;
          final _Registration registration = _registry._lookup(route);
          final FutureOr<GuardResult> pending = _decide(
            stack,
            route,
            registration,
            fromLink: true,
          );
          final GuardResult result = pending is GuardResult
              ? pending
              : await pending;
          if (run != _linkRun || _disposed || stack._disposed) return;
          if (!result.allowed) return;
          stack
              ._push<Object?>(route, registration, const _PushOptions())
              .ignore();
          entry = stack._entries.last;
        }
        final Object? tabs = saved['tabs'];
        final List<NavRoute<Object?>>? roots = entry.registration.tabsOf?.call(
          entry.route,
        );
        if (tabs is Map && roots != null) {
          for (final MapEntry<Object?, Object?> tab in tabs.entries) {
            final int? index = int.tryParse('${tab.key}');
            final Object? tabEntries = tab.value;
            if (index == null || index >= roots.length || tabEntries is! List) {
              continue;
            }
            final NavStack tabStack = entry.tabStack(index, roots[index])
              .._popUntil((_) => false);
            await restore(tabStack, tabEntries);
          }
          final Object? open = saved['tab'];
          if (open is int && entry.children[open] != null) {
            final NavTabsState? live = entry.tabs;
            if (live != null && live.mounted && live.index != open) {
              live._switchTo(open);
            } else {
              entry.activeChild = entry.children[open];
            }
          }
        }
      }
    }

    await restore(root, rootState);
  }
}
