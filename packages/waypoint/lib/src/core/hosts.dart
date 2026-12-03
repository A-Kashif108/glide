part of '../core.dart';

/// The entry whose screen [context] is in. Throws a helpful error outside
/// a screen shown by [NavController].
_Entry<Object?> _hostEntry(BuildContext context, String widget) {
  final NavScope? scope = context.getInheritedWidgetOfExactType<NavScope>();
  final Nav? nav = scope?.nav;
  if (nav is _StackNav && nav.entry != null) return nav.entry!;
  throw FlutterError(
    '$widget must be inside a screen shown by NavController: put it in the '
    'screen a module registers for a route.',
  );
}

/// A tab switch.
class TabSelected extends NavigationEvent {
  /// Creates the event.
  const TabSelected({
    required super.time,
    required super.route,
    required this.from,
    required this.to,
  });

  /// The tab left, by its root route's name.
  final String from;

  /// The tab opened.
  final String to;

  @override
  String describe() => 'tab    $from → $to (in ${route.label})';
}

/// Tabs, each with its own stack: the bottom-navigation shell of an app.
///
/// Put it in the screen of the route that holds the tabs. [tabs] are the
/// root routes of the tabs. A tab's stack is created the first time it is
/// shown, and keeps its routes and state while other tabs are shown.
/// Pushing from inside a tab opens on that tab's stack (unless the route
/// opens on the root one). Selecting the open tab again goes back to its
/// root. Switching tabs plays [transition].
///
/// ```dart
/// routes.add<ShellRoute>((context, _) => NavTabs(
///   tabs: const [HomeRoute(), SearchRoute()],
///   builder: (context, tabs) => Scaffold(
///     body: tabs.view,
///     bottomNavigationBar: NavigationBar(
///       selectedIndex: tabs.index,
///       onDestinationSelected: tabs.select,
///       destinations: [...],
///     ),
///   ),
/// ));
/// ```
class NavTabs extends StatefulWidget {
  /// Creates the tabs.
  const NavTabs({
    required this.tabs,
    required this.builder,
    this.transition,
    this.initialIndex = 0,
    this.backToInitial = true,
    super.key,
  });

  /// Each tab's root route.
  final List<NavRoute<Object?>> tabs;

  /// Builds the shell around the open tab ([NavTabsState.view]).
  final Widget Function(BuildContext context, NavTabsState tabs) builder;

  /// Plays when switching tabs: the new tab enters with its enter half,
  /// the old one leaves with its exit half. Defaults to a fade through.
  final RouteTransition? transition;

  /// The tab shown first.
  final int initialIndex;

  /// Whether back at the root of another tab returns to [initialIndex]
  /// before leaving.
  final bool backToInitial;

  /// The tabs around [context], for switching from inside a tab.
  static NavTabsState of(BuildContext context) {
    final NavTabsState? state = context.findAncestorStateOfType<NavTabsState>();
    if (state == null) throw FlutterError('No NavTabs above this context.');
    return state;
  }

  @override
  State<NavTabs> createState() => NavTabsState();
}

/// The open tab, and switching between tabs.
class NavTabsState extends State<NavTabs> with SingleTickerProviderStateMixin {
  late _Entry<Object?> _host;
  late int _index;
  int? _leaving;
  bool _initialised = false;

  late final AnimationController _switch = AnimationController(vsync: this);
  int _switchRun = 0;
  CurvedAnimation? _curved;

  /// The open tab.
  int get index => _index;

  /// How many tabs there are.
  int get length => widget.tabs.length;

  RouteTransition get _transition =>
      widget.transition ?? RouteTransitions.fadeThrough();

