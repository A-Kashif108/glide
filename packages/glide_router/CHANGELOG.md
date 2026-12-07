## 0.4.0

**Behaviour change:** switching tabs now passes the guards of the tab's root route.

* `NavTabsState.select(i)` (tab bar taps, swipes, back to the first tab, code) runs the tab root's app, module and route guards first, and returns `Future<bool>`: whether it switched. Blocked, nothing changes (a swipe container should settle back); redirected, the redirect target opens and the tab stays. Synchronous guards still switch in the same frame; a newer select wins over one still waiting.
* A link that selects a tab (names its root) passes that tab root's guards before changing anything: blocked, the link does nothing; redirected, it clears back to the tabs and opens the redirect target. For a lock screen: nothing lands beneath it.

## 0.3.0

**Breaking** for code that implements `Nav`: one new member.

* `Nav.resetTo(route)`: makes a typed route the app's only route, from anywhere (a tab, a flow, a sheet), like go_router's `go` without a link. The root ends up as exactly `[route]`; everything else closes with null results; guards run, and a redirect becomes the only route instead; a route with tabs becomes their host.
* `FakeNav.resetTo` records `resets`.

## 0.2.0

**Breaking** for code that implements `Nav` (such as a facade over another router): `Nav` has three new members.

* `Nav.resolveLink(uri)`: the routes a link names, without opening them; null when nothing takes it.
* `Nav.pushLink(uri, replace:)`: push (or replace with) the route a link names, onto what is open, with its guards; null when nothing takes it (no `onUnknownLink` fallback).
* `Nav.openLink(uri)` is now on `Nav` (it was on `NavController` only).
* `LinkOpened.pushed` tells pushed links from opened ones.
* Custom tab containers: `NavTabsState.viewOf(i)` (a tab's navigator, without the built-in switch transition), `stackOf(i)`, `setOnScreen(indices)` (tickers run in visible neighbours, which stay covered), and `select(i, animate: false)`.
* Hidden tabs are covered with `RouteCovered`, so back and predictive back never reach them even while their tickers run.
* Fixed: disposing tabs whose switch transition never ran threw an assertion.
* `FakeNav` resolves links through `linkResolver`, and records `pushedLinks` and `openedLinks`.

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
