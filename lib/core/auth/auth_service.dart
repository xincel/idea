import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AuthService {
  AuthService();

  static bool get isConfigured =>
      const String.fromEnvironment('SUPABASE_URL').isNotEmpty &&
      const String.fromEnvironment('SUPABASE_ANON_KEY').isNotEmpty;

  SupabaseClient? get _clientOrNull {
    if (!isConfigured) return null;
    try {
      return Supabase.instance.client;
    } catch (_) {
      return null;
    }
  }

  SupabaseClient get _client {
    final client = _clientOrNull;
    if (client == null) {
      throw StateError('supabase_not_initialized');
    }
    return client;
  }

  Stream<AuthState> get authStateChanges =>
      _clientOrNull?.auth.onAuthStateChange ?? const Stream<AuthState>.empty();

  User? get currentUser => _clientOrNull?.auth.currentUser;

  bool get isSignedIn => currentUser != null;

  bool get isEmailVerified => currentUser?.emailConfirmedAt != null;

  Future<void> signUpWithEmail({
    required String email,
    required String password,
  }) async {
    final redirectTo = kIsWeb ? Uri.base.origin : null;
    await _client.auth.signUp(
      email: email,
      password: password,
      emailRedirectTo: redirectTo,
    );
  }

  Future<void> signInWithEmail({
    required String email,
    required String password,
  }) async {
    await _client.auth.signInWithPassword(email: email, password: password);
  }

  Future<void> signOut() async {
    await _client.auth.signOut();
  }

  Future<void> refreshUser() async {
    await _client.auth.refreshSession();
  }

  /// Sends a password reset email (Supabase Auth). [redirectTo] required for deep links / web recovery.
  Future<void> resetPasswordForEmail({
    required String email,
    String? redirectTo,
  }) async {
    await _client.auth.resetPasswordForEmail(
      email.trim(),
      redirectTo: redirectTo,
    );
  }

  /// Changes password for the signed-in user.
  Future<void> updatePassword(String newPassword) async {
    await _client.auth.updateUser(UserAttributes(password: newPassword));
  }
}

