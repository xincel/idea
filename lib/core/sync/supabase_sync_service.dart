import 'dart:async';

import 'package:drift/drift.dart' as drift;
import 'package:flutter/foundation.dart' show debugPrint, kIsWeb;
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:travel_budget_app/core/database/database_lock.dart';
import 'package:travel_budget_app/core/sync/sync_prefs.dart';
import 'package:travel_budget_app/core/trip_sync_source.dart';
import 'package:travel_budget_app/data/drift/database.dart';
import 'package:travel_budget_app/domain/split_calculator.dart';
import 'package:uuid/uuid.dart';

class SupabaseSyncService {
  SupabaseSyncService(this._db);

  final AppDatabase _db;
  bool _running = false;
  bool _disposed = false;
  Timer? _debounceTimer;

  /// Spacing for the app’s foreground [Timer.periodic] sync (see [TravelBudgetApp]).
  ///
  /// **Push** is incremental (`updated_at_millis` vs stored watermark). **Pull** today
  /// still loads all `trips` / `persons` / `expenses` rows for the user’s member trips
  /// each run — keep this interval moderate; edits also trigger [scheduleSoon] (~2s).
  static const Duration foregroundPeriodicInterval = Duration(seconds: 60);

  static bool get isConfigured =>
      const String.fromEnvironment('SUPABASE_URL').isNotEmpty &&
      const String.fromEnvironment('SUPABASE_ANON_KEY').isNotEmpty;

  /// Returns `true` only after a full push/pull cycle and watermark save.
  /// Skips and failures return `false` (see debug logs).
  Future<bool> runOnce() async {
    if (!isConfigured) {
      debugPrint('[sync] skipped: SUPABASE_URL or SUPABASE_ANON_KEY missing');
      return false;
    }
    if (_running) {
      debugPrint('[sync] skipped: already running');
      return false;
    }
    _running = true;
    try {
      debugPrint('[sync] runOnce start');
      final user = _client.auth.currentUser;
      if (user == null) {
        debugPrint('[sync] skipped: user not signed in');
        return false;
      }
      if (user.emailConfirmedAt == null) {
        debugPrint('[sync] skipped: email not verified');
        return false;
      }
      await databaseMutationLock.synchronized(() async {
        if (kIsWeb) {
          // Let the WASM worker finish any pending stream/update work before sync queries.
          await Future<void>.delayed(Duration.zero);
        }
        if (_disposed) return;
        await _ensureSyncIds();
        debugPrint('[sync] ensured sync ids');
        if (_disposed) return;
        await _pushLocalToRemote(user.id);
        debugPrint('[sync] pushed local changes');
        if (_disposed) return;
        await _pullRemoteToLocal(user.id);
        debugPrint('[sync] pulled remote changes');
        if (_disposed) return;
        // Must match entity timestamps, not wall clock — otherwise next run only
        // pushes "newer" rows and can send expenses before persons (FK 23503).
        await SyncPrefs.saveLastSyncAtMillis(
          user.id,
          await _cloudDatasetMaxUpdatedAtMillis(),
        );
        await SyncPrefs.saveLastCloudSyncSuccessWallMillis(user.id);
      });
      debugPrint('[sync] runOnce success');
      return true;
    } catch (e, st) {
      debugPrint('[sync] runOnce failed: $e');
      debugPrint('$st');
      return false;
    } finally {
      _running = false;
    }
  }

  void scheduleSoon({Duration delay = const Duration(seconds: 2)}) {
    if (!isConfigured) return;
    final user = _client.auth.currentUser;
    if (user == null || user.emailConfirmedAt == null) {
      return;
    }
    _debounceTimer?.cancel();
    _debounceTimer = Timer(delay, () {
      runOnce();
    });
  }

  void dispose() {
    _disposed = true;
    _debounceTimer?.cancel();
  }

  SupabaseClient get _client => Supabase.instance.client;

  Future<void> _ensureSyncIds() async {
    final uuid = const Uuid();
    // Single transaction: stable on Drift remote/WASM (one worker session per commit).
    await _db.transaction(() async {
      final trips = await (_db.select(_db.trips)).get();
      for (final t in trips) {
        if (t.syncId != null && t.syncId!.isNotEmpty) continue;
        await (_db.update(_db.trips)..where((x) => x.id.equals(t.id))).write(
          TripsCompanion(syncId: drift.Value(uuid.v4())),
        );
      }
      final persons = await (_db.select(_db.persons)).get();
      for (final p in persons) {
        if (p.syncId != null && p.syncId!.isNotEmpty) continue;
        await (_db.update(_db.persons)..where((x) => x.id.equals(p.id))).write(
          PersonsCompanion(syncId: drift.Value(uuid.v4())),
        );
      }
      final expenses = await (_db.select(_db.expenses)).get();
      for (final e in expenses) {
        if (e.syncId != null && e.syncId!.isNotEmpty) continue;
        await (_db.update(_db.expenses)..where((x) => x.id.equals(e.id))).write(
          ExpensesCompanion(syncId: drift.Value(uuid.v4())),
        );
      }
      final planDays = await (_db.select(_db.tripPlanDays)).get();
      for (final d in planDays) {
        if (d.syncId != null && d.syncId!.isNotEmpty) continue;
        await (_db.update(
          _db.tripPlanDays,
        )..where((x) => x.id.equals(d.id))).write(
          TripPlanDaysCompanion(syncId: drift.Value(uuid.v4())),
        );
      }
      final planSettings = await (_db.select(_db.tripPlanSettings)).get();
      for (final s in planSettings) {
        if (s.syncId != null && s.syncId!.isNotEmpty) continue;
        await (_db.update(
          _db.tripPlanSettings,
        )..where((x) => x.id.equals(s.id))).write(
          TripPlanSettingsCompanion(syncId: drift.Value(uuid.v4())),
        );
      }
    });
  }

