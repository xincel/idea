import 'dart:convert';
import 'dart:ui' as ui;

import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';
import 'package:travel_budget_app/core/database/database_lock.dart';
import 'package:travel_budget_app/core/local_ops_store.dart';
import 'package:travel_budget_app/core/trip_sync_source.dart';
import 'package:travel_budget_app/data/drift/database.dart';
import 'package:travel_budget_app/data/repositories/expense_repository.dart';
import 'package:travel_budget_app/domain/split_calculator.dart';
import 'package:travel_budget_app/features/import/import_diagnostics.dart';
import 'package:travel_budget_app/l10n/app_localizations.dart';

class TripRepository {
  TripRepository(this._db, {void Function()? onDataChanged})
    : _onDataChanged = onDataChanged;

  final AppDatabase _db;
  final void Function()? _onDataChanged;
  final ImportDiagnostics _importDiagnostics = const ImportDiagnostics();

  Stream<List<Trip>> watchTrips() {
    return (_db.select(
      _db.trips,
    )
          ..where((t) => t.deletedAtMillis.isNull())
          ..orderBy([(t) => OrderingTerm.desc(t.updatedAtMillis)]))
        .watch();
  }

  Stream<Trip?> watchTrip(int id) {
    return (_db.select(_db.trips)
          ..where((t) => t.id.equals(id) & t.deletedAtMillis.isNull()))
        .watch()
        .map((rows) => rows.isEmpty ? null : rows.first);
  }

  Future<Trip?> getTrip(int id) {
    return (_db.select(_db.trips)
          ..where((t) => t.id.equals(id) & t.deletedAtMillis.isNull()))
        .getSingleOrNull();
  }

  Future<String> ensureTripSyncId(int tripId) async {
    return databaseMutationLock.synchronized(() async {
      final trip = await (_db.select(
        _db.trips,
      )..where((t) => t.id.equals(tripId))).getSingleOrNull();
      if (trip == null) throw ArgumentError('trip not found');
      final current = trip.syncId;
      if (current != null && current.isNotEmpty) return current;
      final syncId = const Uuid().v4();
      await (_db.update(_db.trips)..where((t) => t.id.equals(tripId))).write(
        TripsCompanion(syncId: Value(syncId)),
      );
      _onDataChanged?.call();
      return syncId;
    });
  }

  Future<int> createTrip({
    required String name,
    required DateTime start,
    required DateTime end,
    required String currency,
    int? totalBudgetMinor,
    required String clientUuid,
  }) async {
    return databaseMutationLock.synchronized(() async {
      final id = await _db
          .into(_db.trips)
          .insert(
            TripsCompanion.insert(
              clientUuid: clientUuid,
              syncId: Value(const Uuid().v4()),
              name: name,
              startDateMillis: start.millisecondsSinceEpoch,
              endDateMillis: end.millisecondsSinceEpoch,
              currency: Value(currency),
              totalBudgetMinor: Value(totalBudgetMinor),
              updatedAtMillis: Value(DateTime.now().millisecondsSinceEpoch),
              tripSource: const Value(TripSyncSource.cloud),
            ),
          );
      _onDataChanged?.call();
      return id;
    });
  }

  Future<void> updateTrip({
    required int id,
    required String name,
    required DateTime start,
    required DateTime end,
    required String currency,
    int? totalBudgetMinor,
  }) async {
    await databaseMutationLock.synchronized(() async {
      await (_db.update(_db.trips)..where((t) => t.id.equals(id))).write(
        TripsCompanion(
          name: Value(name),
          startDateMillis: Value(start.millisecondsSinceEpoch),
          endDateMillis: Value(end.millisecondsSinceEpoch),
          currency: Value(currency),
          totalBudgetMinor: Value(totalBudgetMinor),
          updatedAtMillis: Value(DateTime.now().millisecondsSinceEpoch),
        ),
      );
      _onDataChanged?.call();
    });
  }

