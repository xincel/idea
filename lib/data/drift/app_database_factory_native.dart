import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:travel_budget_app/data/drift/database.dart';

QueryExecutor _openConnection() {
  return LazyDatabase(() async {
    final dir = await getApplicationSupportDirectory();
    final file = File(p.join(dir.path, 'travel_budget.sqlite'));
    return NativeDatabase(file);
  });
}

/// Create the real on-device database (native platforms).
AppDatabase createAppDatabase() => AppDatabase(_openConnection());

/// Create an in-memory DB for unit/widget tests (native platforms).
AppDatabase openMemoryDatabase() => AppDatabase(NativeDatabase.memory());
