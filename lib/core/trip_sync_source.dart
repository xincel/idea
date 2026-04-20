/// Local trip classification. Stored in [Trips.tripSource] (Drift).
abstract final class TripSyncSource {
  /// Created on this device (or promoted from guest): syncs and can be shared.
  static const int cloud = 0;

  /// Restored from a backup JSON file: still syncs and can be shared like [cloud].
  static const int imported = 1;

  /// First appeared after accepting someone else's invite (协作行程).
  static const int joinedViaInvite = 2;
}
