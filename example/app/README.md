# example_app

App shell for testing waypoint across feature modules.

```
example/
  app/                 # shell: depends on waypoint + every feature
  features/home/       # depends only on waypoint
  features/profile/    # depends only on waypoint
```

Features must never import each other. Cross-feature navigation has to go through waypoint, which is the thing this example exists to prove.

Run it with `flutter run` from this directory.