  NavStack _stack(int i) => _host.children.putIfAbsent(i, () {
    final NavRoute<Object?> root = widget.tabs[i];
    return NavStack._(
      _host.stack.controller,
      label: '${_host.stack.controller._registry._lookup(root).name} tab',
      host: _host,
    ).._add(root);
  });

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_initialised) return;
    _initialised = true;
    _host = _hostEntry(context, 'NavTabs');
    // The host entry outlives this state (a rebuilt shell keeps its tabs).
    final NavStack? active = _host.activeChild;
    _index = active == null
        ? widget.initialIndex
        : _host.children.entries.firstWhere((e) => e.value == active).key
              as int;
    _host.activeChild = _stack(_index);
  }

  /// Opens tab [i]. The open tab again: back to its root.
  void select(int i) {
    if (i == _index) {
      _stack(i)._popUntil((_) => false);
      return;
    }
    final int from = _index;
    final NavStack target = _stack(i);
    NavigationMonitor.report(
      (time) => TabSelected(
        time: time,
        route: _describe(_host),
        from: _stack(from).label,
        to: target.label,
      ),
    );
    final RouteTransition transition = _transition;
    final bool animate =
        transition.duration > Duration.zero &&
        !(MediaQuery.maybeDisableAnimationsOf(context) ?? false);
    setState(() {
      _index = i;
      _leaving = animate ? from : null;
      _host.activeChild = target;
    });
    // The answer to "can the app handle back?" may have changed with the
    // tab: re-ask, after the frame, from the open tab's view of things.
    SchedulerBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      NavigationNotification(
        canHandlePop: _backSwitchesTab || target.canPop,
      ).dispatch(context);
    });
    _host.stack.controller._stacksChanged();
    if (!animate) return;
    _curved?.dispose();
    _curved = CurvedAnimation(parent: _switch, curve: transition.curve);
    _switch.duration = transition.duration;
    final int run = ++_switchRun;
    _switch.forward(from: 0).whenCompleteOrCancel(() {
      // A newer switch may have interrupted this one; it owns the state.
      if (mounted && run == _switchRun) setState(() => _leaving = null);
    });
  }

  @override
  void dispose() {
    _curved?.dispose();
    _switch.dispose();
    super.dispose();
  }

  /// The open tab's stack, with the switch animation. Put it where the
  /// tab content goes.
  Widget get view {
    final RouteTransition transition = _transition;
    final Animation<double> progress = _curved ?? _switch;
    final List<int> shown = [
      for (final Object key in _host.children.keys)
        if (key is int && key != _index) key,
      _index, // the open tab paints last, over the one leaving
    ];
    return Stack(
      fit: StackFit.expand,
      children: [for (final int i in shown) _tab(i, transition, progress)],
    );
  }

  Widget _tab(int i, RouteTransition transition, Animation<double> progress) {
    final bool open = i == _index;
    final bool leaving = i == _leaving;
    // A GlobalKey, so the tab's Navigator keeps its state when the switch
    // animation wraps it in different widgets.
    Widget child = NavStackView(
      key: GlobalObjectKey(_stack(i)),
      stack: _stack(i),
    );
    if (_leaving != null && open && transition.enter != null) {
      child = transition.enter!(context, progress, child);
    } else if (leaving && transition.exit != null) {
      child = transition.exit!(context, progress, child);
    }
    return KeyedSubtree(
      key: ValueKey<int>(i),
      child: Offstage(
        offstage: !open && !leaving,
        // Hidden tabs keep their state but stop animating, and (through
        // TickerMode) never take the system back gesture.
        child: TickerMode(enabled: open, child: child),
      ),
    );
  }

  /// Whether back should switch to the first tab rather than leave.
  bool get _backSwitchesTab =>
      widget.backToInitial && _index != widget.initialIndex;

  @override
  Widget build(BuildContext context) {
    return PopScope<Object?>(
      canPop: !_backSwitchesTab,
      onPopInvokedWithResult: (bool didPop, Object? _) {
        if (!didPop && _backSwitchesTab) select(widget.initialIndex);
      },
      // Android only sends back presses while the app says it can handle
      // them, which Navigators work out from notifications. A tab's
      // Navigator at its root says no, and the Navigator around the tabs
      // passes that on even though the PopScope above will switch tabs.
      // Say yes for it while back would switch tabs.
      child: NotificationListener<NavigationNotification>(
        onNotification: (NavigationNotification notification) {
          if (notification.canHandlePop || !_backSwitchesTab) return false;
          const NavigationNotification(canHandlePop: true).dispatch(context);
          return true;
        },
        child: widget.builder(context, this),
      ),
    );
  }
}

/// A nested stack that finishes with a result: onboarding, checkout, a
/// multi-step form. Register it with [NavRegistry.addFlow].
///
/// Inside, `context.nav` pushes the next step onto the flow's stack. Back
/// on the first step leaves the flow. [NavFlowState.complete] closes the
/// whole flow with its result.
class NavFlow extends StatefulWidget {
  /// Starts the flow at [initial].
  const NavFlow({required this.initial, super.key});

  /// The first step.
  final NavRoute<Object?> initial;

  /// The flow around [context].
  static NavFlowState of(BuildContext context) {
    final NavFlowState? state = context.findAncestorStateOfType<NavFlowState>();
    if (state == null) throw FlutterError('No NavFlow above this context.');
    return state;
  }

  @override
  State<NavFlow> createState() => NavFlowState();
}

/// Finishing a flow.
class NavFlowState extends State<NavFlow> {
  late _Entry<Object?> _host;
  late NavStack _stack;
  bool _initialised = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_initialised) return;
    _initialised = true;
    _host = _hostEntry(context, 'NavFlow');
    _stack = _host.children.putIfAbsent(
      #flow,
      () => NavStack._(
        _host.stack.controller,
        label: '${_host.registration.name} flow',
        host: _host,
        bubblesPop: true,
      ).._add(widget.initial),
    );
    _host.activeChild = _stack;
  }

  /// Closes the whole flow; its push completes with [result].
  void complete([Object? result]) => _host.stack._popEntry(_host, result);

  /// The steps so far, first first.
  List<NavRoute<Object?>> get steps => _stack.routes;

  @override
  Widget build(BuildContext context) =>
      NavStackView(key: GlobalObjectKey(_stack), stack: _stack);
}

/// Describes an entry for events sent through [NavigationMonitor.report].
RouteInfo _describe(_Entry<Object?> entry) {
  final ModalRoute<Object?>? route = entry.flutterRoute;
  return route != null
      ? NavigationMonitor.describe(route)
      : RouteInfo(id: entry.id, name: entry.registration.name, kind: 'page');
}
