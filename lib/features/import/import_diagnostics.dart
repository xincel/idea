import 'dart:convert';

enum ImportIssueLevel { info, warning, error }

class ImportIssue {
  const ImportIssue({
    required this.code,
    required this.level,
    required this.recoverable,
    required this.message,
  });

  final String code;
  final ImportIssueLevel level;
  final bool recoverable;
  final String message;
}

class ImportDiagnosticsResult {
  const ImportDiagnosticsResult({
    required this.importable,
    required this.autoFixed,
    required this.tripCount,
    required this.personCount,
    required this.expenseCount,
    required this.allocationCount,
    required this.planPackingCount,
    required this.planChecklistCount,
    required this.planDayCount,
    required this.planImageCount,
    required this.jsonToImport,
    required this.issues,
  });

  final bool importable;
  final bool autoFixed;
  final int tripCount;
  final int personCount;
  final int expenseCount;
  final int allocationCount;
  final int planPackingCount;
  final int planChecklistCount;
  final int planDayCount;
  final int planImageCount;
  final String jsonToImport;
  final List<ImportIssue> issues;
}

class ImportDiagnostics {
  const ImportDiagnostics();

  ImportDiagnosticsResult diagnose(String jsonString) {
    final issues = <ImportIssue>[];
    dynamic rootDecoded;
    try {
      rootDecoded = jsonDecode(jsonString);
    } catch (e) {
      return ImportDiagnosticsResult(
        importable: false,
        autoFixed: false,
        tripCount: 0,
        personCount: 0,
        expenseCount: 0,
        allocationCount: 0,
        planPackingCount: 0,
        planChecklistCount: 0,
        planDayCount: 0,
        planImageCount: 0,
        jsonToImport: jsonString,
        issues: [
          ImportIssue(
            code: 'invalid_json',
            level: ImportIssueLevel.error,
            recoverable: false,
            message: '$e',
          ),
        ],
      );
    }
    if (rootDecoded is! Map<String, dynamic>) {
      return ImportDiagnosticsResult(
        importable: false,
        autoFixed: false,
        tripCount: 0,
        personCount: 0,
        expenseCount: 0,
        allocationCount: 0,
        planPackingCount: 0,
        planChecklistCount: 0,
        planDayCount: 0,
        planImageCount: 0,
        jsonToImport: jsonString,
        issues: const [
          ImportIssue(
            code: 'invalid_root',
            level: ImportIssueLevel.error,
            recoverable: false,
            message: 'JSON root must be an object',
          ),
        ],
      );
    }

    final schema = rootDecoded['schemaVersion'];
    late final List<Map<String, dynamic>> tripDocs;
    if (schema == 1) {
      tripDocs = [Map<String, dynamic>.from(rootDecoded)];
    } else if (schema == 3) {
      tripDocs = [Map<String, dynamic>.from(rootDecoded)];
    } else if (schema == 2) {
      final trips = rootDecoded['trips'];
      if (trips is! List) {
        return _notImportable(
          jsonString,
          code: 'missing_trips',
          message: 'schemaVersion 2 requires a trips array',
        );
      }
      tripDocs = trips
          .whereType<Map>()
          .map((e) => Map<String, dynamic>.from(e))
          .toList();
      if (tripDocs.isEmpty) {
        return _notImportable(
          jsonString,
          code: 'empty_trips',
          message: 'No valid trip documents found',
        );
      }
      if (tripDocs.length != trips.length) {
        issues.add(
          const ImportIssue(
            code: 'skip_invalid_trip_items',
            level: ImportIssueLevel.warning,
            recoverable: true,
            message: 'Some invalid trips were skipped',
          ),
        );
      }
    } else {
      return _notImportable(
        jsonString,
        code: 'unsupported_schema',
        message: 'Unsupported schemaVersion: $schema',
      );
    }

    var personCount = 0;
    var expenseCount = 0;
    var allocationCount = 0;
    var planPackingCount = 0;
    var planChecklistCount = 0;
    var planDayCount = 0;
    var planImageCount = 0;
    var fixedAny = false;
    final fixedTrips = <Map<String, dynamic>>[];

    for (final doc in tripDocs) {
      final fixed = _fixSingleTripDoc(doc, issues);
      if (fixed == null) {
        continue;
      }
      fixedAny = fixedAny || fixed.$2;
      personCount += (fixed.$1['persons'] as List).length;
      expenseCount += (fixed.$1['expenses'] as List).length;
      allocationCount += (fixed.$1['allocations'] as List).length;
      final plan = fixed.$1['plan'];
      if (plan is Map<String, dynamic>) {
        planPackingCount += (plan['packingItems'] as List?)?.length ?? 0;
        planChecklistCount += (plan['checklistItems'] as List?)?.length ?? 0;
        planDayCount += (plan['planDays'] as List?)?.length ?? 0;
        planImageCount += (plan['dayImages'] as List?)?.length ?? 0;
      }
      fixedTrips.add(fixed.$1);
    }

    if (fixedTrips.isEmpty) {
      return _notImportable(
        jsonString,
        code: 'no_recoverable_trips',
        message: 'No recoverable trips in this file',
        issues: issues,
      );
    }

    final fixedRoot = schema == 1 || schema == 3
        ? fixedTrips.first
        : <String, dynamic>{'schemaVersion': 2, 'trips': fixedTrips};
    final importable = !issues.any((i) => i.level == ImportIssueLevel.error);
    return ImportDiagnosticsResult(
      importable: importable,
      autoFixed: fixedAny,
      tripCount: fixedTrips.length,
      personCount: personCount,
      expenseCount: expenseCount,
      allocationCount: allocationCount,
      planPackingCount: planPackingCount,
      planChecklistCount: planChecklistCount,
      planDayCount: planDayCount,
      planImageCount: planImageCount,
      jsonToImport: jsonEncode(fixedRoot),
      issues: issues,
    );
  }

