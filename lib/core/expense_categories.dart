import 'package:flutter/material.dart';
import 'package:travel_budget_app/l10n/app_localizations.dart';

/// Canonical category keys for new expenses and filters.
const kExpenseCategoryKeys = [
  'food',
  'transport',
  'lodging',
  'shopping',
  'entertainment',
  'snacks',
  'other',
];

String categoryLabel(BuildContext context, String key) {
  final l = AppLocalizations.of(context)!;
  return switch (key) {
    'transport' => l.expenseCategory_transport,
    'food' => l.expenseCategory_food,
    'lodging' => l.expenseCategory_lodging,
    'shopping' => l.expenseCategory_shopping,
    'entertainment' => l.expenseCategory_entertainment,
    'snacks' => l.expenseCategory_snacks,
    'other' => l.expenseCategory_other,
    _ => key,
  };
}
