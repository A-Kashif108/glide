# example_app

App shell for testing waypoint across feature modules.

```
example/
  app/                  # shell: tabs, the gallery, the app's NavController; depends on everything
  apis/profile_api/     # contract: ProfileRoute, EditProfileRoute (routes only)
  apis/payments_api/    # contract: SendMoneyFlow, Payment
  features/home/        # HomeModule; opens profile and payments through their contracts
  features/profile/     # ProfileModule; builds profile_api's routes
  features/payments/    # PaymentsModule; the send-money flow
  go_router_app/        # waypoint_transitions inside a go_router app, no waypoint router
```

Features never import each other, only contract packages. `lib/main.dart` (`createNav`) is the one place that lists every module.

- **Tabs.** `ShellRoute` is a `NavTabs` with a stack per tab (Home, Gallery), switched with a fade-through. Back at the Gallery tab's root returns to Home before leaving the app.
- **Profile** opens above the tabs as a blob grown from the tapped Home tile: Home pushes `ProfileRoute` with `origin:` (the tile's rect), and `ProfileModule` chooses the transition. Home's elements and the tab bar react; Profile's content rises in.
- **Edit profile** is a stacked sheet (`EditProfileRoute`, a route that returns `bool`); **Sign out** is a dialog route private to the profile feature.
- **Send money** is a flow from another feature: three steps on their own stack, closing as a whole with a `Payment`.
- **The Gallery tab** has every transition (as typed routes or `Navigator.push`), the Fluid showcase, presentations, the navigation log, and a Pages API demo.

Run it with `flutter run` from this directory. Two self-driving entry points for devices that can't be scripted from outside (iOS 27): `lib/benchmark_main.dart`, the frame benchmark (see `docs/benchmarks/`), and `lib/device_check_main.dart`, which taps and swipes through profile, the sheet, the send-money flow and the tabs and writes PASS/FAIL lines to `check.log`.
