import 'package:flutter/material.dart';
import 'package:travel_budget_app/l10n/app_localizations.dart';

/// Parse user decimal string to minor units (e.g. CNY fen).
int? parseMoneyMinor(String input) {
  final t = input.trim().replaceAll(',', '');
  if (t.isEmpty) return null;
  final v = double.tryParse(t);
  if (v == null || v < 0) return null;
  return (v * 100).round();
}

String formatMoneyFromMinor(int minor, String currency) {
  final s = (minor / 100).toStringAsFixed(2);
  final sym = switch (currency) {
    'CNY' => '¥',
    'USD' => '\$',
    'EUR' => '€',
    'JPY' => '¥',
    'HKD' => 'HK\$',
    _ => '$currency ',
  };
  return '$sym$s';
}

/// Localized currency labels for currency picker (value is still ISO code, e.g. CNY).
String currencyLabel(BuildContext context, String code) {
  final l = AppLocalizations.of(context)!;
  return switch (code) {
    'CNY' => l.currencyLabel_CNY,
    'USD' => l.currencyLabel_USD,
    'EUR' => l.currencyLabel_EUR,
    'JPY' => l.currencyLabel_JPY,
    'HKD' => l.currencyLabel_HKD,
    _ => code,
  };
}
