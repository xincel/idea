import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:travel_budget_app/features/import/import_diagnostics.dart';

void main() {
  group('ImportDiagnostics', () {
    test('repairs recoverable selected split issue', () {
      final diagnostics = ImportDiagnostics();
      final input = jsonEncode({
        'schemaVersion': 1,
        'trip': {'name': 'Trip A'},
        'persons': [
          {'id': 10, 'name': 'A'},
          {'id': 20, 'name': 'B'},
        ],
        'expenses': [
          {
            'id': 100,
            'title': 'Taxi',
            'category': 'transport',
            'amountMinor': 1000,
            'dayIndex': 0,
            'payerPersonId': 10,
            'splitType': 1,
            'selectedPersonIdsJson': '[999]'
          }
        ],
        'allocations': []
      });

      final report = diagnostics.diagnose(input);
      expect(report.importable, true);
      expect(report.autoFixed, true);
      expect(
        report.issues.any((e) => e.code == 'fix_selected_to_payer_only'),
        true,
      );
    });

    test('blocks invalid json root', () {
      final diagnostics = ImportDiagnostics();
      final report = diagnostics.diagnose('[]');
      expect(report.importable, false);
      expect(report.issues.first.code, 'invalid_root');
    });

    test('supports schema v2 preview', () {
      final diagnostics = ImportDiagnostics();
      final input = jsonEncode({
        'schemaVersion': 2,
        'trips': [
          {
            'schemaVersion': 1,
            'trip': {'name': 'A'},
            'persons': [
              {'id': 1, 'name': 'P1'}
            ],
            'expenses': [],
            'allocations': []
          }
        ]
      });
      final report = diagnostics.diagnose(input);
      expect(report.importable, true);
      expect(report.tripCount, 1);
      expect(report.personCount, 1);
    });

    test('rejects missing core fields', () {
      final diagnostics = ImportDiagnostics();
      final input = jsonEncode({
        'schemaVersion': 1,
        'trip': {'name': 'A'},
        'persons': []
      });
      final report = diagnostics.diagnose(input);
      expect(report.importable, false);
      expect(report.issues.any((i) => i.code == 'missing_core_lists'), true);
    });
  });
}
