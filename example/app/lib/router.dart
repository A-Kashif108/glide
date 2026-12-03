import 'package:feature_home/feature_home.dart';
import 'package:feature_profile/feature_profile.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:waypoint_transitions/waypoint_transitions.dart';

import 'gallery/demo_options.dart';
import 'gallery/demo_screen.dart';
import 'gallery/gallery_screen.dart';
import 'gallery/pages_api_demo.dart';
import 'gallery/presentations_demo.dart';
import 'log/navigation_log_screen.dart';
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
  final GlobalKey<NavigatorState> homeTab = GlobalKey(debugLabel: 'home-tab');
  final GlobalKey<NavigatorState> galleryTab = GlobalKey(
    debugLabel: 'gallery-tab',
  );
  // Labelled keys name the navigators in the navigation log. Routes of
  // waypoint_transitions report themselves; the observers add the others.
  return GoRouter(
    navigatorKey: root,
    observers: [NavigationMonitor.observer()],
    routes: [
      StatefulShellRoute.indexedStack(
        builder: (context, state, shell) => AppShell(shell: shell),
        branches: [
          StatefulShellBranch(
            navigatorKey: homeTab,
            observers: [NavigationMonitor.observer()],
            routes: [
              GoRoute(
                path: '/',
                pageBuilder: (context, state) => TransitionPage<void>(
                  key: state.pageKey,
                  name: state.uri.toString(),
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
            navigatorKey: galleryTab,
            observers: [NavigationMonitor.observer()],
            routes: [
              GoRoute(
                path: '/gallery',
                pageBuilder: (context, state) => TransitionPage<void>(
                  key: state.pageKey,
                  name: state.uri.toString(),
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
                        name: state.uri.toString(),
                        transition: options.transition(context),
                        child: DemoScreen(options: options),
                      );
                    },
                  ),
                  GoRoute(
                    path: 'fluid',
                    pageBuilder: (context, state) => TransitionPage<void>(
                      key: state.pageKey,
                      name: state.uri.toString(),
                      transition: RouteTransitions.parallax(),
                      child: const FluidShowcase(),
                    ),
                  ),
                  GoRoute(
                    path: 'presentations',
                    pageBuilder: (context, state) => TransitionPage<void>(
                      key: state.pageKey,
                      name: state.uri.toString(),
                      transition: RouteTransitions.parallax(),
                      child: const PresentationsDemo(),
                    ),
                  ),
                  GoRoute(
                    path: 'log',
                    pageBuilder: (context, state) => TransitionPage<void>(
                      key: state.pageKey,
                      name: state.uri.toString(),
                      transition: RouteTransitions.parallax(),
                      child: const NavigationLogScreen(),
                    ),
                  ),
                  GoRoute(
                    path: 'pages',
                    pageBuilder: (context, state) => TransitionPage<void>(
                      key: state.pageKey,
                      name: state.uri.toString(),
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
            name: state.uri.toString(),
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
            child: ProfileScreen(
              onEditProfile: () => context.push('/profile/edit'),
            ),
          );
        },
        routes: [
          // A sheet that is a real route: a deep link to /profile/edit
          // opens it, the back button closes it, and the log shows it.
          GoRoute(
            path: 'edit',
            parentNavigatorKey: root,
            pageBuilder: (context, state) => TransitionPage<bool>(
              key: state.pageKey,
              name: state.uri.toString(),
              presentation: SheetPresentation(
                stacked: true,
                color: Theme.of(context).colorScheme.surfaceContainerLow,
              ),
              child: const EditProfileSheet(),
            ),
          ),
        ],
      ),
    ],
  );
}
