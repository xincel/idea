import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:file_selector/file_selector.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:travel_budget_app/l10n/app_localizations.dart';

/// Opens the system save dialog so the user chooses where to store the file.
/// Returns false if the user cancels.
Future<bool> saveBackupJson({
  required String suggestedName,
  required String contents,
  required BuildContext context,
}) async {
  final l = AppLocalizations.of(context)!;
  final shareOrigin = _shareOriginFromContext(context);
  // Desktop platforms: use native "Save As" dialog.
  // iOS: file_selector does not implement getSaveLocation; fall back to system share sheet,
  // from which users can "Save to Files".
  try {
    final group = XTypeGroup(
      label: l.backupJsonLabel,
      extensions: <String>['json'],
    );
    final location = await getSaveLocation(
      acceptedTypeGroups: <XTypeGroup>[group],
      suggestedName: suggestedName,
    );
    if (location == null) return false;

    final file = XFile.fromData(
      utf8.encode(contents),
      mimeType: 'application/json',
      name: suggestedName,
    );
    await file.saveTo(location.path);
    return true;
  } on UnimplementedError {
    final dir = await getTemporaryDirectory();
    final file = File('${dir.path}/$suggestedName');
    await file.writeAsString(contents);
    await Share.shareXFiles(
      [XFile(file.path)],
      subject: l.backupShareSubjectTrip,
      // iOS needs a non-zero origin rect within the source view.
      sharePositionOrigin: shareOrigin,
    );
    return true;
  }
}

/// Save UTF-8 CSV (or other text) via the same path as [saveBackupJson].
Future<bool> saveBackupCsv({
  required String suggestedName,
  required String contents,
  required BuildContext context,
}) async {
  final l = AppLocalizations.of(context)!;
  final shareOrigin = _shareOriginFromContext(context);
  try {
    final group = XTypeGroup(
      label: l.backupCsvLabel,
      extensions: <String>['csv'],
      uniformTypeIdentifiers: <String>['public.comma-separated-values-text'],
    );
    final location = await getSaveLocation(
      acceptedTypeGroups: <XTypeGroup>[group],
      suggestedName: suggestedName,
    );
    if (location == null) return false;

    final file = XFile.fromData(
      utf8.encode(contents),
      mimeType: 'text/csv',
      name: suggestedName,
    );
    await file.saveTo(location.path);
    return true;
  } on UnimplementedError {
    final dir = await getTemporaryDirectory();
    final file = File('${dir.path}/$suggestedName');
    await file.writeAsString(contents);
    await Share.shareXFiles(
      [XFile(file.path)],
      subject: l.backupShareSubjectTripCsv,
      sharePositionOrigin: shareOrigin,
    );
    return true;
  }
}

Rect _shareOriginFromContext(BuildContext context) {
  // share_plus on iOS requires a non-zero origin rect within the source view
  // coordinatespace; use a tiny (1x1) rect at (0,0) to satisfy that requirement.
  return const Rect.fromLTWH(0, 0, 1, 1);
}
