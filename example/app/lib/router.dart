import 'package:feature_home/feature_home.dart';
import 'package:feature_profile/feature_profile.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:waypoint_transitions/waypoint_transitions.dart';

import 'gallery/demo_options.dart';
import 'gallery/demo_screen.dart';
import 'gallery/gallery_screen.dart';
import 'gallery/pages_api_demo.dart';
import 'showcase/fluid_showcase.dart';

/// Builds the app's router. Every route uses a [TransitionPage], which is
/// all go_router needs to run waypoint transitions.
GoRouter createRouter() => GoRouter(
  routes: [
    GoRoute(
      path: '/',
      pageBuilder: (context, state) => TransitionPage<void>(
        key: state.pageKey,
        transition: RouteTransitions.adaptive(),
        child: HomeScreen(
          onOpenProfile: () => context.push('/profile'),
          onOpenGallery: () => context.push('/gallery'),
        ),
      ),
      routes: [
        GoRoute(
          path: 'profile',
          pageBuilder: (context, state) => TransitionPage<void>(
            key: state.pageKey,
            transition: RouteTransitions.sharedAxis(
              SharedAxis.horizontal,
              fillColor: Theme.of(context).colorScheme.surface,
            ),
            child: const ProfileScreen(),
          ),
        ),
        GoRoute(
          path: 'gallery',
          pageBuilder: (context, state) => TransitionPage<void>(
            key: state.pageKey,
            transition: RouteTransitions.parallax(),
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
);