  /// Whole-trip transport in Plan tab (outbound / return legs).
  /// Use [Value.absent] to leave a field unchanged; [Value(null)] to clear.
  Future<void> patchTripPlanTransport({
    required int tripId,
    Value<String?> planOutboundTravelMode = const Value.absent(),
    Value<String?> planReturnTravelMode = const Value.absent(),
    Value<int?> planOutboundAtMillis = const Value.absent(),
    Value<int?> planReturnAtMillis = const Value.absent(),
  }) async {
    if (!planOutboundTravelMode.present &&
        !planReturnTravelMode.present &&
        !planOutboundAtMillis.present &&
        !planReturnAtMillis.present) {
      return;
    }
    final now = DateTime.now().millisecondsSinceEpoch;
    await databaseMutationLock.synchronized(() async {
      await (_db.update(_db.trips)..where((t) => t.id.equals(tripId))).write(
        TripsCompanion(
          planOutboundTravelMode: planOutboundTravelMode,
          planReturnTravelMode: planReturnTravelMode,
          planOutboundAtMillis: planOutboundAtMillis,
          planReturnAtMillis: planReturnAtMillis,
          updatedAtMillis: Value(now),
        ),
      );
      _onDataChanged?.call();
    });
  }

  Future<void> deleteTrip(int id) {
    final now = DateTime.now().millisecondsSinceEpoch;
    return databaseMutationLock.synchronized(() async {
      await (_db.update(_db.trips)..where((t) => t.id.equals(id))).write(
        TripsCompanion(updatedAtMillis: Value(now), deletedAtMillis: Value(now)),
      );
      _onDataChanged?.call();
    });
  }

  Future<void> softDeleteTrip(
    int id,
    ExpenseRepository expenseRepository,
  ) async {
    final trip = await getTrip(id);
    if (trip == null) return;
    final backupMap = await expenseRepository.buildExportMap(id);
    await LocalOpsStore.putTrash(
      TrashItem(
        id: const Uuid().v4(),
        type: 'trip',
        title: trip.name,
        deletedAtMillis: DateTime.now().millisecondsSinceEpoch,
        payloadJson: jsonEncode(backupMap),
      ),
    );
    await deleteTrip(id);
    await LocalOpsStore.addAudit('delete_trip', 'trip=${trip.name}');
  }

  Future<void> restoreTripFromTrashPayload(String payloadJson) async {
    await importTripsFromExportJson(
      payloadJson,
      tripSourceForNewTrip: TripSyncSource.cloud,
    );
    await LocalOpsStore.addAudit('restore_trip', 'from_trash');
  }

  Stream<List<Person>> watchPersons(int tripId) {
    return (_db.select(_db.persons)
          ..where((p) => p.tripId.equals(tripId) & p.deletedAtMillis.isNull())
          ..orderBy([(p) => OrderingTerm(expression: p.sortOrder)]))
        .watch();
  }

  Future<List<Person>> personsOnce(int tripId) {
    return (_db.select(_db.persons)
          ..where((p) => p.tripId.equals(tripId) & p.deletedAtMillis.isNull())
          ..orderBy([(p) => OrderingTerm(expression: p.sortOrder)]))
        .get();
  }

  Future<int> addPerson({
    required int tripId,
    required String name,
    required int colorArgb,
  }) async {
    return databaseMutationLock.synchronized(() async {
      final now = DateTime.now().millisecondsSinceEpoch;
      final maxOrder = await _db
          .customSelect(
            'SELECT COALESCE(MAX(sort_order), -1) AS m FROM persons WHERE trip_id = ?',
            variables: [Variable<int>(tripId)],
            readsFrom: {_db.persons},
          )
          .getSingle();
      final next = (maxOrder.data['m'] as int) + 1;
      final id = await _db
          .into(_db.persons)
          .insert(
            PersonsCompanion.insert(
              tripId: tripId,
              syncId: Value(const Uuid().v4()),
              name: name,
              colorArgb: Value(colorArgb),
              sortOrder: Value(next),
              updatedAtMillis: Value(now),
            ),
          );
      _onDataChanged?.call();
      return id;
    });
  }

  Future<void> updatePerson({
    required int id,
    required String name,
    required int colorArgb,
  }) {
    return databaseMutationLock.synchronized(() async {
      await (_db.update(_db.persons)..where((p) => p.id.equals(id))).write(
        PersonsCompanion(
          name: Value(name),
          colorArgb: Value(colorArgb),
          updatedAtMillis: Value(DateTime.now().millisecondsSinceEpoch),
        ),
      );
      _onDataChanged?.call();
    });
  }

  Future<bool> canRemovePerson(int tripId, int personId) async {
    final payer =
        await (_db.select(_db.expenses)..where(
              (e) =>
                  e.tripId.equals(tripId) &
                  e.payerPersonId.equals(personId) &
                  e.deletedAtMillis.isNull(),
            ))
            .get();
    if (payer.isNotEmpty) return false;

    final rows = await _db
        .customSelect(
          '''
      SELECT COUNT(*) AS c FROM expense_allocations ea
      INNER JOIN expenses ex ON ex.id = ea.expense_id
      WHERE ex.trip_id = ? AND ex.deleted_at_millis IS NULL AND ea.person_id = ?
      ''',
          variables: [Variable<int>(tripId), Variable<int>(personId)],
          readsFrom: {_db.expenseAllocations, _db.expenses},
        )
        .getSingle();
    final c = rows.data['c'] as int;
    return c == 0;
  }

