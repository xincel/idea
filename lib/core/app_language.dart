import 'dart:ui' as ui;

/// Application languages supported by this app.
enum AppLanguage { zhHans, zhHant, en, ja }

extension AppLanguageX on AppLanguage {
  /// Locale used by Flutter (and MaterialLocalizations / date pickers).
  ui.Locale toFlutterLocale() {
    return switch (this) {
      AppLanguage.zhHans => ui.Locale.fromSubtags(
        languageCode: 'zh',
        scriptCode: 'Hans',
      ),
      AppLanguage.zhHant => ui.Locale.fromSubtags(
        languageCode: 'zh',
        scriptCode: 'Hant',
      ),
      AppLanguage.en => const ui.Locale('en'),
      AppLanguage.ja => const ui.Locale('ja'),
    };
  }

  /// intl package locale.
  /// Note: intl doesn't understand Flutter's script-only tags like `zh_Hans`,
  /// so we map them to conventional forms.
  String toIntlLocale() {
    return switch (this) {
      AppLanguage.zhHans => 'zh_CN',
      AppLanguage.zhHant => 'zh_TW',
      AppLanguage.en => 'en_US',
      AppLanguage.ja => 'ja_JP',
    };
  }

  String toPrefsValue() {
    return switch (this) {
      AppLanguage.zhHans => 'zh_Hans',
      AppLanguage.zhHant => 'zh_Hant',
      AppLanguage.en => 'en',
      AppLanguage.ja => 'ja',
    };
  }
}

class AppLanguageResolver {
  static AppLanguage fromSystemLocale(ui.Locale systemLocale) {
    final lang = systemLocale.languageCode;
    final script = systemLocale.scriptCode;

    if (lang == 'zh') {
      if (script == 'Hant') return AppLanguage.zhHant;
      if (script == 'Hans') return AppLanguage.zhHans;
      final country = systemLocale.countryCode?.toUpperCase();
      if (country == 'HK' || country == 'TW') return AppLanguage.zhHant;
      return AppLanguage.zhHans;
    }

    if (lang == 'en') return AppLanguage.en;
    if (lang == 'ja') return AppLanguage.ja;

    // Default fallback: Simplified Chinese.
    return AppLanguage.zhHans;
  }

  static AppLanguage? fromPrefsValue(String? v) {
    if (v == null) return null;
    return switch (v) {
      'zh_Hans' => AppLanguage.zhHans,
      'zh_Hant' => AppLanguage.zhHant,
      'en' => AppLanguage.en,
      'ja' => AppLanguage.ja,
      _ => null,
    };
  }
}