  Future<void> _pushLocalToRemote(String userId) async {
    var lastSync = await SyncPrefs.loadLastSyncAtMillis(userId);
    final localMaxUpdated = await _cloudDatasetMaxUpdatedAtMillis();
    if (lastSync > localMaxUpdated) {
      lastSync = -1;
      await SyncPrefs.saveLastSyncAtMillis(userId, -1);
      debugPrint('[sync] reset inflated lastSync (was > local max updated)');
    }
    final pushedTripSyncIds = <String>{};
    final trips = await (_db.select(
      _db.trips,
    )..where((t) => t.updatedAtMillis.isBiggerThanValue(lastSync)))
        .get();
    for (final t in trips) {
      if (t.syncId == null || t.syncId!.isEmpty) continue;
      await _client.rpc<void>(
        'sync_upsert_trip',
        params: {
          'p_sync_id': t.syncId!,
          'p_client_uuid': t.clientUuid,
          'p_name': t.name,
          'p_start_date_millis': t.startDateMillis,
          'p_end_date_millis': t.endDateMillis,
          'p_currency': t.currency,
          'p_total_budget_minor': t.totalBudgetMinor,
          'p_updated_at_millis': t.updatedAtMillis,
          'p_deleted_at_millis': t.deletedAtMillis,
          'p_plan_outbound_travel_mode': t.planOutboundTravelMode,
          'p_plan_return_travel_mode': t.planReturnTravelMode,
          'p_plan_outbound_at_millis': t.planOutboundAtMillis,
          'p_plan_return_at_millis': t.planReturnAtMillis,
        },
      );
      pushedTripSyncIds.add(t.syncId!);
      // Owner row is inserted inside sync_upsert_trip (SECURITY DEFINER) — avoids
      // trip_memberships RLS on first sync and matches server state.
    }

    final memberTripSyncIds = await _loadMemberTripSyncIds(userId);
    final allowedTripSyncIds = {...memberTripSyncIds, ...pushedTripSyncIds};

    final personsChanged = await (_db.select(
      _db.persons,
    )..where((p) => p.updatedAtMillis.isBiggerThanValue(lastSync))).get();
    final expensesToPush = await (_db.select(
      _db.expenses,
    )..where((e) => e.updatedAtMillis.isBiggerThanValue(lastSync))).get();

    final payerIdsForExpenses = <int>{};
    final tripLocalIdsForFullPersonPush = <int>{};
    for (final e in expensesToPush) {
      final trip = await (_db.select(
        _db.trips,
      )..where((t) => t.id.equals(e.tripId))).getSingle();
      if (trip.syncId == null || !allowedTripSyncIds.contains(trip.syncId)) {
        continue;
      }
      payerIdsForExpenses.add(e.payerPersonId);
      tripLocalIdsForFullPersonPush.add(trip.id);
    }

    final personsToUpsert = <Person>[];
    final seenPersonIds = <int>{};
    void considerPerson(Person p, Trip trip) {
      if (trip.syncId == null ||
          trip.syncId!.isEmpty ||
          !allowedTripSyncIds.contains(trip.syncId)) {
        return;
      }
      if (p.syncId == null || p.syncId!.isEmpty) return;
      if (seenPersonIds.add(p.id)) personsToUpsert.add(p);
    }

    for (final p in personsChanged) {
      final trip = await (_db.select(
        _db.trips,
      )..where((t) => t.id.equals(p.tripId))).getSingle();
      considerPerson(p, trip);
    }
    for (final payerId in payerIdsForExpenses) {
      final p = await (_db.select(
        _db.persons,
      )..where((x) => x.id.equals(payerId))).getSingleOrNull();
      if (p == null) continue;
      final trip = await (_db.select(
        _db.trips,
      )..where((t) => t.id.equals(p.tripId))).getSingle();
      considerPerson(p, trip);
    }
    for (final tripLocalId in tripLocalIdsForFullPersonPush) {
      final trip = await (_db.select(
        _db.trips,
      )..where((t) => t.id.equals(tripLocalId))).getSingle();
      final roster = await (_db.select(
        _db.persons,
      )..where((p) => p.tripId.equals(tripLocalId))).get();
      for (final p in roster) {
        considerPerson(p, trip);
      }
    }

    for (final p in personsToUpsert) {
      final trip = await (_db.select(
        _db.trips,
      )..where((t) => t.id.equals(p.tripId))).getSingle();
      await _client.from('persons').upsert({
        'sync_id': p.syncId,
        'trip_sync_id': trip.syncId,
        'name': p.name,
        'color_argb': p.colorArgb,
        'sort_order': p.sortOrder,
        'updated_at_millis': p.updatedAtMillis,
        'deleted_at_millis': p.deletedAtMillis,
      }, onConflict: 'sync_id');
    }

    final editorId = _client.auth.currentUser?.id;
    for (final e in expensesToPush) {
      final trip = await (_db.select(
        _db.trips,
      )..where((t) => t.id.equals(e.tripId))).getSingle();
      if (trip.syncId == null || !allowedTripSyncIds.contains(trip.syncId)) {
        continue;
      }
      final payer = await (_db.select(
        _db.persons,
      )..where((p) => p.id.equals(e.payerPersonId))).getSingle();
      final selectedSyncIds = await _selectedSyncIdsFromExpense(e);
      await _client.from('expenses').upsert({
        'sync_id': e.syncId,
        'trip_sync_id': trip.syncId,
        'client_uuid': e.clientUuid,
        'title': e.title,
        'category': e.category,
        'amount_minor': e.amountMinor,
        'day_index': e.dayIndex,
        'payer_person_sync_id': payer.syncId,
        'split_type': e.splitType,
        'selected_person_sync_ids': selectedSyncIds,
        'created_at_millis': e.createdAtMillis,
        'updated_at_millis': e.updatedAtMillis,
        'deleted_at_millis': e.deletedAtMillis,
        'updated_by_user_id': editorId,
      }, onConflict: 'sync_id');
    }

    final planDaysPush = await (_db.select(
      _db.tripPlanDays,
    )..where((d) => d.updatedAtMillis.isBiggerThanValue(lastSync))).get();
    for (final d in planDaysPush) {
      final trip = await (_db.select(
        _db.trips,
      )..where((t) => t.id.equals(d.tripId))).getSingleOrNull();
      if (trip == null ||
          trip.syncId == null ||
          !allowedTripSyncIds.contains(trip.syncId)) {
        continue;
      }
      if (d.syncId == null || d.syncId!.isEmpty) continue;
      await _client.from('trip_plan_days').upsert({
        'sync_id': d.syncId,
        'trip_sync_id': trip.syncId,
        'client_uuid': d.clientUuid,
        'day_index': d.dayIndex,
        'plan_text': d.planText,
        'travel_mode': d.travelMode,
        'updated_at_millis': d.updatedAtMillis,
        'deleted_at_millis': d.deletedAtMillis,
      }, onConflict: 'sync_id');
    }

    final planSettingsPush = await (_db.select(
      _db.tripPlanSettings,
    )..where((s) => s.updatedAtMillis.isBiggerThanValue(lastSync))).get();
    for (final s in planSettingsPush) {
      final trip = await (_db.select(
        _db.trips,
      )..where((t) => t.id.equals(s.tripId))).getSingleOrNull();
      if (trip == null ||
          trip.syncId == null ||
          !allowedTripSyncIds.contains(trip.syncId)) {
        continue;
      }
      if (s.syncId == null || s.syncId!.isEmpty) continue;
      await _client.from('trip_plan_settings').upsert({
        'sync_id': s.syncId,
        'trip_sync_id': trip.syncId,
        'default_reminder_enabled': s.defaultReminderEnabled,
        'default_reminder_hour': s.defaultReminderHour,
        'default_reminder_minute': s.defaultReminderMinute,
        'updated_at_millis': s.updatedAtMillis,
      }, onConflict: 'sync_id');
    }
  }

