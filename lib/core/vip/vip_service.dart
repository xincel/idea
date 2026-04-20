import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:travel_budget_app/core/app_language.dart';

/// VIP entitlement and profile helpers (Supabase `profiles` + activation RPC).
class VipService {
  VipService(this._client);

  final SupabaseClient _client;

  static const activationHelpKey = 'activation_help';

  /// Ensures a `profiles` row exists (for accounts created before the trigger).
  Future<void> ensureProfileRow() async {
    final uid = _client.auth.currentUser?.id;
    if (uid == null) return;
    final existing = await _client
        .from('profiles')
        .select('user_id')
        .eq('user_id', uid)
        .maybeSingle();
    if (existing != null) return;
    await _client.from('profiles').insert({'user_id': uid});
  }

  Future<DateTime?> fetchVipUntil() async {
    final uid = _client.auth.currentUser?.id;
    if (uid == null) return null;
    await ensureProfileRow();
    final row = await _client
        .from('profiles')
        .select('vip_until')
        .eq('user_id', uid)
        .maybeSingle();
    final raw = row?['vip_until'];
    if (raw == null) return null;
    return DateTime.tryParse(raw.toString())?.toUtc();
  }

  Future<bool> isVipActive() async {
    final until = await fetchVipUntil();
    if (until == null) return false;
    return until.isAfter(DateTime.now().toUtc());
  }

  Future<String?> fetchDisplayName() async {
    final uid = _client.auth.currentUser?.id;
    if (uid == null) return null;
    await ensureProfileRow();
    final row = await _client
        .from('profiles')
        .select('display_name')
        .eq('user_id', uid)
        .maybeSingle();
    final n = row?['display_name'] as String?;
    if (n == null || n.trim().isEmpty) return null;
    return n.trim();
  }

  Future<void> updateDisplayName(String name) async {
    await _client.rpc('update_my_display_name', params: {'p_display_name': name});
  }

  /// Display names for user IDs that share at least one trip with the current user.
  /// Requires Supabase RPC `display_names_for_trip_mates` (see `store/migrations/`).
  Future<Map<String, String>> fetchDisplayNamesForUserIds(
    List<String> userIds,
  ) async {
    final unique = userIds
        .map((id) => id.trim())
        .where((id) => id.isNotEmpty)
        .toSet()
        .toList();
    if (unique.isEmpty) return {};
    if (_client.auth.currentUser == null) return {};
    try {
      final raw = await _client.rpc(
        'display_names_for_trip_mates',
        params: {'p_user_ids': unique},
      );
      if (raw is! List) return {};
      final out = <String, String>{};
      for (final row in raw) {
        if (row is Map) {
          final id = row['user_id']?.toString();
          final name = row['display_name']?.toString().trim();
          if (id != null &&
              id.isNotEmpty &&
              name != null &&
              name.isNotEmpty) {
            out[id] = name;
          }
        }
      }
      return out;
    } catch (_) {
      return {};
    }
  }

  Future<void> redeemActivationCode(String code) async {
    await _client.rpc('redeem_activation_code', params: {'p_code': code});
  }

  /// Locale tag must match `app_public_copy.locale_tag` (en, zh_Hans, zh_Hant, ja).
  Future<String?> fetchActivationHelpBody(String localeTag) async {
    var row = await _client
        .from('app_public_copy')
        .select('body')
        .eq('key', activationHelpKey)
        .eq('locale_tag', localeTag)
        .maybeSingle();
    String? body = row?['body'] as String?;
    if (body != null && body.trim().isNotEmpty) return body.trim();

    if (localeTag != 'en') {
      row = await _client
          .from('app_public_copy')
          .select('body')
          .eq('key', activationHelpKey)
          .eq('locale_tag', 'en')
          .maybeSingle();
      body = row?['body'] as String?;
      if (body != null && body.trim().isNotEmpty) return body.trim();
    }
    return null;
  }

  static String localeTagForAppLanguage(AppLanguage lang) {
    return lang.toPrefsValue();
  }
}
