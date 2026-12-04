/// Contract for signing in: the session, and the route that signs in.
/// The app provides both; features use them without knowing how.
library;

import 'package:flutter/foundation.dart';
import 'package:glide_router/glide_router.dart';

/// Whether the user is signed in. Listenable, so guards can be re-checked
/// when it changes (`NavController(refreshGuards: session)`).
class Session extends ChangeNotifier {
  /// Starts signed in or out.
  Session({bool signedIn = true}) : _signedIn = signedIn;

  bool _signedIn;

  /// Whether the user is signed in.
  bool get signedIn => _signedIn;

  /// Signs in.
  void signIn() {
    if (_signedIn) return;
    _signedIn = true;
    notifyListeners();
  }

  /// Signs out.
  void signOut() {
    if (!_signedIn) return;
    _signedIn = false;
    notifyListeners();
  }
}

/// Asks the user to sign in. Returns whether they did.
class SignInRoute extends NavRoute<bool> {
  /// Opens the sign-in.
  const SignInRoute();
}

/// A guard for routes that need a signed-in user: when signed out, it asks
/// them to sign in and then lets the route open. On a re-check (the user
/// just signed out), it closes the route and asks them to sign in.
NavGuard requireSignIn(Session session) => (GuardRequest request) async {
  if (session.signedIn) return const GuardResult.allow();
  if (request.recheck) return const GuardResult.redirect(SignInRoute());
  final bool? signedIn = await request.nav.push(const SignInRoute());
  return signedIn == true
      ? const GuardResult.allow()
      : const GuardResult.block();
};