  /// Pull remote rows into SQLite.
  ///
  /// **Integrity**
  /// - Baseline: [SyncPrefs.loadPullCursorMillis] `-1` ⇒ full snapshot for all member trips.
  /// - New membership: trips the user just joined may have `updated_at_millis` older than the
  ///   cursor; we always **full-fetch** those `trip_sync_id`s once, then apply deltas for everyone.
  /// - Deltas: `updated_at_millis > cursor` (soft deletes bump `updated_at` in this app).
  /// - Watermark: after a successful pull, cursor = max applied `updated_at_millis` (monotonic).
  /// - Periodic full: every [SyncPrefs.incrementalPullsBeforePeriodicFull] incremental-only pulls,
  ///   the next run uses a full baseline (same as `cursor == -1`).
  Future<void> _pullRemoteToLocal(String userId) async {
    final memberTripSyncIds = await _loadMemberTripSyncIds(userId);
    if (memberTripSyncIds.isEmpty) {
      await SyncPrefs.savePullMemberSnapshot(userId, []);
      return;
    }

    final tripIdList = memberTripSyncIds.toList();
    var cursor = await SyncPrefs.loadPullCursorMillis(userId);
    final streak = await SyncPrefs.loadPullIncrementalStreak(userId);
    if (streak >= SyncPrefs.incrementalPullsBeforePeriodicFull) {
      cursor = -1;
      await SyncPrefs.savePullIncrementalStreak(userId, 0);
      debugPrint('[sync] periodic full pull (incremental streak cap)');
    }
    final didFullBaseline = cursor < 0;
    final lastMemberSnap = await SyncPrefs.loadPullMemberSnapshot(userId);
    final lastSet = lastMemberSnap.toSet();
    final newMemberTripIds = memberTripSyncIds.difference(lastSet).toList();

    final tripRows = <Map<String, dynamic>>[];
    final personRows = <Map<String, dynamic>>[];
    final expenseRows = <Map<String, dynamic>>[];
    final planDayRows = <Map<String, dynamic>>[];
    final planSettingsRows = <Map<String, dynamic>>[];

    if (cursor < 0) {
      tripRows.addAll(
        _asRowList(
          await _client.from('trips').select().inFilter('sync_id', tripIdList),
        ),
      );
      personRows.addAll(
        _asRowList(
          await _client.from('persons').select().inFilter('trip_sync_id', tripIdList),
        ),
      );
      expenseRows.addAll(
        _asRowList(
          await _client.from('expenses').select().inFilter('trip_sync_id', tripIdList),
        ),
      );
      planDayRows.addAll(
        _asRowList(
          await _client
              .from('trip_plan_days')
              .select()
              .inFilter('trip_sync_id', tripIdList),
        ),
      );
      planSettingsRows.addAll(
        _asRowList(
          await _client
              .from('trip_plan_settings')
              .select()
              .inFilter('trip_sync_id', tripIdList),
        ),
      );
    } else {
      if (newMemberTripIds.isNotEmpty) {
        tripRows.addAll(
          _asRowList(
            await _client.from('trips').select().inFilter('sync_id', newMemberTripIds),
          ),
        );
        personRows.addAll(
          _asRowList(
            await _client
                .from('persons')
                .select()
                .inFilter('trip_sync_id', newMemberTripIds),
          ),
        );
        expenseRows.addAll(
          _asRowList(
            await _client
                .from('expenses')
                .select()
                .inFilter('trip_sync_id', newMemberTripIds),
          ),
        );
        planDayRows.addAll(
          _asRowList(
            await _client
                .from('trip_plan_days')
                .select()
                .inFilter('trip_sync_id', newMemberTripIds),
          ),
        );
        planSettingsRows.addAll(
          _asRowList(
            await _client
                .from('trip_plan_settings')
                .select()
                .inFilter('trip_sync_id', newMemberTripIds),
          ),
        );
      }
      tripRows.addAll(
        _asRowList(
          await _client
              .from('trips')
              .select()
              .inFilter('sync_id', tripIdList)
              .gt('updated_at_millis', cursor),
        ),
      );
      personRows.addAll(
        _asRowList(
          await _client
              .from('persons')
              .select()
              .inFilter('trip_sync_id', tripIdList)
              .gt('updated_at_millis', cursor),
        ),
      );
      expenseRows.addAll(
        _asRowList(
          await _client
              .from('expenses')
              .select()
              .inFilter('trip_sync_id', tripIdList)
              .gt('updated_at_millis', cursor),
        ),
      );
      planDayRows.addAll(
        _asRowList(
          await _client
              .from('trip_plan_days')
              .select()
              .inFilter('trip_sync_id', tripIdList)
              .gt('updated_at_millis', cursor),
        ),
      );
      planSettingsRows.addAll(
        _asRowList(
          await _client
              .from('trip_plan_settings')
              .select()
              .inFilter('trip_sync_id', tripIdList)
              .gt('updated_at_millis', cursor),
        ),
      );
    }

    final tripsApply = _dedupeRowsBySyncId(tripRows);
    final personsApply = _dedupeRowsBySyncId(personRows);
    final expensesApply = _dedupeRowsBySyncId(expenseRows);
    final planDaysApply = _dedupeRowsBySyncId(planDayRows);
    final planSettingsApply = _dedupeRowsBySyncId(planSettingsRows);

    var appliedWatermark = cursor;
    for (final row in [
      ...tripsApply,
      ...personsApply,
      ...expensesApply,
      ...planDaysApply,
      ...planSettingsApply,
    ]) {
      final u = (row['updated_at_millis'] as num?)?.toInt() ?? 0;
      if (u > appliedWatermark) appliedWatermark = u;
    }

    await _db.transaction(() async {
      for (final row in tripsApply) {
        await _upsertTripFromRemote(row, userId);
      }
      for (final row in personsApply) {
        await _upsertPersonFromRemote(row);
      }
      for (final row in expensesApply) {
        await _upsertExpenseFromRemote(row);
      }
      for (final row in planDaysApply) {
        await _upsertTripPlanDayFromRemote(row);
      }
      for (final row in planSettingsApply) {
        await _upsertTripPlanSettingFromRemote(row);
      }
    });

    await SyncPrefs.savePullCursorMillis(userId, appliedWatermark);
    await SyncPrefs.savePullMemberSnapshot(userId, tripIdList);
    if (didFullBaseline) {
      await SyncPrefs.savePullIncrementalStreak(userId, 0);
    } else {
      final next = await SyncPrefs.loadPullIncrementalStreak(userId) + 1;
      await SyncPrefs.savePullIncrementalStreak(userId, next);
    }
  }

