import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:waypoint_transitions/waypoint_transitions.dart';

/// The tab bar around the app's top-level sections. Each tab keeps its own
/// Navigator and stack.
class AppShell extends StatelessWidget {
  const AppShell({required this.shell, super.key});

  final StatefulNavigationShell shell;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: shell,
      // The tab bar reacts too when a root page (like Profile) opens.
      bottomNavigationBar: NavigationBar(
        selectedIndex: shell.currentIndex,
        onDestinationSelected: (index) =>
            shell.goBranch(index, initialLocation: index == shell.currentIndex),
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
