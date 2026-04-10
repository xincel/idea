import 'dart:ui' as ui;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:travel_budget_app/data/drift/app_database_factory.dart';
import 'package:travel_budget_app/data/drift/database.dart';
import 'package:travel_budget_app/data/repositories/expense_repository.dart';
import 'package:travel_budget_app/data/repositories/trip_plan_repository.dart';
import 'package:travel_budget_app/data/repositories/trip_repository.dart';
import 'package:travel_budget_app/core/app_language.dart';
import 'package:travel_budget_app/core/language_prefs.dart';
import 'package:travel_budget_app/core/theme_prefs.dart';

final databaseProvider = Provider<AppDatabase>((ref) {
  final db = createAppDatabase();
  ref.onDispose(db.close);
  return db;
});

final tripRepositoryProvider = Provider<TripRepository>(
  (ref) => TripRepository(ref.watch(databaseProvider)),
);

final expenseRepositoryProvider = Provider<ExpenseRepository>(
  (ref) => ExpenseRepository(ref.watch(databaseProvider)),
);

final tripPlanRepositoryProvider = Provider<TripPlanRepository>(
  (ref) => TripPlanRepository(ref.watch(databaseProvider)),
);

final tripsListProvider = StreamProvider<List<Trip>>(
  (ref) => ref.watch(tripRepositoryProvider).watchTrips(),
);

final tripStreamProvider = StreamProvider.family<Trip?, int>(
  (ref, id) => ref.watch(tripRepositoryProvider).watchTrip(id),
);

final personsStreamProvider = StreamProvider.family<List<Person>, int>(
  (ref, tripId) => ref.watch(tripRepositoryProvider).watchPersons(tripId),
);

final expensesStreamProvider = StreamProvider.family<List<Expense>, int>(
  (ref, tripId) => ref.watch(expenseRepositoryProvider).watchExpenses(tripId),
);

final tripSpentProvider = Provider.family<int, int>((ref, tripId) {
  final async = ref.watch(expensesStreamProvider(tripId));
  final list = async.valueOrNull ?? [];
  return list.fold<int>(0, (s, e) => s + e.amountMinor);
});

/// Sum of recorded expense amounts per trip day index (actual bills).
final expenseBillTotalsByDayProvider =
    Provider.family<Map<int, int>, int>((ref, tripId) {
      final list = ref.watch(expensesStreamProvider(tripId)).valueOrNull ?? [];
      final map = <int, int>{};
      for (final e in list) {
        map[e.dayIndex] = (map[e.dayIndex] ?? 0) + e.amountMinor;
      }
      return map;
    });

/// personId -> dayIndex -> sum of expense amounts where this person was payer.
final payerPaidByDayMatrixProvider =
    Provider.family<Map<int, Map<int, int>>, int>((ref, tripId) {
      final list = ref.watch(expensesStreamProvider(tripId)).valueOrNull ?? [];
      final map = <int, Map<int, int>>{};
      for (final e in list) {
        map.putIfAbsent(e.payerPersonId, () => {});
        final d = map[e.payerPersonId]!;
        d[e.dayIndex] = (d[e.dayIndex] ?? 0) + e.amountMinor;
      }
      return map;
    });

final sumByPersonProvider = FutureProvider.autoDispose
    .family<Map<int, int>, int>((ref, tripId) async {
      ref.watch(expensesStreamProvider(tripId));
      return ref.read(expenseRepositoryProvider).sumByPerson(tripId);
    });

final sumByDayProvider = FutureProvider.autoDispose.family<Map<int, int>, int>((
  ref,
  tripId,
) async {
  ref.watch(expensesStreamProvider(tripId));
  return ref.read(expenseRepositoryProvider).sumByDay(tripId);
});

final matrixSumsProvider = FutureProvider.autoDispose
    .family<Map<int, Map<int, int>>, int>((ref, tripId) async {
      ref.watch(expensesStreamProvider(tripId));
      return ref.read(expenseRepositoryProvider).matrixSums(tripId);
    });

final consistencyIssuesCountProvider = FutureProvider.autoDispose
    .family<int, int>((ref, tripId) async {
      ref.watch(expensesStreamProvider(tripId));
      final issues = await ref
          .read(expenseRepositoryProvider)
          .consistencyIssues(tripId);
      return issues.length;
    });

final packingItemsStreamProvider =
    StreamProvider.family<List<TripPackingItem>, int>(
      (ref, tripId) =>
          ref.watch(tripPlanRepositoryProvider).watchPackingItems(tripId),
    );

final checklistItemsStreamProvider =
    StreamProvider.family<List<TripChecklistItem>, int>(
      (ref, tripId) =>
          ref.watch(tripPlanRepositoryProvider).watchChecklistItems(tripId),
    );

final planDaysStreamProvider = StreamProvider.family<List<TripPlanDay>, int>(
  (ref, tripId) => ref.watch(tripPlanRepositoryProvider).watchPlanDays(tripId),
);

final dayImagesStreamProvider =
    StreamProvider.family<List<TripPlanDayImage>, ({int tripId, int dayIndex})>(
      (ref, args) => ref
          .watch(tripPlanRepositoryProvider)
          .watchDayImages(args.tripId, args.dayIndex),
    );

final planSettingsStreamProvider = StreamProvider.family<TripPlanSetting?, int>(
  (ref, tripId) =>
      ref.watch(tripPlanRepositoryProvider).watchPlanSettings(tripId),
);

/// Current app locale:
/// - user preference from `SharedPreferences` (if exists)
/// - otherwise fall back to system language
/// - otherwise default to Simplified Chinese.
final appLocaleProvider = FutureProvider<ui.Locale>((ref) async {
  final saved = await LanguagePrefs.loadLanguage();
  if (saved != null) return saved.toFlutterLocale();
  final systemLocale = ui.PlatformDispatcher.instance.locale;
  final lang = AppLanguageResolver.fromSystemLocale(systemLocale);
  return lang.toFlutterLocale();
});

final appThemeModeProvider = FutureProvider<AppThemeMode>((ref) async {
  return ThemePrefs.loadThemeMode();
});
