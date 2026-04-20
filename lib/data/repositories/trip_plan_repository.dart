import 'package:drift/drift.dart';
import 'package:travel_budget_app/data/drift/database.dart';
import 'package:uuid/uuid.dart';

class TripPlanRepository {
  TripPlanRepository(this._db, {this.onDataChanged});

  final AppDatabase _db;
  final void Function()? onDataChanged;

  void _notify() => onDataChanged?.call();

  Stream<List<TripPackingItem>> watchPackingItems(int tripId) {
    return (_db.select(_db.tripPackingItems)
          ..where((t) => t.tripId.equals(tripId))
          ..orderBy([(t) => OrderingTerm(expression: t.sortOrder)]))
        .watch();
  }

  Future<int> addPackingItem({
    required int tripId,
    required String name,
    String? note,
    bool isRequired = false,
  }) async {
    final now = DateTime.now().millisecondsSinceEpoch;
    final maxOrder = await _db
        .customSelect(
          'SELECT COALESCE(MAX(sort_order), -1) AS m FROM trip_packing_items WHERE trip_id = ?',
          variables: [Variable<int>(tripId)],
          readsFrom: {_db.tripPackingItems},
        )
        .getSingle();
    final next = (maxOrder.data['m'] as int) + 1;
    return _db
        .into(_db.tripPackingItems)
        .insert(
          TripPackingItemsCompanion.insert(
            tripId: tripId,
            name: name.trim(),
            note: Value((note ?? '').trim().isEmpty ? null : note!.trim()),
            isRequired: Value(isRequired),
            sortOrder: Value(next),
            createdAtMillis: now,
            updatedAtMillis: now,
          ),
        );
  }

  Future<void> addPackingItemsBatch({
    required int tripId,
    required List<({String name, bool isRequired})> items,
  }) async {
    if (items.isEmpty) return;
    final now = DateTime.now().millisecondsSinceEpoch;
    final maxOrder = await _db
        .customSelect(
          'SELECT COALESCE(MAX(sort_order), -1) AS m FROM trip_packing_items WHERE trip_id = ?',
          variables: [Variable<int>(tripId)],
          readsFrom: {_db.tripPackingItems},
        )
        .getSingle();
    var next = (maxOrder.data['m'] as int) + 1;
    for (final item in items) {
      final name = item.name.trim();
      if (name.isEmpty) continue;
      await _db
          .into(_db.tripPackingItems)
          .insert(
            TripPackingItemsCompanion.insert(
              tripId: tripId,
              name: name,
              isRequired: Value(item.isRequired),
              sortOrder: Value(next++),
              createdAtMillis: now,
              updatedAtMillis: now,
            ),
          );
    }
  }

  Future<void> updatePackingItem({
    required int id,
    required String name,
    String? note,
    bool? isRequired,
  }) {
    return (_db.update(
      _db.tripPackingItems,
    )..where((t) => t.id.equals(id))).write(
      TripPackingItemsCompanion(
        name: Value(name.trim()),
        note: Value((note ?? '').trim().isEmpty ? null : note!.trim()),
        isRequired: isRequired == null
            ? const Value.absent()
            : Value(isRequired),
        updatedAtMillis: Value(DateTime.now().millisecondsSinceEpoch),
      ),
    );
  }

  Future<void> deletePackingItem(int id) {
    return (_db.delete(
      _db.tripPackingItems,
    )..where((t) => t.id.equals(id))).go();
  }

  Stream<List<TripChecklistItem>> watchChecklistItems(int tripId) {
    return (_db.select(_db.tripChecklistItems)
          ..where((t) => t.tripId.equals(tripId))
          ..orderBy([(t) => OrderingTerm(expression: t.createdAtMillis)]))
        .watch();
  }

  Future<int> addChecklistItem({
    required int tripId,
    required String title,
    int? dayIndex,
    int? packingItemId,
    int? remindAtMillis,
    bool useDefaultReminder = false,
  }) {
    final now = DateTime.now().millisecondsSinceEpoch;
    return _db
        .into(_db.tripChecklistItems)
        .insert(
          TripChecklistItemsCompanion.insert(
            tripId: tripId,
            packingItemId: Value(packingItemId),
            title: title.trim(),
            dayIndex: Value(dayIndex),
            isChecked: const Value(false),
            remindAtMillis: Value(remindAtMillis),
            useDefaultReminder: Value(useDefaultReminder),
            createdAtMillis: now,
            updatedAtMillis: now,
          ),
        );
  }

