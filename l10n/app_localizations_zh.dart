// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get appTitle => '旅行预算';

  @override
  String get languageLabel => '语言';

  @override
  String get languageName_zhHans => '简体中文';

  @override
  String get languageName_zhHant => '繁體中文';

  @override
  String get languageName_en => '英文';

  @override
  String get languageName_ja => '日文';
}

/// The translations for Chinese, using the Han script (`zh_Hans`).
class AppLocalizationsZhHans extends AppLocalizationsZh {
  AppLocalizationsZhHans() : super('zh_Hans');

  @override
  String get appTitle => '旅行预算';

  @override
  String get languageLabel => '语言';

  @override
  String get languageName_zhHans => '简体中文';

  @override
  String get languageName_zhHant => '繁體中文';

  @override
  String get languageName_en => '英文';

  @override
  String get languageName_ja => '日文';
}

/// The translations for Chinese, using the Han script (`zh_Hant`).
class AppLocalizationsZhHant extends AppLocalizationsZh {
  AppLocalizationsZhHant() : super('zh_Hant');

  @override
  String get appTitle => '旅行預算';

  @override
  String get languageLabel => '語言';

  @override
  String get languageName_zhHans => '簡體中文';

  @override
  String get languageName_zhHant => '繁體中文';

  @override
  String get languageName_en => '英文';

  @override
  String get languageName_ja => '日文';
}
