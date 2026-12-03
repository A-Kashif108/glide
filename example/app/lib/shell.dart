import 'package:feature_home/feature_home.dart';
import 'package:flutter/material.dart';
import 'package:waypoint/waypoint.dart';

import 'routes.dart';

/// The tab bar around the app's top-level sections. Each tab keeps its own
/// stack; pages pushed inside a tab stay under the tab bar.
class AppShell extends StatelessWidget {
  const AppShell({super.key});

  @override
  Widget build(BuildContext context) {
    return NavTabs(
      tabs: const [HomeRoute(), GalleryRoute()],
      transition: RouteTransitions.fadeThrough(
        fillColor: Theme.of(context).colorScheme.surface,
      ),
      builder: (context, tabs) => Scaffold(
        body: tabs.view,
        // The tab bar reacts too when a root page (like Profile) opens.
        bottomNavigationBar: NavigationBar(
          selectedIndex: tabs.index,
          onDestinationSelected: tabs.select,
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.home_rounded),
              label: 'Home',
            ),
            NavigationDestination(
              icon: Icon(Icons.auto_awesome_motion_rounded),
              label: 'Gallery',
            ),
          ],
        ).reactToTransitions(),
      ),
    );
  }
}