  /// Last row wins when the same `sync_id` was fetched twice (e.g. new trip + delta).
  List<Map<String, dynamic>> _dedupeRowsBySyncId(List<Map<String, dynamic>> rows) {
    final map = <String, Map<String, dynamic>>{};
    for (final row in rows) {
      final id = row['sync_id'] as String?;
      if (id != null && id.isNotEmpty) {
        map[id] = row;
      }
    }
    return map.values.toList();
  }

  List<Map<String, dynamic>> _asRowList(Object? response) {
    return (response as List)
        .whereType<Map<String, dynamic>>()
        .toList(growable: false);
  }

  Future<Set<String>> _loadMemberTripSyncIds(String userId) async {
    final rows = await _client
        .from('trip_memberships')
        .select('trip_sync_id')
        .eq('user_id', userId);
    return (rows as List)
        .whereType<Map<String, dynamic>>()
        .map((e) => e['trip_sync_id'] as String?)
        .whereType<String>()
        .where((e) => e.isNotEmpty)
        .toSet();
  }

  Future<void> _upsertTripFromRemote(
    Map<String, dynamic> row,
    String userId,
  ) async {
    final syncId = row['sync_id'] as String?;
    if (syncId == null || syncId.isEmpty) return;
    final remoteUpdated = (row['updated_at_millis'] as num?)?.toInt() ?? 0;
    final local = await (_db.select(
      _db.trips,
    )..where((t) => t.syncId.equals(syncId))).getSingleOrNull();
    if (local != null && local.updatedAtMillis > remoteUpdated) return;
    if (local == null) {
      final joined = await SyncPrefs.consumePendingJoinedTripSyncId(
        userId,
        syncId,
      );
      final src = joined
          ? TripSyncSource.joinedViaInvite
          : TripSyncSource.cloud;
      await _db.into(_db.trips).insert(
            TripsCompanion.insert(
              syncId: drift.Value(syncId),
              clientUuid: (row['client_uuid'] as String?) ?? '',
              name: (row['name'] as String?) ?? '',
              startDateMillis: (row['start_date_millis'] as num?)?.toInt() ?? 0,
              endDateMillis: (row['end_date_millis'] as num?)?.toInt() ?? 0,
              currency: drift.Value((row['currency'] as String?) ?? 'CNY'),
              totalBudgetMinor: drift.Value((row['total_budget_minor'] as num?)?.toInt()),
              planOutboundTravelMode: drift.Value(
                row['plan_outbound_travel_mode'] as String?,
              ),
              planReturnTravelMode: drift.Value(
                row['plan_return_travel_mode'] as String?,
              ),
              planOutboundAtMillis: drift.Value(
                (row['plan_outbound_at_millis'] as num?)?.toInt(),
              ),
              planReturnAtMillis: drift.Value(
                (row['plan_return_at_millis'] as num?)?.toInt(),
              ),
              updatedAtMillis: drift.Value(remoteUpdated),
              deletedAtMillis: drift.Value((row['deleted_at_millis'] as num?)?.toInt()),
              tripSource: drift.Value(src),
            ),
          );
    } else {
      await (_db.update(_db.trips)..where((t) => t.id.equals(local.id))).write(
        TripsCompanion(
          syncId: drift.Value(syncId),
          clientUuid: drift.Value((row['client_uuid'] as String?) ?? ''),
          name: drift.Value((row['name'] as String?) ?? ''),
          startDateMillis: drift.Value((row['start_date_millis'] as num?)?.toInt() ?? 0),
          endDateMillis: drift.Value((row['end_date_millis'] as num?)?.toInt() ?? 0),
          currency: drift.Value((row['currency'] as String?) ?? 'CNY'),
          totalBudgetMinor: drift.Value((row['total_budget_minor'] as num?)?.toInt()),
          planOutboundTravelMode: drift.Value(
            row['plan_outbound_travel_mode'] as String?,
          ),
          planReturnTravelMode: drift.Value(
            row['plan_return_travel_mode'] as String?,
          ),
          planOutboundAtMillis: drift.Value(
            (row['plan_outbound_at_millis'] as num?)?.toInt(),
          ),
          planReturnAtMillis: drift.Value(
            (row['plan_return_at_millis'] as num?)?.toInt(),
          ),
          updatedAtMillis: drift.Value(remoteUpdated),
          deletedAtMillis: drift.Value((row['deleted_at_millis'] as num?)?.toInt()),
          tripSource: drift.Value(local.tripSource),
        ),
      );
    }
  }

