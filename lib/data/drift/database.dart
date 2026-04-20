import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

part 'database.g.dart';

class Trips extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get syncId => text().nullable()();
  TextColumn get clientUuid => text()();
  TextColumn get name => text()();
  IntColumn get startDateMillis => integer()();
  IntColumn get endDateMillis => integer()();
  TextColumn get currency => text().withDefault(const Constant('CNY'))();
  IntColumn get totalBudgetMinor => integer().nullable()();
  /// Whole-trip plan: transport for outbound leg (see plan_travel_modes keys).
  TextColumn get planOutboundTravelMode => text().nullable()();
  /// Whole-trip plan: transport for return leg.
  TextColumn get planReturnTravelMode => text().nullable()();
  /// Whole-trip plan: outbound date-time (epoch millis).
  IntColumn get planOutboundAtMillis => integer().nullable()();
  /// Whole-trip plan: return date-time (epoch millis).
  IntColumn get planReturnAtMillis => integer().nullable()();
  IntColumn get updatedAtMillis => integer().withDefault(const Constant(0))();
  IntColumn get deletedAtMillis => integer().nullable()();
  /// 0 = created here; 1 = imported JSON; 2 = joined via invite (协作). All may sync when signed in.
  IntColumn get tripSource => integer().withDefault(const Constant(0))();
}

class Persons extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get syncId => text().nullable()();
  IntColumn get tripId =>
      integer().references(Trips, #id, onDelete: KeyAction.cascade)();
  TextColumn get name => text()();
  IntColumn get colorArgb =>
      integer().withDefault(const Constant(0xFF0D9488))();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();
  IntColumn get updatedAtMillis => integer().withDefault(const Constant(0))();
  IntColumn get deletedAtMillis => integer().nullable()();
}

class Expenses extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get syncId => text().nullable()();
  IntColumn get tripId =>
      integer().references(Trips, #id, onDelete: KeyAction.cascade)();
  TextColumn get clientUuid => text()();
  TextColumn get title => text()();
  TextColumn get category => text()();
  IntColumn get amountMinor => integer()();
  IntColumn get dayIndex => integer()();
  IntColumn get payerPersonId => integer()();

  /// 0 = all trip members that day, 1 = selected ids in JSON, 2 = payer only
  IntColumn get splitType => integer()();
  TextColumn get selectedPersonIdsJson => text().nullable()();
  IntColumn get createdAtMillis => integer()();
  IntColumn get updatedAtMillis => integer()();
  IntColumn get deletedAtMillis => integer().nullable()();
  /// Supabase auth user id (UUID string) who last changed this row; synced for collaboration.
  TextColumn get updatedByUserId => text().nullable()();
}

class ExpenseAllocations extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get expenseId =>
      integer().references(Expenses, #id, onDelete: KeyAction.cascade)();
  IntColumn get personId => integer()();
  IntColumn get dayIndex => integer()();
  IntColumn get amountMinor => integer()();
}

class TripPackingItems extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get tripId =>
      integer().references(Trips, #id, onDelete: KeyAction.cascade)();
  TextColumn get name => text()();
  TextColumn get note => text().nullable()();
  BoolColumn get isRequired => boolean().withDefault(const Constant(false))();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();
  IntColumn get createdAtMillis => integer()();
  IntColumn get updatedAtMillis => integer()();
}

class TripChecklistItems extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get tripId =>
      integer().references(Trips, #id, onDelete: KeyAction.cascade)();
  IntColumn get packingItemId => integer().nullable()();
  TextColumn get title => text()();
  IntColumn get dayIndex => integer().nullable()();
  BoolColumn get isChecked => boolean().withDefault(const Constant(false))();
  IntColumn get remindAtMillis => integer().nullable()();
  BoolColumn get useDefaultReminder =>
      boolean().withDefault(const Constant(false))();
  IntColumn get createdAtMillis => integer()();
  IntColumn get updatedAtMillis => integer()();
}

class TripPlanDays extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get syncId => text().nullable()();
  TextColumn get clientUuid => text().withDefault(const Constant(''))();
  IntColumn get tripId =>
      integer().references(Trips, #id, onDelete: KeyAction.cascade)();
  IntColumn get dayIndex => integer()();
  TextColumn get planText => text().nullable()();
  /// Legacy per-day field; unused in UI — prefer [Trips.planOutboundTravelMode] / [Trips.planReturnTravelMode].
  TextColumn get travelMode => text().nullable()();
  IntColumn get updatedAtMillis => integer()();
  IntColumn get deletedAtMillis => integer().nullable()();
}

class TripPlanDayImages extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get tripId =>
      integer().references(Trips, #id, onDelete: KeyAction.cascade)();
  IntColumn get dayIndex => integer()();
  TextColumn get localPath => text()();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();
  IntColumn get createdAtMillis => integer()();
}

