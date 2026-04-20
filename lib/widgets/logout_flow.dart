import 'package:flutter/material.dart';
import 'package:travel_budget_app/l10n/app_localizations.dart';

/// Result of [showLogoutConfirmDialog] when the user confirms log out.
class LogoutChoice {
  const LogoutChoice({
    required this.confirmed,
    required this.deleteLocalData,
  });

  final bool confirmed;
  final bool deleteLocalData;
}

Future<LogoutChoice?> showLogoutConfirmDialog(
  BuildContext context,
  AppLocalizations l,
) {
  return showDialog<LogoutChoice>(
    context: context,
    builder: (ctx) => _LogoutConfirmDialog(l: l),
  );
}

class _LogoutConfirmDialog extends StatefulWidget {
  const _LogoutConfirmDialog({required this.l});

  final AppLocalizations l;

  @override
  State<_LogoutConfirmDialog> createState() => _LogoutConfirmDialogState();
}

class _LogoutConfirmDialogState extends State<_LogoutConfirmDialog> {
  bool _deleteLocal = false;

  @override
  Widget build(BuildContext context) {
    final l = widget.l;
    return AlertDialog(
      title: Text(l.logoutDialogTitle),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              l.logoutDialogBody,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 12),
            CheckboxListTile(
              value: _deleteLocal,
              onChanged: (v) => setState(() => _deleteLocal = v ?? false),
              title: Text(l.logoutDeleteLocalCheckboxLabel),
              controlAffinity: ListTileControlAffinity.leading,
              contentPadding: EdgeInsets.zero,
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l.cancelButton),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(
            context,
            LogoutChoice(confirmed: true, deleteLocalData: _deleteLocal),
          ),
          child: Text(l.logoutConfirmButton),
        ),
      ],
    );
  }
}
