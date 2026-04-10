import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';
import 'package:travel_budget_app/core/local_ops_store.dart';
import 'package:travel_budget_app/data/drift/database.dart';
import 'package:travel_budget_app/domain/split_calculator.dart';

class ExpenseRepository {
  ExpenseRepository(this._db);

  final AppDatabase _db;

  Future<Expense?> getExpense(int id) {
    return (_db.select(
      _db.expenses,
    )..where((e) => e.id.equals(id))).getSingleOrNull();
  }

  Stream<List<Expense>> watchExpenses(int tripId) {
    return (_db.select(_db.expenses)
          ..where((e) => e.tripId.equals(tripId))
          ..orderBy([(e) => OrderingTerm.desc(e.createdAtMillis)]))
        .watch();
  }

  Future<List<Expense>> expensesOnce(int tripId) {
    return (_db.select(_db.expenses)
          ..where((e) => e.tripId.equals(tripId))
          ..orderBy([(e) => OrderingTerm.desc(e.createdAtMillis)]))
        .get();
  }

  Future<int> insertExpense({
    required int tripId,
    required String title,
    required String category,
    required int amountMinor,
    required int dayIndex,
    required int payerPersonId,
    required SplitType splitType,
    List<int>? selectedPersonIds,
    required String clientUuid,
  }) async {
    return _db.transaction(() async {
      final persons =
          await (_db.select(_db.persons)
                ..where((p) => p.tripId.equals(tripId))
                ..orderBy([(p) => OrderingTerm(expression: p.sortOrder)]))
              .get();
      final personIds = persons.map((p) => p.id).toList();

      final allocations = computeAllocations(
        totalMinor: amountMinor,
        dayIndex: dayIndex,
        splitType: splitType,
        allPersonIdsOrdered: personIds,
        payerPersonId: payerPersonId,
        selectedPersonIds: selectedPersonIds,
      );

      final eid = await _db
          .into(_db.expenses)
          .insert(
            ExpensesCompanion.insert(
              tripId: tripId,
              clientUuid: clientUuid,
              title: title,
              category: category,
              amountMinor: amountMinor,
              dayIndex: dayIndex,
              payerPersonId: payerPersonId,
              splitType: splitType.dbValue,
              selectedPersonIdsJson: Value(
                splitType == SplitType.selectedMembers &&
                        selectedPersonIds != null
                    ? encodeSelectedIdsJson(selectedPersonIds)
                    : null,
              ),
              createdAtMillis: DateTime.now().millisecondsSinceEpoch,
            ),
          );

      for (final a in allocations) {
        await _db
            .into(_db.expenseAllocations)
            .insert(
              ExpenseAllocationsCompanion.insert(
                expenseId: eid,
                personId: a.personId,
                dayIndex: a.dayIndex,
                amountMinor: a.amountMinor,
              ),
            );
      }

      await _touchTrip(tripId);
      return eid;
    });
  }

  Future<void> updateExpense({
    required int expenseId,
    required int tripId,
    required String title,
    required String category,
    required int amountMinor,
    required int dayIndex,
    required int payerPersonId,
    required SplitType splitType,
    List<int>? selectedPersonIds,
  }) {
    return _db.transaction(() async {
      await (_db.delete(
        _db.expenseAllocations,
      )..where((a) => a.expenseId.equals(expenseId))).go();

      final persons =
          await (_db.select(_db.persons)
                ..where((p) => p.tripId.equals(tripId))
                ..orderBy([(p) => OrderingTerm(expression: p.sortOrder)]))
              .get();
      final personIds = persons.map((p) => p.id).toList();

      final allocations = computeAllocations(
        totalMinor: amountMinor,
        dayIndex: dayIndex,
        splitType: splitType,
        allPersonIdsOrdered: personIds,
        payerPersonId: payerPersonId,
        selectedPersonIds: selectedPersonIds,
      );

      await (_db.update(
        _db.expenses,
      )..where((e) => e.id.equals(expenseId))).write(
        ExpensesCompanion(
          title: Value(title),
          category: Value(category),
          amountMinor: Value(amountMinor),
          dayIndex: Value(dayIndex),
          payerPersonId: Value(payerPersonId),
          splitType: Value(splitType.dbValue),
          selectedPersonIdsJson: Value(
            splitType == SplitType.selectedMembers && selectedPersonIds != null
                ? encodeSelectedIdsJson(selectedPersonIds)
                : null,
          ),
        ),
      );

      for (final a in allocations) {
        await _db
            .into(_db.expenseAllocations)
            .insert(
              ExpenseAllocationsCompanion.insert(
                expenseId: expenseId,
                personId: a.personId,
                dayIndex: a.dayIndex,
                amountMinor: a.amountMinor,
              ),
            );
      }

      await _touchTrip(tripId);
    });
  }

