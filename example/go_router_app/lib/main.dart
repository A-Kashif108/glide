// waypoint_transitions in a go_router app: transitions, presentations and
// navigation events, with go_router doing the routing. No waypoint router.

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:waypoint_transitions/waypoint_transitions.dart';

void main() {
  NavigationMonitor.logToConsole();
  runApp(GoRouterExample(router: createRouter()));
}

GoRouter createRouter() {
  final GlobalKey<NavigatorState> root = GlobalKey(debugLabel: 'root');
  return GoRouter(
    navigatorKey: root,
    observers: [NavigationMonitor.observer()],
    routes: [
      StatefulShellRoute.indexedStack(
        builder: (context, state, shell) => Scaffold(
          body: shell,
          bottomNavigationBar: NavigationBar(
            selectedIndex: shell.currentIndex,
            onDestinationSelected: shell.goBranch,
            destinations: const [
              NavigationDestination(icon: Icon(Icons.home), label: 'Home'),
              NavigationDestination(icon: Icon(Icons.star), label: 'Other'),
            ],
          ).reactToTransitions(),
        ),
        branches: [
          StatefulShellBranch(
            navigatorKey: GlobalKey(debugLabel: 'home-tab'),
            observers: [NavigationMonitor.observer()],
            routes: [
              GoRoute(
                path: '/',
                pageBuilder: (context, state) => TransitionPage<void>(
                  key: state.pageKey,
                  name: state.uri.path,
                  child: const _Home(),
                ),
                routes: [
                  GoRoute(
                    path: 'detail',
                    pageBuilder: (context, state) => TransitionPage<void>(
                      key: state.pageKey,
                      name: state.uri.path,
                      transition: RouteTransitions.parallax(),
                      child: const _Detail(),
                    ),
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            navigatorKey: GlobalKey(debugLabel: 'other-tab'),
            observers: [NavigationMonitor.observer()],
            routes: [
              GoRoute(
                path: '/other',
                pageBuilder: (context, state) => TransitionPage<void>(
                  key: state.pageKey,
                  name: state.uri.path,
                  child: const _Page('Other tab'),
                ),
              ),
            ],
          ),
        ],
      ),
      // Above the tabs, growing out of the tapped tile.
      GoRoute(
        path: '/grow',
        parentNavigatorKey: root,
        pageBuilder: (context, state) => TransitionPage<void>(
          key: state.pageKey,
          name: state.uri.path,
          transition: RouteTransitions.blob(
            origin: state.extra! as Rect,
            color: Colors.indigo,
          ),
          child: const _Page('Grown'),
        ),
      ),
      // A sheet that is a go_router page.
      GoRoute(
        path: '/sheet',
        parentNavigatorKey: root,
        pageBuilder: (context, state) => TransitionPage<String>(
          key: state.pageKey,
          name: state.uri.path,
          presentation: const SheetPresentation(stacked: true),
          child: const _Sheet(),
        ),
      ),
    ],
  );
}

class GoRouterExample extends StatelessWidget {
  const GoRouterExample({required this.router, super.key});

  final GoRouter router;

  @override
  Widget build(BuildContext context) => MaterialApp.router(
    theme: ThemeData(colorSchemeSeed: Colors.indigo),
    routerConfig: router,
  );
}

class _Home extends StatelessWidget {
  const _Home();

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('go_router + transitions')),
    body: ListView(
      padding: const EdgeInsets.all(16),
      children: [
        ListTile(
          // Flies into the detail page's header (a shared element).
          leading: const SharedElement(
            tag: 'detail-icon',
            borderRadius: 20,
            color: Color(0xFFDDE1FF),
            child: SizedBox.square(dimension: 40, child: Icon(Icons.star)),
          ),
          title: const Text('Detail (parallax)'),
          onTap: () => context.push('/detail'),
        ).reactToTransitions(),
        Builder(
          builder: (tile) => ListTile(
            title: const Text('Grow from here (blob)'),
            onTap: () =>
                context.push('/grow', extra: TransitionOrigin.of(tile)),
          ),
        ).reactToTransitions(),
        ListTile(
          title: const Text('Sheet'),
          onTap: () async {
            final String? picked = await context.push<String>('/sheet');
            if (!context.mounted) return;
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text('Picked $picked')));
          },
        ).reactToTransitions(),
      ],
    ),
  );
}

class _Page extends StatelessWidget {
  const _Page(this.title);

  final String title;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(title)),
    body: Center(child: Text(title).reactToTransitions()),
  );
}

class _Detail extends StatelessWidget {
  const _Detail();

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Detail')),
    body: const Column(
      children: [
        SharedElement(
          tag: 'detail-icon',
          color: Color(0xFFDDE1FF),
          child: SizedBox(
            height: 160,
            width: double.infinity,
            child: Icon(Icons.star, size: 72),
          ),
        ),
      ],
    ),
  );
}

class _Sheet extends StatelessWidget {
  const _Sheet();

  @override
  Widget build(BuildContext context) => Material(
    type: MaterialType.transparency,
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (final String fruit in const ['Apple', 'Pear'])
          ListTile(title: Text(fruit), onTap: () => context.pop(fruit)),
      ],
    ),
  );
}
