import 'package:flutter/material.dart';
import 'package:travel_budget_app/l10n/app_localizations.dart';

Future<void> showExportSavedDialog(BuildContext context) async {
  final l = AppLocalizations.of(context)!;
  await showDialog<void>(
    context: context,
    builder: (c) => AlertDialog(
      title: Text(l.exportSavedDialogTitle),
      content: Text(l.exportSavedDialogBody),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(c),
          child: Text(l.closeButton),
        ),
      ],
    ),
  );
}