  Future<void> deleteExpense(int expenseId, int tripId) async {
    await _db.transaction(() async {
      await (_db.delete(
        _db.expenses,
      )..where((e) => e.id.equals(expenseId))).go();
      await _touchTrip(tripId);
    });
  }

  Future<void> softDeleteExpense(int expenseId, int tripId) async {
    final e = await getExpense(expenseId);
    if (e == null) return;
    final payload = jsonEncode({
      'tripId': tripId,
      'title': e.title,
      'category': e.category,
      'amountMinor': e.amountMinor,
      'dayIndex': e.dayIndex,
      'payerPersonId': e.payerPersonId,
      'splitType': e.splitType,
      'selectedPersonIdsJson': e.selectedPersonIdsJson,
      'clientUuid': e.clientUuid,
      'createdAtMillis': e.createdAtMillis,
    });
    await LocalOpsStore.putTrash(
      TrashItem(
        id: const Uuid().v4(),
        type: 'expense',
        title: e.title,
        deletedAtMillis: DateTime.now().millisecondsSinceEpoch,
        payloadJson: payload,
      ),
    );
    await deleteExpense(expenseId, tripId);
    await LocalOpsStore.addAudit(
      'delete_expense',
      'trip=$tripId expense=${e.title}',
    );
  }

  Future<void> restoreExpenseFromTrashPayload(String payloadJson) async {
    final m = jsonDecode(payloadJson);
    if (m is! Map<String, dynamic>) return;
    await insertExpense(
      tripId: (m['tripId'] as num).toInt(),
      title: (m['title'] as String?) ?? '',
      category: (m['category'] as String?) ?? 'other',
      amountMinor: (m['amountMinor'] as num?)?.toInt() ?? 0,
      dayIndex: (m['dayIndex'] as num?)?.toInt() ?? 0,
      payerPersonId: (m['payerPersonId'] as num?)?.toInt() ?? 0,
      splitType: SplitType.fromDb((m['splitType'] as num?)?.toInt() ?? 0),
      selectedPersonIds: parseSelectedIdsJson(
        m['selectedPersonIdsJson'] as String?,
      ),
      clientUuid: const Uuid().v4(),
    );
    await LocalOpsStore.addAudit('restore_expense', 'title=${m['title']}');
  }

  Future<List<Map<String, dynamic>>> consistencyIssues(int tripId) async {
    final rows = await _db
        .customSelect(
          '''
      SELECT e.id AS expense_id, e.title AS title, e.amount_minor AS amount_minor, 
             COALESCE(SUM(a.amount_minor), 0) AS alloc_sum
      FROM expenses e
      LEFT JOIN expense_allocations a ON a.expense_id = e.id
      WHERE e.trip_id = ?
      GROUP BY e.id
      ''',
          variables: [Variable<int>(tripId)],
          readsFrom: {_db.expenses, _db.expenseAllocations},
        )
        .get();
    return rows
        .where(
          (r) =>
              (r.data['amount_minor'] as int) != (r.data['alloc_sum'] as int),
        )
        .map(
          (r) => {
            'expenseId': r.data['expense_id'],
            'title': r.data['title'],
            'amountMinor': r.data['amount_minor'],
            'allocMinor': r.data['alloc_sum'],
          },
        )
        .toList();
  }

  Future<void> bulkUpdateCategory(
    Iterable<int> expenseIds,
    String category,
  ) async {
    final ids = expenseIds.toList();
    if (ids.isEmpty) return;
    for (final id in ids) {
      await (_db.update(_db.expenses)..where((e) => e.id.equals(id))).write(
        ExpensesCompanion(category: Value(category)),
      );
    }
  }

  Future<void> bulkUpdatePayer(
    Iterable<int> expenseIds,
    int payerPersonId,
  ) async {
    final ids = expenseIds.toList();
    if (ids.isEmpty) return;
    for (final id in ids) {
      final e = await getExpense(id);
      if (e == null) continue;
      await updateExpense(
        expenseId: id,
        tripId: e.tripId,
        title: e.title,
        category: e.category,
        amountMinor: e.amountMinor,
        dayIndex: e.dayIndex,
        payerPersonId: payerPersonId,
        splitType: SplitType.fromDb(e.splitType),
        selectedPersonIds: parseSelectedIdsJson(e.selectedPersonIdsJson),
      );
    }
  }

