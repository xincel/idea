import 'dart:io';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:travel_budget_app/data/repositories/expense_repository.dart';
import 'package:travel_budget_app/data/repositories/trip_repository.dart';

class AutoBackupService {
  AutoBackupService(this._tripRepo, this._expenseRepo);
  final TripRepository _tripRepo;
  final ExpenseRepository _expenseRepo;

  static const _kBackupFrequencyHours = 'backup_frequency_hours';

  static Future<int> loadFrequencyHours() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_kBackupFrequencyHours) ?? 24;
  }

  static Future<void> saveFrequencyHours(int hours) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_kBackupFrequencyHours, hours);
  }

  static Future<bool> shouldRunNow() async {
    final prefs = await SharedPreferences.getInstance();
    final last = prefs.getInt('backup_last_run_ms') ?? 0;
    final freq = await loadFrequencyHours();
    final now = DateTime.now().millisecondsSinceEpoch;
    return now - last >= Duration(hours: freq).inMilliseconds;
  }

  Future<void> runOnce() async {
    if (!await shouldRunNow()) return;
    final trips = await _tripRepo.watchTrips().first;
    if (trips.isEmpty) return;
    final ids = trips.map((e) => e.id);
    final json = await _expenseRepo.exportMultipleTripsJsonString(ids);
    final dir = await getApplicationDocumentsDirectory();
    final backupDir = Directory(p.join(dir.path, 'auto_backups'));
    if (!backupDir.existsSync()) {
      backupDir.createSync(recursive: true);
    }
    final file = File(
      p.join(
        backupDir.path,
        'travel_budget_auto_${DateTime.now().toIso8601String().replaceAll(':', '-')}.json',
      ),
    );
    await file.writeAsString(json);
    final files = backupDir.listSync().whereType<File>().toList()
      ..sort((a, b) => b.path.compareTo(a.path));
    for (var i = 20; i < files.length; i++) {
      files[i].deleteSync();
    }
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(
      'backup_last_run_ms',
      DateTime.now().millisecondsSinceEpoch,
    );
  }
}