  Future<void> _upsertTripPlanDayFromRemote(Map<String, dynamic> row) async {
    final syncId = row['sync_id'] as String?;
    final tripSyncId = row['trip_sync_id'] as String?;
    if (syncId == null || tripSyncId == null) return;
    final trip = await (_db.select(
      _db.trips,
    )..where((t) => t.syncId.equals(tripSyncId))).getSingleOrNull();
    if (trip == null) return;
    final remoteUpdated = (row['updated_at_millis'] as num?)?.toInt() ?? 0;
    final dayIndex = (row['day_index'] as num?)?.toInt() ?? 0;
    final deletedRemote = (row['deleted_at_millis'] as num?)?.toInt();
    final planText = row['plan_text'] as String?;
    final travelMode = row['travel_mode'] as String?;
    final clientUuid = (row['client_uuid'] as String?) ?? '';

    final bySync = await (_db.select(
      _db.tripPlanDays,
    )..where((d) => d.syncId.equals(syncId))).getSingleOrNull();
    if (bySync != null && bySync.updatedAtMillis > remoteUpdated) return;

    if (bySync != null) {
      await (_db.update(
        _db.tripPlanDays,
      )..where((d) => d.id.equals(bySync.id))).write(
        TripPlanDaysCompanion(
          planText: drift.Value(planText),
          travelMode: drift.Value(travelMode),
          updatedAtMillis: drift.Value(remoteUpdated),
          deletedAtMillis: drift.Value(deletedRemote),
          clientUuid: drift.Value(clientUuid),
        ),
      );
      return;
    }

    final legacy = await (_db.select(_db.tripPlanDays)..where(
          (d) =>
              d.tripId.equals(trip.id) &
              d.dayIndex.equals(dayIndex) &
              d.deletedAtMillis.isNull(),
        ))
        .getSingleOrNull();
    if (legacy != null) {
      if (remoteUpdated >= legacy.updatedAtMillis) {
        await (_db.update(
          _db.tripPlanDays,
        )..where((d) => d.id.equals(legacy.id))).write(
          TripPlanDaysCompanion(
            syncId: drift.Value(syncId),
            clientUuid: drift.Value(clientUuid),
            planText: drift.Value(planText),
            travelMode: drift.Value(travelMode),
            updatedAtMillis: drift.Value(remoteUpdated),
            deletedAtMillis: drift.Value(deletedRemote),
          ),
        );
      }
      return;
    }

    await _db.into(_db.tripPlanDays).insert(
          TripPlanDaysCompanion.insert(
            tripId: trip.id,
            dayIndex: dayIndex,
            syncId: drift.Value(syncId),
            clientUuid: drift.Value(clientUuid),
            planText: drift.Value(planText),
            travelMode: drift.Value(travelMode),
            updatedAtMillis: remoteUpdated,
            deletedAtMillis: drift.Value(deletedRemote),
          ),
        );
  }