  Future<void> _touchTrip(int tripId) {
    return (_db.update(_db.trips)..where((t) => t.id.equals(tripId))).write(
      TripsCompanion(
        updatedAtMillis: Value(DateTime.now().millisecondsSinceEpoch),
      ),
    );
  }

  /// Total spent (sum of allocations) for trip.
  Future<int> totalSpentMinor(int tripId) async {
    final row = await _db
        .customSelect(
          '''
      SELECT COALESCE(SUM(ea.amount_minor), 0) AS s
      FROM expense_allocations ea
      INNER JOIN expenses e ON e.id = ea.expense_id
      WHERE e.trip_id = ?
      ''',
          variables: [Variable<int>(tripId)],
          readsFrom: {_db.expenseAllocations, _db.expenses},
        )
        .getSingle();
    return (row.data['s'] as int);
  }

  Future<Map<int, int>> sumByPerson(int tripId) async {
    final rows = await _db
        .customSelect(
          '''
      SELECT ea.person_id AS pid, SUM(ea.amount_minor) AS s
      FROM expense_allocations ea
      INNER JOIN expenses e ON e.id = ea.expense_id
      WHERE e.trip_id = ?
      GROUP BY ea.person_id
      ''',
          variables: [Variable<int>(tripId)],
          readsFrom: {_db.expenseAllocations, _db.expenses},
        )
        .get();
    return {for (final r in rows) r.data['pid'] as int: r.data['s'] as int};
  }

  Future<Map<int, int>> sumByDay(int tripId) async {
    final rows = await _db
        .customSelect(
          '''
      SELECT ea.day_index AS d, SUM(ea.amount_minor) AS s
      FROM expense_allocations ea
      INNER JOIN expenses e ON e.id = ea.expense_id
      WHERE e.trip_id = ?
      GROUP BY ea.day_index
      ''',
          variables: [Variable<int>(tripId)],
          readsFrom: {_db.expenseAllocations, _db.expenses},
        )
        .get();
    return {for (final r in rows) r.data['d'] as int: r.data['s'] as int};
  }

  /// personId -> (dayIndex -> minor)
  Future<Map<int, Map<int, int>>> matrixSums(int tripId) async {
    final rows = await _db
        .customSelect(
          '''
      SELECT ea.person_id AS pid, ea.day_index AS d, SUM(ea.amount_minor) AS s
      FROM expense_allocations ea
      INNER JOIN expenses e ON e.id = ea.expense_id
      WHERE e.trip_id = ?
      GROUP BY ea.person_id, ea.day_index
      ''',
          variables: [Variable<int>(tripId)],
          readsFrom: {_db.expenseAllocations, _db.expenses},
        )
        .get();
    final map = <int, Map<int, int>>{};
    for (final r in rows) {
      final pid = r.data['pid'] as int;
      final d = r.data['d'] as int;
      final s = r.data['s'] as int;
      map.putIfAbsent(pid, () => {})[d] = s;
    }
    return map;
  }

