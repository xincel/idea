import 'package:drift/drift.dart';
import 'package:drift/wasm.dart';
import 'package:travel_budget_app/core/database/trip_database_ids.dart';
import 'package:travel_budget_app/data/drift/database.dart';

QueryExecutor _openConnection(String databaseId) {
  final safeId = databaseId.replaceAll(RegExp(r'[^a-zA-Z0-9_-]'), '_');
  return LazyDatabase(() async {
    final result = await WasmDatabase.open(
      databaseName: 'travel_budget_$safeId',
      sqlite3Uri: Uri.parse('sqlite3.wasm'),
      driftWorkerUri: Uri.parse('drift_worker.js'),
    );
    return result.resolvedExecutor;
  });
}

AppDatabase createAppDatabase({required String databaseId}) =>
    AppDatabase(_openConnection(databaseId));

AppDatabase openMemoryDatabase() =>
    throw UnsupportedError('openMemoryDatabase is not implemented for web');

/// Web WASM storage is opaque; best-effort no-op.
Future<void> deleteLocalAppDatabaseFile(String databaseId) async {
  if (databaseId == kTripGuestDatabaseId) return;
}

/// Guest data is cleared via SQL on WASM; there is no separate file to delete.
Future<void> discardGuestDatabaseOnDiskIfPresent() async {}
