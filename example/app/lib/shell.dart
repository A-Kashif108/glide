import 'package:flutter/material.dart';
import 'package:glide_router/glide_router.dart';

/// The tab bar around the app's top-level sections ([NavTabs], declared
/// with `addTabs` in routes.dart). Each tab keeps its own stack; pages
/// pushed inside a tab stay under the tab bar.
class AppShell extends StatelessWidget {
  const AppShell({required this.tabs, super.key});

  final NavTabsState tabs;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: tabs.view,
      // The tab bar reacts too when a root page (like Profile) opens.
      bottomNavigationBar: NavigationBar(
        selectedIndex: tabs.index,
        onDestinationSelected: tabs.select,
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_rounded), label: 'Home'),
          NavigationDestination(
            icon: Icon(Icons.auto_awesome_motion_rounded),
            label: 'Gallery',
          ),
        ],
      ).reactToTransitions(),
    );
  }
}
