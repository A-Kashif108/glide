import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

/// Routes the Android predictive back gesture to one transition route.
///
/// A single app-wide observer rather than one per route: the binding hands
/// the gesture to every observer that claims it, so per-route observers in
/// nested navigators would all animate at once. This picks the eligible
/// route in the deepest navigator and declines when there is none, so the
/// platform's normal back handling still runs.
class PredictiveBackArbiter with WidgetsBindingObserver {
  PredictiveBackArbiter._();

  /// The shared instance.
  static final PredictiveBackArbiter instance = PredictiveBackArbiter._();

  final Set<PredictiveBackClient> _clients = {};
  PredictiveBackClient? _active;

  /// Starts offering the gesture to [client].
  void register(PredictiveBackClient client) {
    if (_clients.isEmpty) WidgetsBinding.instance.addObserver(this);
    _clients.add(client);
  }

  /// Stops offering the gesture to [client].
  void unregister(PredictiveBackClient client) {
    _clients.remove(client);
    if (identical(_active, client)) _active = null;
    if (_clients.isEmpty) WidgetsBinding.instance.removeObserver(this);
  }

  @override
  bool handleStartBackGesture(PredictiveBackEvent backEvent) {
    PredictiveBackClient? best;
    int bestDepth = -1;
    for (final PredictiveBackClient client in _clients) {
      if (!client.acceptsPredictiveBack) continue;
      final int depth = client.navigatorDepth;
      if (depth > bestDepth) {
        best = client;
        bestDepth = depth;
      }
    }
    _active = best;
    if (best == null) return false;
    best.handleStartBackGesture(progress: 1 - backEvent.progress);
    return true;
  }

  @override
  void handleUpdateBackGestureProgress(PredictiveBackEvent backEvent) {
    _active?.handleUpdateBackGestureProgress(progress: 1 - backEvent.progress);
  }

  @override
  void handleCommitBackGesture() {
    _active?.handleCommitBackGesture();
    _active = null;
  }

  @override
  void handleCancelBackGesture() {
    _active?.handleCancelBackGesture();
    _active = null;
  }
}

/// A route that can be driven by the predictive back gesture.
abstract interface class PredictiveBackClient {
  /// Whether this route would take a back gesture right now.
  bool get acceptsPredictiveBack;

  /// Element depth of the route's navigator; deeper navigators win.
  int get navigatorDepth;

  /// See [PredictiveBackRoute.handleStartBackGesture].
  void handleStartBackGesture({double progress});

  /// See [PredictiveBackRoute.handleUpdateBackGestureProgress].
  void handleUpdateBackGestureProgress({required double progress});

  /// See [PredictiveBackRoute.handleCommitBackGesture].
  void handleCommitBackGesture();

  /// See [PredictiveBackRoute.handleCancelBackGesture].
  void handleCancelBackGesture();
}