  ImportDiagnosticsResult _notImportable(
    String jsonString, {
    required String code,
    required String message,
    List<ImportIssue> issues = const [],
  }) {
    return ImportDiagnosticsResult(
      importable: false,
      autoFixed: false,
      tripCount: 0,
      personCount: 0,
      expenseCount: 0,
      allocationCount: 0,
      planPackingCount: 0,
      planChecklistCount: 0,
      planDayCount: 0,
      planImageCount: 0,
      jsonToImport: jsonString,
      issues: [
        ...issues,
        ImportIssue(
          code: code,
          level: ImportIssueLevel.error,
          recoverable: false,
          message: message,
        ),
      ],
    );
  }

  (Map<String, dynamic>, bool)? _fixSingleTripDoc(
    Map<String, dynamic> root,
    List<ImportIssue> issues,
  ) {
    final tripRaw = root['trip'];
    if (tripRaw is! Map) {
      issues.add(
        const ImportIssue(
          code: 'missing_trip',
          level: ImportIssueLevel.error,
          recoverable: false,
          message: 'Trip object is missing',
        ),
      );
      return null;
    }
    final personsRaw = root['persons'];
    final expensesRaw = root['expenses'];
    final allocationsRaw = root['allocations'];
    if (personsRaw is! List ||
        expensesRaw is! List ||
        allocationsRaw is! List) {
      issues.add(
        const ImportIssue(
          code: 'missing_core_lists',
          level: ImportIssueLevel.error,
          recoverable: false,
          message: 'persons / expenses / allocations is missing',
        ),
      );
      return null;
    }

    var fixedAny = false;
    final trip = Map<String, dynamic>.from(tripRaw);
    if ((trip['name'] as String?)?.trim().isEmpty ?? true) {
      trip['name'] = 'Imported Trip';
      fixedAny = true;
      issues.add(
        const ImportIssue(
          code: 'fix_trip_name',
          level: ImportIssueLevel.warning,
          recoverable: true,
          message: 'Missing trip name fixed',
        ),
      );
    }
    trip['currency'] = (trip['currency'] as String?)?.trim().isNotEmpty == true
        ? trip['currency']
        : 'CNY';

    final persons = <Map<String, dynamic>>[];
    final oldToNewPerson = <int, int>{};
    var nextPersonId = 1;
    for (final p in personsRaw) {
      if (p is! Map) continue;
      final pm = Map<String, dynamic>.from(p);
      final oldId = _asInt(pm['id'], -1);
      if (oldId < 0) {
        fixedAny = true;
        issues.add(
          const ImportIssue(
            code: 'skip_invalid_person',
            level: ImportIssueLevel.warning,
            recoverable: true,
            message: 'Invalid person skipped',
          ),
        );
        continue;
      }
      if ((pm['name'] as String?)?.trim().isEmpty ?? true) {
        pm['name'] = 'Member $nextPersonId';
        fixedAny = true;
      }
      final newId = nextPersonId++;
      oldToNewPerson[oldId] = newId;
      pm['id'] = newId;
      pm['colorArgb'] = _asInt(pm['colorArgb'], 0xFF18181B);
      pm['sortOrder'] = _asInt(pm['sortOrder'], newId - 1);
      persons.add(pm);
    }
    if (persons.isEmpty) {
      issues.add(
        const ImportIssue(
          code: 'no_valid_person',
          level: ImportIssueLevel.error,
          recoverable: false,
          message: 'No valid members found',
        ),
      );
      return null;
    }

    final expenses = <Map<String, dynamic>>[];
    final oldToNewExpense = <int, int>{};
    var nextExpenseId = 1;
    for (final e in expensesRaw) {
      if (e is! Map) continue;
      final em = Map<String, dynamic>.from(e);
      final oldExpenseId = _asInt(em['id'], -1);
      if (oldExpenseId < 0) continue;
      final newExpenseId = nextExpenseId++;
      oldToNewExpense[oldExpenseId] = newExpenseId;
      em['id'] = newExpenseId;
      em['title'] = ((em['title'] as String?)?.trim().isNotEmpty ?? false)
          ? em['title']
          : 'Untitled expense';
      em['category'] = ((em['category'] as String?)?.trim().isNotEmpty ?? false)
          ? em['category']
          : 'other';
      em['amountMinor'] = _asInt(em['amountMinor'], 0).abs();
      em['dayIndex'] = _asInt(em['dayIndex'], 0);
      final oldPayer = _asInt(em['payerPersonId'], -1);
      em['payerPersonId'] =
          oldToNewPerson[oldPayer] ?? oldToNewPerson.values.first;
      final splitType = _asInt(em['splitType'], 0);
      em['splitType'] = (splitType >= 0 && splitType <= 2) ? splitType : 0;
      if (em['splitType'] == 1) {
        final oldSelected = _parseIntListJson(em['selectedPersonIdsJson']);
        final mapped =
            oldSelected
                .map((id) => oldToNewPerson[id])
                .whereType<int>()
                .toSet()
                .toList()
              ..sort();
        if (mapped.isEmpty) {
          em['splitType'] = 2;
          em['selectedPersonIdsJson'] = null;
          fixedAny = true;
          issues.add(
            const ImportIssue(
              code: 'fix_selected_to_payer_only',
              level: ImportIssueLevel.warning,
              recoverable: true,
              message: 'Invalid selected-members split fixed to payer-only',
            ),
          );
        } else {
          em['selectedPersonIdsJson'] = jsonEncode(mapped);
        }
      } else {
        em['selectedPersonIdsJson'] = null;
      }
      em['createdAtMillis'] = _asInt(
        em['createdAtMillis'],
        DateTime.now().millisecondsSinceEpoch,
      );
      expenses.add(em);
    }

    final allocations = <Map<String, dynamic>>[];
    for (final a in allocationsRaw) {
      if (a is! Map) continue;
      final am = Map<String, dynamic>.from(a);
      final newExpenseId = oldToNewExpense[_asInt(am['expenseId'], -1)];
      final newPersonId = oldToNewPerson[_asInt(am['personId'], -1)];
      if (newExpenseId == null || newPersonId == null) {
        fixedAny = true;
        continue;
      }
      am['expenseId'] = newExpenseId;
      am['personId'] = newPersonId;
      am['dayIndex'] = _asInt(am['dayIndex'], 0);
      am['amountMinor'] = _asInt(am['amountMinor'], 0).abs();
      allocations.add(am);
    }

    return (
      <String, dynamic>{
        'schemaVersion': _asInt(root['schemaVersion'], 1) == 3 ? 3 : 1,
        'trip': trip,
        'persons': persons,
        'expenses': expenses,
        'allocations': allocations,
        if (root['plan'] is Map) 'plan': root['plan'],
      },
      fixedAny,
    );
  }

  int _asInt(dynamic value, int fallback) {
    if (value is int) return value;
    if (value is num) return value.toInt();
    if (value is String) return int.tryParse(value) ?? fallback;
    return fallback;
  }

  List<int> _parseIntListJson(dynamic raw) {
    if (raw is! String || raw.isEmpty) return const <int>[];
    try {
      final decoded = jsonDecode(raw);
      if (decoded is! List) return const <int>[];
      return decoded.whereType<num>().map((e) => e.toInt()).toList();
    } catch (_) {
      return const <int>[];
    }
  }
}
