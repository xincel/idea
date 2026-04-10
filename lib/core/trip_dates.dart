import 'package:intl/intl.dart';
import 'package:flutter/material.dart';
import 'package:travel_budget_app/core/app_language.dart';
import 'package:travel_budget_app/l10n/app_localizations.dart';

/// Calendar-day inclusive trip length (day indices 0 .. count-1).
int tripDayCount(DateTime start, DateTime end) {
  final s = DateTime(start.year, start.month, start.day);
  final e = DateTime(end.year, end.month, end.day);
  return e.difference(s).inDays + 1;
}

DateTime tripStartDateOnly(DateTime start) =>
    DateTime(start.year, start.month, start.day);

DateTime dateForDayIndex(DateTime tripStart, int dayIndex) {
  final base = tripStartDateOnly(tripStart);
  return base.add(Duration(days: dayIndex));
}

String _formatMonthDay(Locale locale, DateTime d) {
  // Keep month/day formatting locale-aware without hardcoded language tokens.
  final lang = AppLanguageResolver.fromSystemLocale(locale);
  final intlLocale = lang.toIntlLocale();
  return DateFormat.Md(intlLocale).format(d);
}

String _formatYearMonthDay(Locale locale, DateTime d) {
  // Keep full-date formatting locale-aware without hardcoded language tokens.
  final lang = AppLanguageResolver.fromSystemLocale(locale);
  final intlLocale = lang.toIntlLocale();
  return DateFormat.yMd(intlLocale).format(d);
}

/// Day label in trip screens:
/// - zh: `第N天 · M月d日`
/// - en: `Day N · M/d`
/// - ja: `第N日目 · M月d日`
String formatTripDayLabel(
  BuildContext context,
  DateTime tripStart,
  int dayIndex,
) {
  final locale = Localizations.localeOf(context);
  final d = dateForDayIndex(tripStart, dayIndex);
  final dayNum = dayIndex + 1;
  final md = _formatMonthDay(locale, d);
  final l = AppLocalizations.of(context)!;
  return l.tripDayLabel(dayNum, md);
}

/// Compact date range for cards (e.g. 2026年4月8日 — 2026年4月10日).
String formatTripRange(BuildContext context, DateTime start, DateTime end) {
  final locale = Localizations.localeOf(context);
  final startText = _formatYearMonthDay(locale, start);
  final endText = _formatYearMonthDay(locale, end);
  final l = AppLocalizations.of(context)!;
  // Generated signature order is (endDate, startDate).
  return l.tripRangeLabel(endText, startText);
}

/// Single date for form fields/subtitles.
String formatSingleDate(BuildContext context, DateTime d) {
  final locale = Localizations.localeOf(context);
  return _formatYearMonthDay(locale, d);
}

/// Full single-line label for trip cards.
String formatTripCardLine(BuildContext context, DateTime start, DateTime end) {
  final days = tripDayCount(start, end);
  final rangeText = formatTripRange(context, start, end);
  final l = AppLocalizations.of(context)!;
  // Locale-aware digits/formatting are handled by [DateFormat] and l10n strings.
  return l.tripCardLine(days, rangeText);
}
