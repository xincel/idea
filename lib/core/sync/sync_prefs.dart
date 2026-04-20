import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

class SyncPrefs {
  static String _lastSyncKey(String userId) => 'sync_last_at_millis_$userId';
  static String _lastCloudSuccessWallKey(String userId) =>
      'sync_last_cloud_success_wall_millis_$userId';
  static String _pullCursorKey(String userId) => 'sync_pull_cursor_millis_$userId';
  static String _pullMembersKey(String userId) => 'sync_pull_member_ids_$userId';
  static String _pullIncrementalStreakKey(String userId) =>
      'sync_pull_incremental_streak_$userId';
  static String _pendingJoinedTripsKey(String userId) =>
      'sync_pending_joined_trip_sync_ids_$userId';

  /// After this many successful **incremental** pulls (no full baseline), the next pull
  /// forces a full snapshot for all member trips to guard edge cases (clock skew, rare misses).
  static const int incrementalPullsBeforePeriodicFull = 25;

  /// High-water mark for incremental push. Default -1 so rows with
  /// `updated_at_millis == 0` still match `> lastSync` on first sync.
  static Future<int> loadLastSyncAtMillis(String userId) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_lastSyncKey(userId)) ?? -1;
  }

  static Future<void> saveLastSyncAtMillis(String userId, int value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_lastSyncKey(userId), value);
  }

  /// Wall-clock time of last **successful** [SupabaseSyncService.runOnce] (for UI only).
  static Future<void> saveLastCloudSyncSuccessWallMillis(String userId) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(
      _lastCloudSuccessWallKey(userId),
      DateTime.now().millisecondsSinceEpoch,
    );
  }

  static Future<int?> loadLastCloudSyncSuccessWallMillis(String userId) async {
    final prefs = await SharedPreferences.getInstance();
    final v = prefs.getInt(_lastCloudSuccessWallKey(userId));
    return v;
  }

  /// Remote pull cursor: max `updated_at_millis` applied from server. `-1` means
  /// the next pull should fetch a full snapshot for all member trips (integrity baseline).
  static Future<int> loadPullCursorMillis(String userId) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_pullCursorKey(userId)) ?? -1;
  }

  static Future<void> savePullCursorMillis(String userId, int value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_pullCursorKey(userId), value);
  }

  /// Last seen `trip_sync_id` set from [trip_memberships] (sorted JSON list) so we
  /// can run a **full** pull for newly joined trips whose rows may be older than [pullCursor].
  static Future<List<String>> loadPullMemberSnapshot(String userId) async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_pullMembersKey(userId));
    if (raw == null || raw.isEmpty) return const [];
    try {
      final decoded = jsonDecode(raw);
      if (decoded is! List) return const [];
      return decoded.map((e) => '$e').where((s) => s.isNotEmpty).toList();
    } catch (_) {
      return const [];
    }
  }

  static Future<void> savePullMemberSnapshot(String userId, List<String> tripSyncIds) async {
    final prefs = await SharedPreferences.getInstance();
    final sorted = [...tripSyncIds]..sort();
    await prefs.setString(_pullMembersKey(userId), jsonEncode(sorted));
  }

  /// Consecutive incremental-only pulls since the last full baseline; drives periodic full pull.
  static Future<int> loadPullIncrementalStreak(String userId) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_pullIncrementalStreakKey(userId)) ?? 0;
  }

  static Future<void> savePullIncrementalStreak(String userId, int value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_pullIncrementalStreakKey(userId), value);
  }

  static Future<void> clearForUser(String userId) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_lastSyncKey(userId));
    await prefs.remove(_pullCursorKey(userId));
    await prefs.remove(_pullMembersKey(userId));
    await prefs.remove(_pullIncrementalStreakKey(userId));
    await prefs.remove(_pendingJoinedTripsKey(userId));
    await prefs.remove(_lastCloudSuccessWallKey(userId));
  }

  /// After accepting an invite, the next pull that **inserts** this trip locally
  /// should mark it as joined-via-invite (trip_source = 2).
  static Future<void> addPendingJoinedTripSyncId(
    String userId,
    String tripSyncId,
  ) async {
    if (tripSyncId.isEmpty) return;
    final prefs = await SharedPreferences.getInstance();
    final set = await loadPendingJoinedTripSyncIds(userId);
    set.add(tripSyncId);
    await prefs.setString(
      _pendingJoinedTripsKey(userId),
      jsonEncode(set.toList()..sort()),
    );
  }

  static Future<Set<String>> loadPendingJoinedTripSyncIds(String userId) async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_pendingJoinedTripsKey(userId));
    if (raw == null || raw.isEmpty) return {};
    try {
      final decoded = jsonDecode(raw);
      if (decoded is! List) return {};
      return decoded.map((e) => '$e').where((s) => s.isNotEmpty).toSet();
    } catch (_) {
      return {};
    }
  }

  /// Returns true if [tripSyncId] was pending; clears that id from the set.
  static Future<bool> consumePendingJoinedTripSyncId(
    String userId,
    String tripSyncId,
  ) async {
    final set = await loadPendingJoinedTripSyncIds(userId);
    if (!set.remove(tripSyncId)) return false;
    final prefs = await SharedPreferences.getInstance();
    if (set.isEmpty) {
      await prefs.remove(_pendingJoinedTripsKey(userId));
    } else {
      await prefs.setString(
        _pendingJoinedTripsKey(userId),
        jsonEncode(set.toList()..sort()),
      );
    }
    return true;
  }
}
