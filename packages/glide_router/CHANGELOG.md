## 0.1.0

First release.

* Typed routes (`NavRoute<R>`) with typed results; modules (`NavModule`) register their screens, so features depend on contract packages, not on each other.
* `NavController`, `context.nav` (`push`, `pop`, `replace`, `popUntil`), `NavStack` per navigator.
* Tabs with a stack each (`addTabs`, `NavTabs`) and flows that return a result (`addFlow`, `NavFlow`).
* Guards at app, module and route level, re-checked when `refreshGuards` changes.
* Deep links (`RouteLink`) that build the stack behind them and open tabs; `openLink`, `linkTo`, `onUnknownLink`.
* Lazy modules: registered on first use, with `onEnter` / `onExit`.
* State restoration through the Router.
* `NavLink` and `Nav.prefetch`: build a page while the finger is down.
* `NavController(releaseCovered: true)`: pages deep in a stack let go of their widgets until they show again.
* Pages underneath never rebuild on navigation.
* `FakeNav` and `missingRoutes` for tests (`package:glide_router/testing.dart`).