  Future<Map<String, dynamic>> buildExportMap(int tripId) async {
    final trip = await (_db.select(
      _db.trips,
    )..where((t) => t.id.equals(tripId))).getSingleOrNull();
    if (trip == null) throw ArgumentError('trip not found');

    final persons = await (_db.select(
      _db.persons,
    )..where((p) => p.tripId.equals(tripId))).get();
    final expenses = await (_db.select(
      _db.expenses,
    )..where((e) => e.tripId.equals(tripId))).get();
    final allocRows = await _db
        .customSelect(
          '''
      SELECT ea.id, ea.expense_id, ea.person_id, ea.day_index, ea.amount_minor
      FROM expense_allocations ea
      INNER JOIN expenses e ON e.id = ea.expense_id
      WHERE e.trip_id = ?
      ''',
          variables: [Variable<int>(tripId)],
          readsFrom: {_db.expenseAllocations, _db.expenses},
        )
        .get();

    final packing =
        await (_db.select(_db.tripPackingItems)
              ..where((t) => t.tripId.equals(tripId))
              ..orderBy([(t) => OrderingTerm(expression: t.sortOrder)]))
            .get();
    final checklist =
        await (_db.select(_db.tripChecklistItems)
              ..where((t) => t.tripId.equals(tripId))
              ..orderBy([(t) => OrderingTerm(expression: t.createdAtMillis)]))
            .get();
    final planDays =
        await (_db.select(_db.tripPlanDays)
              ..where((d) => d.tripId.equals(tripId))
              ..orderBy([(d) => OrderingTerm(expression: d.dayIndex)]))
            .get();
    final dayImages =
        await (_db.select(_db.tripPlanDayImages)
              ..where((d) => d.tripId.equals(tripId))
              ..orderBy([(d) => OrderingTerm(expression: d.sortOrder)]))
            .get();
    final settings = await (_db.select(
      _db.tripPlanSettings,
    )..where((s) => s.tripId.equals(tripId))).getSingleOrNull();

    return {
      'schemaVersion': 3,
      'exportedAt': DateTime.now().toUtc().toIso8601String(),
      'trip': {
        'id': trip.id,
        'clientUuid': trip.clientUuid,
        'name': trip.name,
        'startDateMillis': trip.startDateMillis,
        'endDateMillis': trip.endDateMillis,
        'currency': trip.currency,
        'totalBudgetMinor': trip.totalBudgetMinor,
        'planOutboundTravelMode': trip.planOutboundTravelMode,
        'planReturnTravelMode': trip.planReturnTravelMode,
        'planOutboundAtMillis': trip.planOutboundAtMillis,
        'planReturnAtMillis': trip.planReturnAtMillis,
      },
      'persons': [
        for (final p in persons)
          {
            'id': p.id,
            'name': p.name,
            'colorArgb': p.colorArgb,
            'sortOrder': p.sortOrder,
          },
      ],
      'expenses': [
        for (final e in expenses)
          {
            'id': e.id,
            'clientUuid': e.clientUuid,
            'title': e.title,
            'category': e.category,
            'amountMinor': e.amountMinor,
            'dayIndex': e.dayIndex,
            'payerPersonId': e.payerPersonId,
            'splitType': e.splitType,
            'selectedPersonIdsJson': e.selectedPersonIdsJson,
            'createdAtMillis': e.createdAtMillis,
          },
      ],
      'allocations': [
        for (final r in allocRows)
          {
            'id': r.data['id'],
            'expenseId': r.data['expense_id'],
            'personId': r.data['person_id'],
            'dayIndex': r.data['day_index'],
            'amountMinor': r.data['amount_minor'],
          },
      ],
      'plan': {
        'packingItems': [
          for (final p in packing)
            {
              'id': p.id,
              'name': p.name,
              'note': p.note,
              'isRequired': p.isRequired,
              'sortOrder': p.sortOrder,
              'createdAtMillis': p.createdAtMillis,
              'updatedAtMillis': p.updatedAtMillis,
            },
        ],
        'checklistItems': [
          for (final c in checklist)
            {
              'id': c.id,
              'packingItemId': c.packingItemId,
              'title': c.title,
              'dayIndex': c.dayIndex,
              'isChecked': c.isChecked,
              'remindAtMillis': c.remindAtMillis,
              'useDefaultReminder': c.useDefaultReminder,
              'createdAtMillis': c.createdAtMillis,
              'updatedAtMillis': c.updatedAtMillis,
            },
        ],
        'planDays': [
          for (final d in planDays)
            {
              'id': d.id,
              'dayIndex': d.dayIndex,
              'planText': d.planText,
              'travelMode': d.travelMode,
              'updatedAtMillis': d.updatedAtMillis,
            },
        ],
        'dayImages': [
          for (final d in dayImages)
            {
              'id': d.id,
              'dayIndex': d.dayIndex,
              'localPath': d.localPath,
              'sortOrder': d.sortOrder,
              'createdAtMillis': d.createdAtMillis,
            },
        ],
        'settings': settings == null
            ? null
            : {
                'defaultReminderEnabled': settings.defaultReminderEnabled,
                'defaultReminderHour': settings.defaultReminderHour,
                'defaultReminderMinute': settings.defaultReminderMinute,
                'updatedAtMillis': settings.updatedAtMillis,
              },
      },
    };
  }

  Future<String> exportJsonString(int tripId) async {
    final m = await buildExportMap(tripId);
    return const JsonEncoder.withIndent('  ').convert(m);
  }

  /// Multiple single-trip exports in one file ([schemaVersion] 2).
  Future<String> exportMultipleTripsJsonString(Iterable<int> tripIds) async {
    final list = <Map<String, dynamic>>[];
    for (final id in tripIds) {
      list.add(await buildExportMap(id));
    }
    return const JsonEncoder.withIndent('  ').convert({
      'schemaVersion': 2,
      'exportedAt': DateTime.now().toUtc().toIso8601String(),
      'trips': list,
    });
  }
}
