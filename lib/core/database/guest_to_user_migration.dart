import 'package:travel_budget_app/core/database/trip_database_ids.dart';
import 'package:travel_budget_app/core/trip_sync_source.dart';
import 'package:travel_budget_app/data/drift/app_database_factory.dart';
import 'package:travel_budget_app/data/drift/database.dart';
import 'package:travel_budget_app/data/repositories/expense_repository.dart';
import 'package:travel_budget_app/data/repositories/trip_repository.dart';
import 'package:flutter/foundation.dart' show debugPrint;

/// Removes all trip rows (and dependent rows via FK cascade) from [db].
Future<void> wipeGuestTripTables(AppDatabase db) async {
  await db.customStatement('PRAGMA foreign_keys = ON');
  await db.customStatement('DELETE FROM trips');
}

/// Copies trips from the anonymous [kTripGuestDatabaseId] DB into the signed-in
/// user's DB when the user store is empty.
///
/// Needed because [databaseUserIdKeyProvider] switches the on-disk DB name on
/// login: guest data would otherwise stay in `guest` while the UI reads `user`.
/// Native also renames `guest.sqlite` → `user.sqlite` when possible; this path
/// covers Web WASM and edge cases where the user file already existed empty.
///
/// After a successful copy, the guest DB is wiped so a later logout/login cannot
/// merge stale guest edits or duplicate migrated trips.
Future<void> migrateGuestTripsToUserIfNeeded({
  required AppDatabase userDatabase,
  required String databaseId,
}) async {
  if (databaseId == kTripGuestDatabaseId) return;

  final userTrips = await (userDatabase.select(userDatabase.trips)
        ..where((t) => t.deletedAtMillis.isNull()))
      .get();
  if (userTrips.isNotEmpty) return;

  final guestDb = createAppDatabase(databaseId: kTripGuestDatabaseId);
  var clearedGuest = false;
  try {
    final guestTrips = await (guestDb.select(guestDb.trips)
          ..where((t) => t.deletedAtMillis.isNull()))
        .get();
    if (guestTrips.isEmpty) return;

    final json = await ExpenseRepository(guestDb).exportMultipleTripsJsonString(
      guestTrips.map((t) => t.id),
    );
    await TripRepository(userDatabase).importTripsFromExportJson(
      json,
      tripSourceForNewTrip: TripSyncSource.cloud,
    );
    await wipeGuestTripTables(guestDb);
    clearedGuest = true;
    debugPrint(
      '[guest_migration] copied ${guestTrips.length} trip(s) from guest to user $databaseId; guest store cleared',
    );
  } finally {
    await guestDb.close();
  }
  if (clearedGuest) {
    await discardGuestDatabaseOnDiskIfPresent();
  }
}
