import 'package:waypoint/waypoint.dart';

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

/// The app's own routes: the shell and the gallery. Features bring their
/// own modules.
class AppModule extends NavModule {
  const AppModule();

  @override
  void register(NavRegistry routes) {
    routes
      ..add<ShellRoute>((context, _) => const AppShell())
      ..add<GalleryRoute>((context, _) => const GalleryScreen())
      ..add<DemoRoute>(
        (context, route) => DemoScreen(options: route.options),
        transitionFor: (context, route, _) => route.options.transition(context),
      )
      ..add<FluidShowcaseRoute>(
        (context, _) => const FluidShowcase(),
        transition: RouteTransitions.parallax(),
      )
      ..add<PresentationsRoute>(
        (context, _) => const PresentationsDemo(),
        transition: RouteTransitions.parallax(),
      )
      ..add<NavigationLogRoute>(
        (context, _) => const NavigationLogScreen(),
        transition: RouteTransitions.parallax(),
      )
      ..add<PagesApiRoute>(
        (context, _) => const PagesApiDemo(),
        transition: RouteTransitions.modal(),
      );
  }
}