  Future<void> deletePerson(int id) {
    return databaseMutationLock.synchronized(() async {
      await (_db.update(_db.persons)..where((p) => p.id.equals(id))).write(
        PersonsCompanion(
          deletedAtMillis: Value(DateTime.now().millisecondsSinceEpoch),
          updatedAtMillis: Value(DateTime.now().millisecondsSinceEpoch),
        ),
      );
      _onDataChanged?.call();
    });
  }

  /// Imports from backup JSON. Single-trip files use schemaVersion 1/3;
  /// multi-trip exports use schemaVersion 2 with a [trips] array.
  ///
  /// Returns the ids of all trips created, in file order.
  Future<List<int>> importTripsFromExportJson(
    String jsonString, {
    int tripSourceForNewTrip = TripSyncSource.imported,
  }) async {
    final diagnostics = diagnoseImportJson(jsonString);
    if (!diagnostics.importable) {
      final firstError = diagnostics.issues.firstWhere(
        (i) => i.level == ImportIssueLevel.error,
        orElse: () => const ImportIssue(
          code: 'import_not_available',
          level: ImportIssueLevel.error,
          recoverable: false,
          message: 'Import not available',
        ),
      );
      throw FormatException(firstError.message);
    }
    final importJson = diagnostics.jsonToImport;
    final decoded = jsonDecode(importJson);
    if (decoded is! Map<String, dynamic>) {
      throw const FormatException('invalid json root');
    }
    final schema = decoded['schemaVersion'];
    if (schema == 1 || schema == 3) {
      final id = await _importExportDocument(
        decoded,
        schemaVersion: schema as int,
        tripSource: tripSourceForNewTrip,
      );
      return [id];
    }
    if (schema == 2) {
      final list = decoded['trips'];
      if (list is! List) throw const FormatException('missing trips');
      if (list.isEmpty) throw const FormatException('empty trips');
      final out = <int>[];
      for (final item in list) {
        if (item is! Map<String, dynamic>) continue;
        final innerSchema = (item['schemaVersion'] as num?)?.toInt() ?? 1;
        out.add(
          await _importExportDocument(
            item,
            schemaVersion: innerSchema,
            tripSource: tripSourceForNewTrip,
          ),
        );
      }
      if (out.isEmpty) throw const FormatException('no valid trips in file');
      return out;
    }
    throw FormatException('unsupported schemaVersion: $schema');
  }

  ImportDiagnosticsResult diagnoseImportJson(String jsonString) {
    return _importDiagnostics.diagnose(jsonString);
  }

