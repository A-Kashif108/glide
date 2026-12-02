# example_app

App shell for testing waypoint across feature modules.

```
example/
  app/                 # shell: router, tab bar, transitions; depends on everything
  features/home/       # depends on waypoint packages only
  features/profile/    # depends on waypoint packages only
```

Features never import each other. The shell wires them together in `lib/router.dart`, the same shape as a typical multi-module app:

- A bottom tab bar (`StatefulShellRoute`), where each tab has its own Navigator.
- Profile opens on the root Navigator, above the tabs, as a blob grown from the Home tile that was tapped. `feature_home` hands up only that tile's screen rect; it knows nothing about `feature_profile`.
- Home's elements (inside the Home tab's Navigator) and the tab bar react to the covering page. Profile's content rises in. Both reverse on back.

The Gallery tab has every transition, the Fluid showcase, and a Pages API demo.

Run it with `flutter run` from this directory.