  Future<void> _upsertTripPlanSettingFromRemote(Map<String, dynamic> row) async {
    final syncId = row['sync_id'] as String?;
    final tripSyncId = row['trip_sync_id'] as String?;
    if (syncId == null || tripSyncId == null) return;
    final trip = await (_db.select(
      _db.trips,
    )..where((t) => t.syncId.equals(tripSyncId))).getSingleOrNull();
    if (trip == null) return;
    final remoteUpdated = (row['updated_at_millis'] as num?)?.toInt() ?? 0;
    final enabled = (row['default_reminder_enabled'] as bool?) ?? false;
    final hour = (row['default_reminder_hour'] as num?)?.toInt() ?? 20;
    final minute = (row['default_reminder_minute'] as num?)?.toInt() ?? 0;

    final bySync = await (_db.select(
      _db.tripPlanSettings,
    )..where((s) => s.syncId.equals(syncId))).getSingleOrNull();
    if (bySync != null && bySync.updatedAtMillis > remoteUpdated) return;

    if (bySync != null) {
      await (_db.update(
        _db.tripPlanSettings,
      )..where((s) => s.id.equals(bySync.id))).write(
        TripPlanSettingsCompanion(
          defaultReminderEnabled: drift.Value(enabled),
          defaultReminderHour: drift.Value(hour),
          defaultReminderMinute: drift.Value(minute),
          updatedAtMillis: drift.Value(remoteUpdated),
        ),
      );
      return;
    }

    final legacy = await (_db.select(
      _db.tripPlanSettings,
    )..where((s) => s.tripId.equals(trip.id))).getSingleOrNull();
    if (legacy != null) {
      if (remoteUpdated >= legacy.updatedAtMillis) {
        await (_db.update(
          _db.tripPlanSettings,
        )..where((s) => s.id.equals(legacy.id))).write(
          TripPlanSettingsCompanion(
            syncId: drift.Value(syncId),
            defaultReminderEnabled: drift.Value(enabled),
            defaultReminderHour: drift.Value(hour),
            defaultReminderMinute: drift.Value(minute),
            updatedAtMillis: drift.Value(remoteUpdated),
          ),
        );
      }
      return;
    }

    await _db.into(_db.tripPlanSettings).insert(
          TripPlanSettingsCompanion.insert(
            tripId: trip.id,
            syncId: drift.Value(syncId),
            defaultReminderEnabled: drift.Value(enabled),
            defaultReminderHour: drift.Value(hour),
            defaultReminderMinute: drift.Value(minute),
            updatedAtMillis: remoteUpdated,
          ),
        );
  }

