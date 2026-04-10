import 'package:shared_preferences/shared_preferences.dart';
import 'package:travel_budget_app/core/app_language.dart';

class LanguagePrefs {
  LanguagePrefs._();

  static const _kAppLanguage = 'app_language';

  static Future<AppLanguage?> loadLanguage() async {
    final p = await SharedPreferences.getInstance();
    final v = p.getString(_kAppLanguage);
    return AppLanguageResolver.fromPrefsValue(v);
  }

  static Future<void> saveLanguage(AppLanguage lang) async {
    final p = await SharedPreferences.getInstance();
    await p.setString(_kAppLanguage, lang.toPrefsValue());
  }
}