class TripPlanSettings extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get syncId => text().nullable()();
  IntColumn get tripId =>
      integer().references(Trips, #id, onDelete: KeyAction.cascade)();
  BoolColumn get defaultReminderEnabled =>
      boolean().withDefault(const Constant(false))();
  IntColumn get defaultReminderHour =>
      integer().withDefault(const Constant(20))();
  IntColumn get defaultReminderMinute =>
      integer().withDefault(const Constant(0))();
  IntColumn get updatedAtMillis => integer()();
}

@DriftDatabase(
  tables: [
    Trips,
    Persons,
    Expenses,
    ExpenseAllocations,
    TripPackingItems,
    TripChecklistItems,
    TripPlanDays,
    TripPlanDayImages,
    TripPlanSettings,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.executor);

  @override
  int get schemaVersion => 9;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (Migrator m) async => m.createAll(),
    onUpgrade: (Migrator m, int from, int to) async {
      if (from < 2) {
        await m.createTable(tripPackingItems);
        await m.createTable(tripChecklistItems);
        await m.createTable(tripPlanDays);
        await m.createTable(tripPlanDayImages);
        await m.createTable(tripPlanSettings);
      }
      if (from < 3) {
        await m.addColumn(tripPlanDays, tripPlanDays.travelMode);
      }
      if (from < 4) {
        await m.addColumn(trips, trips.planOutboundTravelMode);
        await m.addColumn(trips, trips.planReturnTravelMode);
      }
      if (from < 5) {
        await m.addColumn(trips, trips.planOutboundAtMillis);
        await m.addColumn(trips, trips.planReturnAtMillis);
      }
      if (from < 6) {
        Future<bool> hasColumn(String table, String column) async {
          final rows = await customSelect('PRAGMA table_info($table)').get();
          for (final r in rows) {
            if ((r.data['name'] as String?) == column) return true;
          }
          return false;
        }

        if (!await hasColumn('trips', 'sync_id')) {
          await m.addColumn(trips, trips.syncId);
        }
        if (!await hasColumn('trips', 'deleted_at_millis')) {
          await m.addColumn(trips, trips.deletedAtMillis);
        }
        if (!await hasColumn('persons', 'sync_id')) {
          await m.addColumn(persons, persons.syncId);
        }
        if (!await hasColumn('persons', 'deleted_at_millis')) {
          await m.addColumn(persons, persons.deletedAtMillis);
        }
        if (!await hasColumn('expenses', 'sync_id')) {
          await m.addColumn(expenses, expenses.syncId);
        }
        if (!await hasColumn('expenses', 'deleted_at_millis')) {
          await m.addColumn(expenses, expenses.deletedAtMillis);
        }
        if (!await hasColumn('persons', 'updated_at_millis')) {
          await customStatement(
            'ALTER TABLE persons ADD COLUMN updated_at_millis INTEGER NOT NULL DEFAULT 0',
          );
        }
        if (!await hasColumn('expenses', 'updated_at_millis')) {
          await customStatement(
            'ALTER TABLE expenses ADD COLUMN updated_at_millis INTEGER NOT NULL DEFAULT 0',
          );
        }
      }
      if (from < 7) {
        Future<bool> hasTripSourceColumn() async {
          final rows = await customSelect('PRAGMA table_info(trips)').get();
          for (final r in rows) {
            if ((r.data['name'] as String?) == 'trip_source') return true;
          }
          return false;
        }

        if (!await hasTripSourceColumn()) {
          await m.addColumn(trips, trips.tripSource);
        }
      }
      if (from < 8) {
        await m.addColumn(expenses, expenses.updatedByUserId);
      }
      if (from < 9) {
        await m.addColumn(tripPlanDays, tripPlanDays.syncId);
        await m.addColumn(tripPlanDays, tripPlanDays.clientUuid);
        await m.addColumn(tripPlanDays, tripPlanDays.deletedAtMillis);
        await m.addColumn(tripPlanSettings, tripPlanSettings.syncId);
        final uuid = const Uuid();
        await transaction(() async {
          final days = await select(tripPlanDays).get();
          for (final row in days) {
            if (row.syncId != null && row.syncId!.isNotEmpty) continue;
            await (update(tripPlanDays)..where((d) => d.id.equals(row.id))).write(
              TripPlanDaysCompanion(
                syncId: Value(uuid.v4()),
                clientUuid: const Value(''),
              ),
            );
          }
          final settingsRows = await select(tripPlanSettings).get();
          for (final row in settingsRows) {
            if (row.syncId != null && row.syncId!.isNotEmpty) continue;
            await (update(tripPlanSettings)
                  ..where((s) => s.id.equals(row.id)))
                .write(
              TripPlanSettingsCompanion(syncId: Value(uuid.v4())),
            );
          }
        });
      }
    },
  );
}
