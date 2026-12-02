import 'package:feature_home/feature_home.dart';
import 'package:feature_profile/feature_profile.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:waypoint_transitions/waypoint_transitions.dart';

import 'gallery/demo_options.dart';
import 'gallery/demo_screen.dart';
import 'gallery/gallery_screen.dart';
import 'gallery/pages_api_demo.dart';
import 'shell.dart';
import 'showcase/fluid_showcase.dart';

/// Builds the app's router.
///
/// The shape of a typical multi-module app: a bottom tab bar where each tab
/// has its own Navigator, and some pages (Profile) opening on the root
/// Navigator, above the tabs. Features never import each other: the shell
/// wires them together here, and chooses every transition.
GoRouter createRouter() {
  final GlobalKey<NavigatorState> root = GlobalKey(debugLabel: 'root');
  return GoRouter(
    navigatorKey: root,
    routes: [
      StatefulShellRoute.indexedStack(
        builder: (context, state, shell) => AppShell(shell: shell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/',
                pageBuilder: (context, state) => TransitionPage<void>(
                  key: state.pageKey,
                  child: HomeScreen(
                    // feature_home hands up only the tapped tile's rect.
                    onOpenProfile: (origin) =>
                        context.push('/profile', extra: origin),
                    onOpenGallery: () => context.go('/gallery'),
                  ),
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/gallery',
                pageBuilder: (context, state) => TransitionPage<void>(
                  key: state.pageKey,
                  child: const GalleryScreen(),
                ),
                routes: [
                  GoRoute(
                    path: 'demo',
                    pageBuilder: (context, state) {
                      final options = DemoOptions.fromQuery(
                        state.uri.queryParameters,
                      );
                      return TransitionPage<void>(
                        key: state.pageKey,
                        transition: options.transition(context),
                        child: DemoScreen(options: options),
                      );
                    },
                  ),
                  GoRoute(
                    path: 'fluid',
                    pageBuilder: (context, state) => TransitionPage<void>(
                      key: state.pageKey,
                      transition: RouteTransitions.parallax(),
                      child: const FluidShowcase(),
                    ),
                  ),
                  GoRoute(
                    path: 'pages',
                    pageBuilder: (context, state) => TransitionPage<void>(
                      key: state.pageKey,
                      transition: RouteTransitions.modal(),
                      child: const PagesApiDemo(),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
      // On the root Navigator: covers the tab bar too. The page grows out
      // of the home tile that was tapped, and home's elements (inside the
      // Home tab's own Navigator) react to it.
      GoRoute(
        path: '/profile',
        parentNavigatorKey: root,
        pageBuilder: (context, state) {
          final Rect? origin = state.extra is Rect
              ? state.extra! as Rect
              : null;
          return TransitionPage<void>(
            key: state.pageKey,
            transition: origin == null
                ? RouteTransitions.sharedAxis(
                    SharedAxis.horizontal,
                    fillColor: Theme.of(context).colorScheme.surface,
                  )
                : RouteTransitions.blob(
                    origin: origin,
                    color: Theme.of(context).colorScheme.primary,
                    originRadius: 24,
                  ),
            child: const ProfileScreen(),
          );
        },
      ),
    ],
  );
}
