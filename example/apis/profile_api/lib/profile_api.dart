/// Contract for the profile feature: the routes other features open.
///
/// Kept tiny on purpose. Depending on it costs nothing, and the feature
/// behind it can change freely.
library;

import 'package:waypoint/waypoint.dart';

/// The signed-in user's profile.
class ProfileRoute extends NavRoute<void> {
  /// Opens the profile.
  const ProfileRoute();
}

/// The profile editor. Returns whether the user saved.
class EditProfileRoute extends NavRoute<bool> {
  /// Opens the editor.
  const EditProfileRoute();
}

/// Every route in this contract, for checking that an app registers them.
const List<Type> profileRoutes = [ProfileRoute, EditProfileRoute];