  Future<void> updateChecklistItem({
    required int id,
    String? title,
    int? dayIndex,
    int? remindAtMillis,
    bool? isChecked,
    bool? useDefaultReminder,
  }) {
    return (_db.update(
      _db.tripChecklistItems,
    )..where((t) => t.id.equals(id))).write(
      TripChecklistItemsCompanion(
        title: title == null ? const Value.absent() : Value(title.trim()),
        dayIndex: dayIndex == null ? const Value.absent() : Value(dayIndex),
        remindAtMillis: Value(remindAtMillis),
        isChecked: isChecked == null ? const Value.absent() : Value(isChecked),
        useDefaultReminder: useDefaultReminder == null
            ? const Value.absent()
            : Value(useDefaultReminder),
        updatedAtMillis: Value(DateTime.now().millisecondsSinceEpoch),
      ),
    );
  }

  Future<void> deleteChecklistItem(int id) {
    return (_db.delete(
      _db.tripChecklistItems,
    )..where((t) => t.id.equals(id))).go();
  }

  Future<void> generateChecklistFromPackingItems(int tripId) async {
    final trip = await (_db.select(
      _db.trips,
    )..where((t) => t.id.equals(tripId))).getSingleOrNull();
    if (trip == null) return;
    final packing = await (_db.select(
      _db.tripPackingItems,
    )..where((t) => t.tripId.equals(tripId))).get();
    if (packing.isEmpty) {
      await (_db.delete(
        _db.tripChecklistItems,
      )..where((t) => t.tripId.equals(tripId))).go();
      return;
    }
    final existing = await (_db.select(
      _db.tripChecklistItems,
    )..where((t) => t.tripId.equals(tripId))).get();
    final existingByPacking = <int, TripChecklistItem>{};
    for (final e in existing) {
      final ref = e.packingItemId;
      if (ref == null) continue;
      existingByPacking[ref] = e;
    }
    final requiredIds = packing
        .where((p) => p.isRequired)
        .map((p) => p.id)
        .toSet();

    for (final e in existing) {
      if (e.packingItemId == null || !requiredIds.contains(e.packingItemId)) {
        await deleteChecklistItem(e.id);
      }
    }

    final start = DateTime.fromMillisecondsSinceEpoch(trip.startDateMillis);
    final defaultAt = DateTime(
      start.year,
      start.month,
      start.day,
    ).subtract(const Duration(days: 1)).add(const Duration(hours: 20));

    for (final item in packing.where((p) => p.isRequired)) {
      final existed = existingByPacking[item.id];
      if (existed != null) {
        if (existed.title != item.name) {
          await updateChecklistItem(id: existed.id, title: item.name);
        }
        continue;
      }
      await addChecklistItem(
        tripId: tripId,
        title: item.name,
        packingItemId: item.id,
        remindAtMillis: defaultAt.millisecondsSinceEpoch,
        useDefaultReminder: true,
      );
    }
  }

  Stream<List<TripPlanDay>> watchPlanDays(int tripId) {
    return (_db.select(_db.tripPlanDays)
          ..where(
            (d) => d.tripId.equals(tripId) & d.deletedAtMillis.isNull(),
          )
          ..orderBy([(d) => OrderingTerm(expression: d.dayIndex)]))
        .watch();
  }

  Future<void> upsertPlanDayText({
    required int tripId,
    required int dayIndex,
    required String planText,
  }) async {
    final now = DateTime.now().millisecondsSinceEpoch;
    final existed =
        await (_db.select(_db.tripPlanDays)..where(
              (d) =>
                  d.tripId.equals(tripId) &
                  d.dayIndex.equals(dayIndex) &
                  d.deletedAtMillis.isNull(),
            ))
            .getSingleOrNull();
    if (existed == null) {
      final uuid = const Uuid().v4();
      await _db
          .into(_db.tripPlanDays)
          .insert(
            TripPlanDaysCompanion.insert(
              tripId: tripId,
              dayIndex: dayIndex,
              syncId: Value(uuid),
              clientUuid: const Value(''),
              planText: Value(planText),
              updatedAtMillis: now,
              deletedAtMillis: const Value.absent(),
            ),
          );
      _notify();
      return;
    }
    await (_db.update(
      _db.tripPlanDays,
    )..where((d) => d.id.equals(existed.id))).write(
      TripPlanDaysCompanion(
        planText: Value(planText),
        updatedAtMillis: Value(now),
        deletedAtMillis: const Value(null),
      ),
    );
    _notify();
  }

