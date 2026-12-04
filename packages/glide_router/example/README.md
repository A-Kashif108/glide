# glide_router example

```dart
import 'package:flutter/material.dart';
import 'package:glide_router/glide_router.dart';

// Routes are classes; a feature's contract package holds the ones others open.
class HomeRoute extends NavRoute<void> {
  const HomeRoute();
}

class ProfileRoute extends NavRoute<bool> {
  const ProfileRoute(this.userId);
  final String userId;
}

// A feature registers its screens.
class ProfileModule extends NavModule {
  const ProfileModule();

  @override
  void register(NavRegistry routes) => routes
    ..add<HomeRoute>((context, _) => const HomeScreen())
    ..add<ProfileRoute>(
      (context, route) => ProfileScreen(userId: route.userId),
      link: RouteLink('/profile/:id', decode: (args) => ProfileRoute(args['id'])),
    );
}

final NavController nav = NavController(
  modules: const [ProfileModule()],
  initial: const HomeRoute(),
);

void main() => runApp(MaterialApp.router(routerConfig: nav.routerConfig));

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    body: Center(
      // Builds the profile page while the finger is down; opens it on tap.
      child: NavLink<bool>(
        route: const ProfileRoute('42'),
        onResult: (followed) => debugPrint('followed: $followed'),
        child: const Padding(
          padding: EdgeInsets.all(24),
          child: Text('Open profile'),
        ),
      ),
    ),
  );
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({required this.userId, super.key});
  final String userId;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text('User $userId')),
    body: Center(
      child: FilledButton(
        onPressed: () => context.nav.pop(true), // the push's typed result
        child: const Text('Follow'),
      ),
    ),
  );
}
```

A full multi-module app (tabs, flows, guards, deep links, lazy modules, restoration): [example/app](https://github.com/A-Kashif108/glide/tree/main/example/app).
