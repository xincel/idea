import 'package:drift/drift.dart';
import 'package:drift/wasm.dart';
import 'package:travel_budget_app/data/drift/database.dart';

QueryExecutor _openConnection() {
  return LazyDatabase(() async {
    final result = await WasmDatabase.open(
      databaseName: 'travel_budget',
      sqlite3Uri: Uri.parse('sqlite3.wasm'),
      driftWorkerUri: Uri.parse('drift_worker.js'),
    );
    return result.resolvedExecutor;
  });
}

/// Create the on-web database (WASM sqlite).
AppDatabase createAppDatabase() => AppDatabase(_openConnection());

/// Not implemented for web yet. (Your tests run on native.)
AppDatabase openMemoryDatabase() =>
    throw UnsupportedError('openMemoryDatabase is not implemented for web');