  Future<void> clearPlanDayText({
    required int tripId,
    required int dayIndex,
  }) async {
    final existed =
        await (_db.select(_db.tripPlanDays)..where(
              (d) =>
                  d.tripId.equals(tripId) &
                  d.dayIndex.equals(dayIndex) &
                  d.deletedAtMillis.isNull(),
            ))
            .getSingleOrNull();
    if (existed == null) return;
    final now = DateTime.now().millisecondsSinceEpoch;
    await (_db.update(
      _db.tripPlanDays,
    )..where((d) => d.id.equals(existed.id))).write(
      TripPlanDaysCompanion(
        planText: const Value(null),
        deletedAtMillis: Value(now),
        updatedAtMillis: Value(now),
      ),
    );
    _notify();
  }

  Stream<List<TripPlanDayImage>> watchDayImages(int tripId, int dayIndex) {
    return (_db.select(_db.tripPlanDayImages)
          ..where((i) => i.tripId.equals(tripId) & i.dayIndex.equals(dayIndex))
          ..orderBy([(i) => OrderingTerm(expression: i.sortOrder)]))
        .watch();
  }

  Future<void> addDayImage({
    required int tripId,
    required int dayIndex,
    required String localPath,
  }) async {
    final maxOrder = await _db
        .customSelect(
          'SELECT COALESCE(MAX(sort_order), -1) AS m FROM trip_plan_day_images WHERE trip_id = ? AND day_index = ?',
          variables: [Variable<int>(tripId), Variable<int>(dayIndex)],
          readsFrom: {_db.tripPlanDayImages},
        )
        .getSingle();
    final next = (maxOrder.data['m'] as int) + 1;
    await _db
        .into(_db.tripPlanDayImages)
        .insert(
          TripPlanDayImagesCompanion.insert(
            tripId: tripId,
            dayIndex: dayIndex,
            localPath: localPath,
            sortOrder: Value(next),
            createdAtMillis: DateTime.now().millisecondsSinceEpoch,
          ),
        );
    _notify();
  }

  Future<void> deleteDayImage(int imageId) async {
    await (_db.delete(
      _db.tripPlanDayImages,
    )..where((i) => i.id.equals(imageId))).go();
    _notify();
  }

  Future<void> moveDayImage({
    required int imageId,
    required int tripId,
    required int dayIndex,
    required bool moveRight,
  }) async {
    final images = await (_db.select(_db.tripPlanDayImages)
          ..where((i) => i.tripId.equals(tripId) & i.dayIndex.equals(dayIndex))
          ..orderBy([(i) => OrderingTerm(expression: i.sortOrder)]))
        .get();
    final idx = images.indexWhere((e) => e.id == imageId);
    if (idx < 0) return;
    final target = moveRight ? idx + 1 : idx - 1;
    if (target < 0 || target >= images.length) return;
    final a = images[idx];
    final b = images[target];
    await (_db.update(_db.tripPlanDayImages)..where((i) => i.id.equals(a.id)))
        .write(TripPlanDayImagesCompanion(sortOrder: Value(b.sortOrder)));
    await (_db.update(_db.tripPlanDayImages)..where((i) => i.id.equals(b.id)))
        .write(TripPlanDayImagesCompanion(sortOrder: Value(a.sortOrder)));
    _notify();
  }

  Stream<TripPlanSetting?> watchPlanSettings(int tripId) {
    return (_db.select(
      _db.tripPlanSettings,
    )..where((s) => s.tripId.equals(tripId))).watchSingleOrNull();
  }

  Future<void> upsertPlanSettings({
    required int tripId,
    required bool defaultReminderEnabled,
    required int defaultReminderHour,
    required int defaultReminderMinute,
  }) async {
    final now = DateTime.now().millisecondsSinceEpoch;
    final existed = await (_db.select(
      _db.tripPlanSettings,
    )..where((s) => s.tripId.equals(tripId))).getSingleOrNull();
    if (existed == null) {
      await _db
          .into(_db.tripPlanSettings)
          .insert(
            TripPlanSettingsCompanion.insert(
              tripId: tripId,
              syncId: Value(const Uuid().v4()),
              defaultReminderEnabled: Value(defaultReminderEnabled),
              defaultReminderHour: Value(defaultReminderHour),
              defaultReminderMinute: Value(defaultReminderMinute),
              updatedAtMillis: now,
            ),
          );
      _notify();
      return;
    }
    await (_db.update(
      _db.tripPlanSettings,
    )..where((s) => s.id.equals(existed.id))).write(
      TripPlanSettingsCompanion(
        defaultReminderEnabled: Value(defaultReminderEnabled),
        defaultReminderHour: Value(defaultReminderHour),
        defaultReminderMinute: Value(defaultReminderMinute),
        updatedAtMillis: Value(now),
      ),
    );
    _notify();
  }
}