  Future<void> _upsertPersonFromRemote(Map<String, dynamic> row) async {
    final syncId = row['sync_id'] as String?;
    final tripSyncId = row['trip_sync_id'] as String?;
    if (syncId == null || tripSyncId == null) return;
    final trip = await (_db.select(_db.trips)..where((t) => t.syncId.equals(tripSyncId))).getSingleOrNull();
    if (trip == null) return;
    final remoteUpdated = (row['updated_at_millis'] as num?)?.toInt() ?? 0;
    final local = await (_db.select(
      _db.persons,
    )..where((p) => p.syncId.equals(syncId))).getSingleOrNull();
    if (local != null && local.updatedAtMillis > remoteUpdated) return;
    if (local == null) {
      await _db.into(_db.persons).insert(
            PersonsCompanion.insert(
              syncId: drift.Value(syncId),
              tripId: trip.id,
              name: (row['name'] as String?) ?? '',
              colorArgb: drift.Value((row['color_argb'] as num?)?.toInt() ?? 0xFF0D9488),
              sortOrder: drift.Value((row['sort_order'] as num?)?.toInt() ?? 0),
              updatedAtMillis: drift.Value(remoteUpdated),
              deletedAtMillis: drift.Value((row['deleted_at_millis'] as num?)?.toInt()),
            ),
          );
    } else {
      await (_db.update(_db.persons)..where((p) => p.id.equals(local.id))).write(
        PersonsCompanion(
          tripId: drift.Value(trip.id),
          name: drift.Value((row['name'] as String?) ?? ''),
          colorArgb: drift.Value((row['color_argb'] as num?)?.toInt() ?? local.colorArgb),
          sortOrder: drift.Value((row['sort_order'] as num?)?.toInt() ?? local.sortOrder),
          updatedAtMillis: drift.Value(remoteUpdated),
          deletedAtMillis: drift.Value((row['deleted_at_millis'] as num?)?.toInt()),
        ),
      );
    }
  }

  Future<void> _upsertExpenseFromRemote(Map<String, dynamic> row) async {
    final syncId = row['sync_id'] as String?;
    final tripSyncId = row['trip_sync_id'] as String?;
    final payerSyncId = row['payer_person_sync_id'] as String?;
    if (syncId == null || tripSyncId == null || payerSyncId == null) return;
    final trip = await (_db.select(_db.trips)..where((t) => t.syncId.equals(tripSyncId))).getSingleOrNull();
    final payer = await (_db.select(_db.persons)..where((p) => p.syncId.equals(payerSyncId))).getSingleOrNull();
    if (trip == null || payer == null) return;
    final remoteUpdated = (row['updated_at_millis'] as num?)?.toInt() ?? 0;
    final local = await (_db.select(
      _db.expenses,
    )..where((e) => e.syncId.equals(syncId))).getSingleOrNull();
    if (local != null && local.updatedAtMillis > remoteUpdated) return;
    final selectedSyncIds =
        ((row['selected_person_sync_ids'] as List?) ?? const [])
            .whereType<String>()
            .toList();
    final selectedLocalIds = await _localPersonIdsFromSyncIds(selectedSyncIds);
    final selectedJson = selectedLocalIds.isEmpty
        ? null
        : encodeSelectedIdsJson(selectedLocalIds);
    final remoteEditor = row['updated_by_user_id']?.toString();
    final editorId = (remoteEditor != null && remoteEditor.isNotEmpty)
        ? remoteEditor
        : null;
    if (local == null) {
      final id = await _db.into(_db.expenses).insert(
            ExpensesCompanion.insert(
              syncId: drift.Value(syncId),
              tripId: trip.id,
              clientUuid: (row['client_uuid'] as String?) ?? '',
              title: (row['title'] as String?) ?? '',
              category: (row['category'] as String?) ?? 'other',
              amountMinor: (row['amount_minor'] as num?)?.toInt() ?? 0,
              dayIndex: (row['day_index'] as num?)?.toInt() ?? 0,
              payerPersonId: payer.id,
              splitType: (row['split_type'] as num?)?.toInt() ?? 0,
              selectedPersonIdsJson: drift.Value(selectedJson),
              createdAtMillis: (row['created_at_millis'] as num?)?.toInt() ?? 0,
              updatedAtMillis: remoteUpdated,
              deletedAtMillis: drift.Value((row['deleted_at_millis'] as num?)?.toInt()),
              updatedByUserId: drift.Value(editorId),
            ),
          );
      await _rebuildAllocationsForExpense(id);
    } else {
      await (_db.update(_db.expenses)..where((e) => e.id.equals(local.id))).write(
        ExpensesCompanion(
          tripId: drift.Value(trip.id),
          clientUuid: drift.Value((row['client_uuid'] as String?) ?? ''),
          title: drift.Value((row['title'] as String?) ?? ''),
          category: drift.Value((row['category'] as String?) ?? 'other'),
          amountMinor: drift.Value((row['amount_minor'] as num?)?.toInt() ?? 0),
          dayIndex: drift.Value((row['day_index'] as num?)?.toInt() ?? 0),
          payerPersonId: drift.Value(payer.id),
          splitType: drift.Value((row['split_type'] as num?)?.toInt() ?? 0),
          selectedPersonIdsJson: drift.Value(selectedJson),
          createdAtMillis: drift.Value((row['created_at_millis'] as num?)?.toInt() ?? 0),
          updatedAtMillis: drift.Value(remoteUpdated),
          deletedAtMillis: drift.Value((row['deleted_at_millis'] as num?)?.toInt()),
          updatedByUserId: drift.Value(editorId),
        ),
      );
      await _rebuildAllocationsForExpense(local.id);
    }
  }

