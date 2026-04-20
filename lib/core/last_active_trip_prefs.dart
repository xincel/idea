import 'package:shared_preferences/shared_preferences.dart';

/// Remembers the last opened trip for app shortcuts (e.g. quick "record expense").
class LastActiveTripPrefs {
  LastActiveTripPrefs._();

  static const _key = 'last_active_trip_id_v1';

  static Future<void> saveTripId(int tripId) async {
    final p = await SharedPreferences.getInstance();
    await p.setInt(_key, tripId);
  }

  static Future<int?> readTripId() async {
    final p = await SharedPreferences.getInstance();
    return p.getInt(_key);
  }
}
