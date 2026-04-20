/// Distinguishes explicit user logout from session expiry so UI can show a hint.
class AuthSessionSignal {
  static bool _explicitLogout = false;

  static void markExplicitLogout() {
    _explicitLogout = true;
  }

  /// Call when session becomes null; returns true if user chose Logout (no expiry toast).
  static bool consumeExplicitLogout() {
    final v = _explicitLogout;
    _explicitLogout = false;
    return v;
  }
}