  /// Max `updated_at_millis` among all trips and nested persons/expenses.
  /// Used as the sync high-water mark so it stays aligned with row timestamps
  /// (unlike wall clock, which skips older rows on the next run).
  Future<int> _cloudDatasetMaxUpdatedAtMillis() async {
    var m = 0;
    final trips = await (_db.select(_db.trips)).get();
    for (final t in trips) {
      if (t.updatedAtMillis > m) m = t.updatedAtMillis;
      final persons = await (_db.select(
        _db.persons,
      )..where((p) => p.tripId.equals(t.id))).get();
      for (final p in persons) {
        if (p.updatedAtMillis > m) m = p.updatedAtMillis;
      }
      final expenses = await (_db.select(
        _db.expenses,
      )..where((e) => e.tripId.equals(t.id))).get();
      for (final e in expenses) {
        if (e.updatedAtMillis > m) m = e.updatedAtMillis;
      }
      final planDays = await (_db.select(
        _db.tripPlanDays,
      )..where((d) => d.tripId.equals(t.id))).get();
      for (final d in planDays) {
        if (d.updatedAtMillis > m) m = d.updatedAtMillis;
      }
      final planSet = await (_db.select(
        _db.tripPlanSettings,
      )..where((s) => s.tripId.equals(t.id))).getSingleOrNull();
      if (planSet != null && planSet.updatedAtMillis > m) {
        m = planSet.updatedAtMillis;
      }
    }
    return m;
  }

  Future<List<String>> _selectedSyncIdsFromExpense(Expense e) async {
    final ids = parseSelectedIdsJson(e.selectedPersonIdsJson);
    if (ids.isEmpty) return const [];
    final persons = await (_db.select(
      _db.persons,
    )..where((p) => p.id.isIn(ids))).get();
    return persons
        .map((p) => p.syncId)
        .whereType<String>()
        .where((s) => s.isNotEmpty)
        .toList();
  }

  Future<List<int>> _localPersonIdsFromSyncIds(List<String> syncIds) async {
    if (syncIds.isEmpty) return const [];
    final persons = await (_db.select(
      _db.persons,
    )..where((p) => p.syncId.isIn(syncIds))).get();
    return persons.map((p) => p.id).toList()..sort();
  }

  Future<void> _rebuildAllocationsForExpense(int expenseId) async {
    final expense = await (_db.select(
      _db.expenses,
    )..where((e) => e.id.equals(expenseId))).getSingleOrNull();
    if (expense == null) return;
    await (_db.delete(
      _db.expenseAllocations,
    )..where((a) => a.expenseId.equals(expenseId))).go();
    if (expense.deletedAtMillis != null) return;
    final persons =
        await (_db.select(_db.persons)
              ..where(
                (p) =>
                    p.tripId.equals(expense.tripId) & p.deletedAtMillis.isNull(),
              )
              ..orderBy([(p) => drift.OrderingTerm(expression: p.sortOrder)]))
            .get();
    final allocations = computeAllocations(
      totalMinor: expense.amountMinor,
      dayIndex: expense.dayIndex,
      splitType: SplitType.fromDb(expense.splitType),
      allPersonIdsOrdered: persons.map((p) => p.id).toList(),
      payerPersonId: expense.payerPersonId,
      selectedPersonIds: parseSelectedIdsJson(expense.selectedPersonIdsJson),
    );
    for (final a in allocations) {
      await _db.into(_db.expenseAllocations).insert(
            ExpenseAllocationsCompanion.insert(
              expenseId: expenseId,
              personId: a.personId,
              dayIndex: a.dayIndex,
              amountMinor: a.amountMinor,
            ),
          );
    }
  }
}

