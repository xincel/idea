import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'dart:async';
import 'package:quick_actions/quick_actions.dart';
import 'package:travel_budget_app/core/last_active_trip_prefs.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:travel_budget_app/app_router.dart';
import 'package:travel_budget_app/app_providers.dart';
import 'package:travel_budget_app/core/app_language.dart';
import 'package:travel_budget_app/core/auth/auth_session_signal.dart';
import 'package:travel_budget_app/core/auto_backup_service.dart';
import 'package:travel_budget_app/core/database/guest_to_user_migration.dart';
import 'package:travel_budget_app/core/database/trip_database_ids.dart';
import 'package:travel_budget_app/core/sync/supabase_sync_service.dart';
import 'package:travel_budget_app/core/theme/app_theme.dart';
import 'package:travel_budget_app/core/theme_prefs.dart';
import 'package:travel_budget_app/l10n/app_localizations.dart';

final goRouterProvider = Provider<GoRouter>((ref) => createRouter());

/// Snackbars from auth/session listeners (no [BuildContext]).
final rootScaffoldMessengerKey = GlobalKey<ScaffoldMessengerState>();

class TravelBudgetApp extends ConsumerStatefulWidget {
  const TravelBudgetApp({super.key});

  @override
  ConsumerState<TravelBudgetApp> createState() => _TravelBudgetAppState();
}

class _TravelBudgetAppState extends ConsumerState<TravelBudgetApp> {
  Timer? _syncTimer;
  bool _quickActionsInitialized = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await migrateGuestTripsToUserIfNeeded(
        userDatabase: ref.read(databaseProvider),
        databaseId: ref.read(databaseUserIdKeyProvider),
      );
      final backup = AutoBackupService(
        ref.read(tripRepositoryProvider),
        ref.read(expenseRepositoryProvider),
      );
      await backup.runOnce();
      await ref.read(supabaseSyncServiceProvider).runOnce();
      await _setupQuickActionsIfNeeded();
    });
    _syncTimer = Timer.periodic(SupabaseSyncService.foregroundPeriodicInterval, (_) {
      ref.read(supabaseSyncServiceProvider).runOnce();
    });
  }

  @override
  void dispose() {
    _syncTimer?.cancel();
    super.dispose();
  }

  static const _kQuickRecordExpense = 'record_expense';

  Future<void> _setupQuickActionsIfNeeded() async {
    if (_quickActionsInitialized) return;
    if (kIsWeb) return;
    if (defaultTargetPlatform != TargetPlatform.android &&
        defaultTargetPlatform != TargetPlatform.iOS) {
      return;
    }
    _quickActionsInitialized = true;
    final locale = ref.read(appLocaleProvider).valueOrNull ??
        AppLanguage.zhHans.toFlutterLocale();
    final l = lookupAppLocalizations(locale);
    final qa = QuickActions();
    try {
      await qa.setShortcutItems(<ShortcutItem>[
        ShortcutItem(
          type: _kQuickRecordExpense,
          localizedTitle: l.shortcutRecordExpenseTitle,
        ),
      ]);
      await qa.initialize((shortcutType) async {
        if (shortcutType != _kQuickRecordExpense) return;
        final tripId = await LastActiveTripPrefs.readTripId();
        final router = ref.read(goRouterProvider);
        if (tripId != null) {
          router.go('/trip/$tripId/expense/new');
        } else {
          router.go('/');
        }
      });
    } catch (_) {
      _quickActionsInitialized = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<String>(databaseUserIdKeyProvider, (previous, next) {
      if (previous == next) return;
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        await migrateGuestTripsToUserIfNeeded(
          userDatabase: ref.read(databaseProvider),
          databaseId: next,
        );
        if (next != kTripGuestDatabaseId) {
          ref.read(supabaseSyncServiceProvider).scheduleSoon();
        }
      });
    });

    ref.listen<AsyncValue<AuthState?>>(authStateProvider, (prev, next) {
      final prevUser = prev?.valueOrNull?.session?.user;
      final nextUser = next.valueOrNull?.session?.user;
      if (prevUser?.id != nextUser?.id) {
        ref.invalidate(vipActiveProvider);
        ref.invalidate(vipUntilProvider);
      }
      final prevVerifiedId =
          prevUser != null && prevUser.emailConfirmedAt != null
              ? prevUser.id
              : null;
      final nextVerifiedId =
          nextUser != null && nextUser.emailConfirmedAt != null
              ? nextUser.id
              : null;
      if (prevVerifiedId != nextVerifiedId && nextVerifiedId != null) {
        ref.read(supabaseSyncServiceProvider).runOnce();
      }

      final hadUser = prevUser != null;
      final hasUser = nextUser != null;
      if (hadUser && !hasUser) {
        if (AuthSessionSignal.consumeExplicitLogout()) {
          return;
        }
        WidgetsBinding.instance.addPostFrameCallback((_) {
          final messenger = rootScaffoldMessengerKey.currentState;
          if (messenger == null) return;
          final locale = ref.read(appLocaleProvider).valueOrNull ??
              AppLanguage.zhHans.toFlutterLocale();
          final l = lookupAppLocalizations(locale);
          messenger.showSnackBar(
            SnackBar(content: Text(l.authSessionExpiredSnack)),
          );
        });
      }
    });

    final router = ref.watch(goRouterProvider);
    final localeAsync = ref.watch(appLocaleProvider);
    final themeModeAsync = ref.watch(appThemeModeProvider);
    final locale =
        localeAsync.valueOrNull ?? AppLanguage.zhHans.toFlutterLocale();
    final themeMode = themeModeAsync.valueOrNull ?? AppThemeMode.system;
    final l = lookupAppLocalizations(locale);
    return MaterialApp.router(
      scaffoldMessengerKey: rootScaffoldMessengerKey,
      title: l.appTitle,
      debugShowCheckedModeBanner: false,
      theme: buildLightTheme(),
      darkTheme: buildDarkTheme(),
      themeMode: themeMode.toThemeMode(),
      routerConfig: router,
      locale: locale,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
    );
  }
}
