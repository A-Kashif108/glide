# glide

A Flutter navigation package aimed at three goals:

1. **Multi-module navigation** across feature packages.
2. **Performance.**
3. **Animating navigation in every way possible:** presets, custom transitions, gesture-driven and predictive back.

Status: pre-alpha. Design and roadmap are in [`docs/IDEATION.md`](docs/IDEATION.md). Milestone 1 (animation engine, presentations, observability) and milestone 2 (typed multi-module router) are done; milestone 3 is guards, deep links and lazy modules.

## Repository layout

This is a [pub workspace](https://dart.dev/tools/pub/workspaces) driven by [melos](https://melos.invertase.dev).

```
packages/
  glide_transitions/  # animation engine; works with any Navigator, incl. go_router (milestone 1)
  glide_router/          # typed multi-module router, builds on glide_transitions
example/
  app/                   # app shell: wires the features together (glide_router)
  apis/                  # contract packages: routes only (profile_api, payments_api)
  features/              # feature modules: home, profile, payments
  go_router_app/         # glide_transitions inside a go_router app
docs/
  IDEATION.md            # decisions, proposals, open questions, roadmap
```

Dependencies only point down: `glide_router` depends on `glide_transitions`, never the reverse. Features never depend on each other, only on contract packages.

## Getting started

Requires Flutter 3.35+ (Dart 3.9+).

```sh
dart pub global activate melos 7.8.2   # once per machine; melos shells out to the global binary
flutter pub get                        # resolves the whole workspace; one lockfile at the root
melos run check                        # format check + analyze + test (what CI runs)
```

Other scripts: `melos run analyze | format | test`. Run `melos list` to see every member.

To add a workspace member, create it, add `resolution: workspace` to its pubspec, list it under `workspace:` in the root `pubspec.yaml`, and point its `analysis_options.yaml` at the root one.

## License

MIT. See [LICENSE](LICENSE).
