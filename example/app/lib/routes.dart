import 'package:feature_home/feature_home.dart';
import 'package:flutter/material.dart';
import 'package:glide_router/glide_router.dart';
import 'package:session_api/session_api.dart';

import 'gallery/demo_options.dart';
import 'gallery/demo_screen.dart';
import 'gallery/gallery_screen.dart';
import 'gallery/pages_api_demo.dart';
import 'gallery/presentations_demo.dart';
import 'log/navigation_log_screen.dart';
import 'shell.dart';
import 'showcase/fluid_showcase.dart';

/// The app's root: tabs for Home and the gallery.
class ShellRoute extends NavRoute<void> {
  const ShellRoute();
}

/// The gallery tab's root.
class GalleryRoute extends NavRoute<void> {
  const GalleryRoute();
}

/// One gallery demo page.
class DemoRoute extends NavRoute<void> {
  const DemoRoute(this.options);
  final DemoOptions options;
}

class FluidShowcaseRoute extends NavRoute<void> {
  const FluidShowcaseRoute();
}

class PresentationsRoute extends NavRoute<void> {
  const PresentationsRoute();
}

class NavigationLogRoute extends NavRoute<void> {
  const NavigationLogRoute();
}

class PagesApiRoute extends NavRoute<void> {
  const PagesApiRoute();
}

/// The app's own routes: the shell, the gallery and signing in. Features
/// bring their own modules.
///
/// Links (`glide://example/...` on the phones):
/// `/home`, `/gallery`, `/gallery/demo?preset=zoom`, `/gallery/fluid`,
/// `/gallery/presentations`, `/gallery/log`, and the features' `/profile`,
/// `/profile/edit` and `/send`.
class AppModule extends NavModule {
  const AppModule(this.session);

  final Session session;

  @override
  void register(NavRegistry routes) {
    RouteLink<T> inGallery<T extends NavRoute<Object?>>(String path, T route) =>
        RouteLink<T>(
          '/gallery/$path',
          decode: (_) => route,
          parent: (_) => const GalleryRoute(),
        );

    routes
      // Tabs declared here, so a link can open a tab before the shell's
      // screen exists.
      ..addTabs<ShellRoute>(
        tabs: (_) => const [HomeRoute(), GalleryRoute()],
        builder: (context, route, tabs) => AppShell(tabs: tabs),
      )
      ..add<GalleryRoute>(
        (context, _) => const GalleryScreen(),
        link: RouteLink('/gallery', decode: (_) => const GalleryRoute()),
      )
      ..add<DemoRoute>(
        (context, route) => DemoScreen(options: route.options),
        transitionFor: (context, route, _) => route.options.transition(context),
        link: RouteLink(
          '/gallery/demo',
          decode: (args) => DemoRoute(DemoOptions.fromQuery(args.query)),
          encode: (route) => route.options.toQuery(),
          parent: (_) => const GalleryRoute(),
        ),
      )
      ..add<FluidShowcaseRoute>(
        (context, _) => const FluidShowcase(),
        transition: RouteTransitions.parallax(),
        link: inGallery('fluid', const FluidShowcaseRoute()),
      )
      ..add<PresentationsRoute>(
        (context, _) => const PresentationsDemo(),
        transition: RouteTransitions.parallax(),
        link: inGallery('presentations', const PresentationsRoute()),
      )
      ..add<NavigationLogRoute>(
        (context, _) => const NavigationLogScreen(),
        transition: RouteTransitions.parallax(),
        link: inGallery('log', const NavigationLogRoute()),
      )
      ..add<SignInRoute>(
        (context, _) => _SignIn(session: session),
        presentation: const SheetPresentation(),
      )
      ..add<PagesApiRoute>(
        (context, _) => const PagesApiDemo(),
        transition: RouteTransitions.modal(),
      );
  }
}

class _SignIn extends StatelessWidget {
  const _SignIn({required this.session});

  final Session session;

  @override
  Widget build(BuildContext context) => Material(
    type: MaterialType.transparency,
    child: Padding(
      padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 16,
        children: [
          Text('Sign in', style: Theme.of(context).textTheme.titleLarge),
          const Text('Your profile needs you to be signed in.'),
          FilledButton(
            onPressed: () {
              session.signIn();
              context.nav.pop(true);
            },
            child: const Text('Sign in as Ada'),
          ),
          TextButton(
            onPressed: () => context.nav.pop(false),
            child: const Text('Not now'),
          ),
        ],
      ),
    ),
  );
}
