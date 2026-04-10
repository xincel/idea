import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:travel_budget_app/app_router.dart';
import 'package:travel_budget_app/app_providers.dart';
import 'package:travel_budget_app/core/auto_backup_service.dart';
import 'package:travel_budget_app/core/theme/app_theme.dart';
import 'package:travel_budget_app/core/app_language.dart';
import 'package:travel_budget_app/core/theme_prefs.dart';
import 'package:travel_budget_app/l10n/app_localizations.dart';

final goRouterProvider = Provider<GoRouter>((ref) => createRouter());

class TravelBudgetApp extends ConsumerWidget {
  const TravelBudgetApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(goRouterProvider);
    final localeAsync = ref.watch(appLocaleProvider);
    final themeModeAsync = ref.watch(appThemeModeProvider);
    final locale =
        localeAsync.valueOrNull ?? AppLanguage.zhHans.toFlutterLocale();
    final themeMode = themeModeAsync.valueOrNull ?? AppThemeMode.system;
    final l = lookupAppLocalizations(locale);
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final backup = AutoBackupService(
        ref.read(tripRepositoryProvider),
        ref.read(expenseRepositoryProvider),
      );
      await backup.runOnce();
    });
    return MaterialApp.router(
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
