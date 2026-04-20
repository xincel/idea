import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:travel_budget_app/core/database/trip_database_ids.dart';
import 'package:travel_budget_app/data/drift/database.dart';

String _sqliteFileName(String databaseId) =>
    'travel_budget_${databaseId.replaceAll(RegExp(r'[^a-zA-Z0-9_-]'), '_')}.sqlite';

/// Legacy flat DB before per-user files; renamed once to [kTripGuestDatabaseId].
Future<void> _migrateLegacyFlatDatabaseIfNeeded(Directory dir) async {
  final legacy = File(p.join(dir.path, 'travel_budget.sqlite'));
  final guest = File(p.join(dir.path, _sqliteFileName(kTripGuestDatabaseId)));
  if (await legacy.exists() && !await guest.exists()) {
    await legacy.rename(guest.path);
  }
}

/// First login: if this user has no file yet but guest has data, promote guest file.
Future<void> _promoteGuestDatabaseToUserIfNeeded(
  Directory dir,
  String databaseId,
) async {
  if (databaseId == kTripGuestDatabaseId) return;
  final guest = File(p.join(dir.path, _sqliteFileName(kTripGuestDatabaseId)));
  final user = File(p.join(dir.path, _sqliteFileName(databaseId)));
  if (await user.exists()) return;
  if (await guest.exists()) {
    await guest.rename(user.path);
  }
}

QueryExecutor _openConnection(String databaseId) {
  return LazyDatabase(() async {
    final dir = await getApplicationSupportDirectory();
    await _migrateLegacyFlatDatabaseIfNeeded(dir);
    if (databaseId != kTripGuestDatabaseId) {
      await _promoteGuestDatabaseToUserIfNeeded(dir, databaseId);
    }
    final path = p.join(dir.path, _sqliteFileName(databaseId));
    return NativeDatabase(File(path));
  });
}

/// Create the real on-device database for [databaseId] (`guest` or Supabase user id).
AppDatabase createAppDatabase({required String databaseId}) =>
    AppDatabase(_openConnection(databaseId));

/// Create an in-memory DB for unit/widget tests (native platforms).
AppDatabase openMemoryDatabase() => AppDatabase(NativeDatabase.memory());

/// Deletes the SQLite file set for [databaseId] (e.g. after "delete local data" on logout).
Future<void> deleteLocalAppDatabaseFile(String databaseId) async {
  if (databaseId == kTripGuestDatabaseId) return;
  final dir = await getApplicationSupportDirectory();
  final base = p.join(dir.path, _sqliteFileName(databaseId));
  for (final suffix in <String>['', '-wal', '-shm']) {
    final f = File('$base$suffix');
    if (await f.exists()) {
      await f.delete();
    }
  }
}

/// Removes the anonymous guest DB files after [migrateGuestTripsToUserIfNeeded] wiped it.
/// Call only after the guest [AppDatabase] has been closed.
Future<void> discardGuestDatabaseOnDiskIfPresent() async {
  final dir = await getApplicationSupportDirectory();
  final base = p.join(dir.path, _sqliteFileName(kTripGuestDatabaseId));
  for (final suffix in <String>['', '-wal', '-shm']) {
    final f = File('$base$suffix');
    if (await f.exists()) {
      await f.delete();
    }
  }
}