  Future<int> _importExportDocument(
    Map<String, dynamic> root, {
    required int schemaVersion,
    int tripSource = TripSyncSource.imported,
  }) async {
    final inner = root['schemaVersion'];
    if (inner != null && inner != 1 && inner != 3) {
      throw FormatException('unsupported nested schemaVersion: $inner');
    }

    final trip = root['trip'];
    final persons = root['persons'];
    final expenses = root['expenses'];
    final allocations = root['allocations'];
    final plan = root['plan'];
    if (trip is! Map) throw const FormatException('missing trip');
    if (persons is! List) throw const FormatException('missing persons');
    if (expenses is! List) throw const FormatException('missing expenses');
    if (allocations is! List) {
      throw const FormatException('missing allocations');
    }

    return databaseMutationLock.synchronized(() async {
      return _db.transaction(() async {
        final now = DateTime.now().millisecondsSinceEpoch;
      int readInt(dynamic value, {int fallback = 0}) {
        if (value is num) return value.toInt();
        if (value is String) return int.tryParse(value) ?? fallback;
        return fallback;
      }

      final newTripId = await _db
          .into(_db.trips)
          .insert(
            TripsCompanion.insert(
              syncId: Value((trip['syncId'] as String?) ?? const Uuid().v4()),
              clientUuid: (trip['clientUuid'] as String?) ?? '',
              name:
                  (trip['name'] as String?) ??
                  lookupAppLocalizations(
                    ui.PlatformDispatcher.instance.locale,
                  ).tripImportDefaultName,
              startDateMillis: readInt(trip['startDateMillis'], fallback: now),
              endDateMillis: readInt(trip['endDateMillis'], fallback: now),
              currency: Value((trip['currency'] as String?) ?? 'CNY'),
              totalBudgetMinor: Value(
                trip['totalBudgetMinor'] == null
                    ? null
                    : readInt(trip['totalBudgetMinor']),
              ),
              planOutboundTravelMode: Value(
                trip['planOutboundTravelMode'] as String?,
              ),
              planReturnTravelMode: Value(
                trip['planReturnTravelMode'] as String?,
              ),
              planOutboundAtMillis: Value(
                trip['planOutboundAtMillis'] == null
                    ? null
                    : readInt(trip['planOutboundAtMillis']),
              ),
              planReturnAtMillis: Value(
                trip['planReturnAtMillis'] == null
                    ? null
                    : readInt(trip['planReturnAtMillis']),
              ),
              updatedAtMillis: Value(now),
              tripSource: Value(tripSource),
            ),
          );

      final personIdMap = <int, int>{}; // oldId -> newId
      for (final p in persons) {
        if (p is! Map) continue;
        final oldId = readInt(p['id'], fallback: -1);
        if (oldId < 0) continue;
        final newId = await _db
            .into(_db.persons)
            .insert(
              PersonsCompanion.insert(
                tripId: newTripId,
                name: (p['name'] as String?) ?? '',
                colorArgb: Value(readInt(p['colorArgb'], fallback: 0xFF18181B)),
                sortOrder: Value(readInt(p['sortOrder'])),
                syncId: Value((p['syncId'] as String?) ?? const Uuid().v4()),
                updatedAtMillis: Value(now),
              ),
            );
        personIdMap[oldId] = newId;
      }
      if (personIdMap.isEmpty) {
        throw const FormatException('missing valid persons');
      }

      final expenseIdMap = <int, int>{}; // oldId -> newId
      for (final e in expenses) {
        if (e is! Map) continue;
        final oldExpenseId = readInt(e['id'], fallback: -1);
        if (oldExpenseId < 0) continue;
        final oldPayerId = readInt(e['payerPersonId'], fallback: -1);
        final newPayerId = personIdMap[oldPayerId] ?? personIdMap.values.first;

        String? selectedJson = (e['selectedPersonIdsJson'] as String?);
        final splitTypeDb = readInt(e['splitType']);
        if (splitTypeDb == SplitType.selectedMembers.dbValue &&
            selectedJson != null &&
            selectedJson.isNotEmpty) {
          final oldSelected = parseSelectedIdsJson(selectedJson);
          final newSelected = <int>[];
          for (final oid in oldSelected) {
            final nid = personIdMap[oid];
            if (nid != null) newSelected.add(nid);
          }
          newSelected.sort();
          selectedJson = newSelected.isEmpty
              ? null
              : encodeSelectedIdsJson(newSelected);
        }

        final ub = (e['updatedByUserId'] as String?)?.trim();
        final newExpenseId = await _db
            .into(_db.expenses)
            .insert(
              ExpensesCompanion.insert(
                tripId: newTripId,
                syncId: Value((e['syncId'] as String?) ?? const Uuid().v4()),
                clientUuid: (e['clientUuid'] as String?) ?? '',
                title: (e['title'] as String?) ?? '',
                category: (e['category'] as String?) ?? 'other',
                amountMinor: readInt(e['amountMinor']),
                dayIndex: readInt(e['dayIndex']),
                payerPersonId: newPayerId,
                splitType: splitTypeDb,
                selectedPersonIdsJson: Value(selectedJson),
                createdAtMillis: readInt(e['createdAtMillis'], fallback: now),
                updatedAtMillis: readInt(e['updatedAtMillis'], fallback: now),
                updatedByUserId: Value(
                  (ub != null && ub.isNotEmpty) ? ub : null,
                ),
              ),
            );
        expenseIdMap[oldExpenseId] = newExpenseId;
      }

      for (final a in allocations) {
        if (a is! Map) continue;
        final oldExpenseId = readInt(a['expenseId'], fallback: -1);
        final oldPersonId = readInt(a['personId'], fallback: -1);
        final newExpenseId = expenseIdMap[oldExpenseId];
        final newPersonId = personIdMap[oldPersonId];
        if (newExpenseId == null || newPersonId == null) continue;
        await _db
            .into(_db.expenseAllocations)
            .insert(
              ExpenseAllocationsCompanion.insert(
                expenseId: newExpenseId,
                personId: newPersonId,
                dayIndex: readInt(a['dayIndex']),
                amountMinor: readInt(a['amountMinor']),
              ),
            );
      }

      if (schemaVersion >= 3 && plan is Map) {
        final packingItems = plan['packingItems'];
        final checklistItems = plan['checklistItems'];
        final planDays = plan['planDays'];
        final dayImages = plan['dayImages'];
        final settings = plan['settings'];

        final packingIdMap = <int, int>{};
        if (packingItems is List) {
          for (final p in packingItems) {
            if (p is! Map) continue;
            final oldPackingId = readInt(p['id'], fallback: -1);
            final newPackingId = await _db
                .into(_db.tripPackingItems)
                .insert(
                  TripPackingItemsCompanion.insert(
                    tripId: newTripId,
                    name: (p['name'] as String?) ?? '',
                    note: Value(p['note'] as String?),
                    isRequired: Value((p['isRequired'] as bool?) ?? false),
                    sortOrder: Value(readInt(p['sortOrder'])),
                    createdAtMillis: readInt(
                      p['createdAtMillis'],
                      fallback: now,
                    ),
                    updatedAtMillis: readInt(
                      p['updatedAtMillis'],
                      fallback: now,
                    ),
                  ),
                );
            if (oldPackingId >= 0) packingIdMap[oldPackingId] = newPackingId;
          }
        }

        if (checklistItems is List) {
          for (final c in checklistItems) {
            if (c is! Map) continue;
            final oldPacking = readInt(c['packingItemId'], fallback: -1);
            final mappedPacking = oldPacking >= 0
                ? packingIdMap[oldPacking]
                : null;
            await _db
                .into(_db.tripChecklistItems)
                .insert(
                  TripChecklistItemsCompanion.insert(
                    tripId: newTripId,
                    packingItemId: Value(mappedPacking),
                    title: (c['title'] as String?) ?? '',
                    dayIndex: Value(
                      c['dayIndex'] == null ? null : readInt(c['dayIndex']),
                    ),
                    isChecked: Value((c['isChecked'] as bool?) ?? false),
                    remindAtMillis: Value(
                      c['remindAtMillis'] == null
                          ? null
                          : readInt(c['remindAtMillis']),
                    ),
                    useDefaultReminder: Value(
                      (c['useDefaultReminder'] as bool?) ?? false,
                    ),
                    createdAtMillis: readInt(
                      c['createdAtMillis'],
                      fallback: now,
                    ),
                    updatedAtMillis: readInt(
                      c['updatedAtMillis'],
                      fallback: now,
                    ),
                  ),
                );
          }
        }

        if (planDays is List) {
          for (final d in planDays) {
            if (d is! Map) continue;
            await _db
                .into(_db.tripPlanDays)
                .insert(
                  TripPlanDaysCompanion.insert(
                    tripId: newTripId,
                    dayIndex: readInt(d['dayIndex']),
                    syncId: Value(const Uuid().v4()),
                    clientUuid: const Value(''),
                    planText: Value(d['planText'] as String?),
                    travelMode: Value(d['travelMode'] as String?),
                    updatedAtMillis: readInt(
                      d['updatedAtMillis'],
                      fallback: now,
                    ),
                  ),
                );
          }
        }

        if (dayImages is List) {
          for (final img in dayImages) {
            if (img is! Map) continue;
            await _db
                .into(_db.tripPlanDayImages)
                .insert(
                  TripPlanDayImagesCompanion.insert(
                    tripId: newTripId,
                    dayIndex: readInt(img['dayIndex']),
                    localPath: (img['localPath'] as String?) ?? '',
                    sortOrder: Value(readInt(img['sortOrder'])),
                    createdAtMillis: readInt(
                      img['createdAtMillis'],
                      fallback: now,
                    ),
                  ),
                );
          }
        }

        if (settings is Map) {
          await _db
              .into(_db.tripPlanSettings)
              .insert(
                TripPlanSettingsCompanion.insert(
                  tripId: newTripId,
                  syncId: Value(const Uuid().v4()),
                  defaultReminderEnabled: Value(
                    (settings['defaultReminderEnabled'] as bool?) ?? false,
                  ),
                  defaultReminderHour: Value(
                    readInt(settings['defaultReminderHour'], fallback: 20),
                  ),
                  defaultReminderMinute: Value(
                    readInt(settings['defaultReminderMinute'], fallback: 0),
                  ),
                  updatedAtMillis: readInt(
                    settings['updatedAtMillis'],
                    fallback: now,
                  ),
                ),
              );
        }
      }

        return newTripId;
      });
    });
  }
}
