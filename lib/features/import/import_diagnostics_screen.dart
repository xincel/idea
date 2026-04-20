import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:travel_budget_app/core/auth/friendly_auth_message.dart';
import 'package:travel_budget_app/core/local_ops_store.dart';
import 'package:travel_budget_app/data/repositories/trip_repository.dart';
import 'package:travel_budget_app/features/import/import_diagnostics.dart';
import 'package:travel_budget_app/l10n/app_localizations.dart';

class ImportDiagnosticsScreen extends StatefulWidget {
  const ImportDiagnosticsScreen({
    super.key,
    required this.report,
    required this.repository,
  });

  final ImportDiagnosticsResult report;
  final TripRepository repository;

  @override
  State<ImportDiagnosticsScreen> createState() =>
      _ImportDiagnosticsScreenState();
}

class _ImportDiagnosticsScreenState extends State<ImportDiagnosticsScreen> {
  bool _importing = false;

  Future<void> _confirmImport() async {
    final l = AppLocalizations.of(context)!;
    setState(() => _importing = true);
    try {
      final ids = await widget.repository.importTripsFromExportJson(
        widget.report.jsonToImport,
      );
      if (!mounted) return;
      if (ids.length == 1) {
        context.go('/trip/${ids.first}');
      } else {
        context.go('/');
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l.importTripsSuccess(ids.length))),
        );
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l.importTripsFailed(userFacingErrorDetail(l, e)))),
      );
    } finally {
      if (mounted) setState(() => _importing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    LocalOpsStore.bumpCounter('build_import_diagnostics');
    final l = AppLocalizations.of(context)!;
    final report = widget.report;
    final canImport = report.importable && !_importing;

    return Scaffold(
      appBar: AppBar(title: Text(l.importDiagnosticsTitle)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 120),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    report.importable
                        ? l.importDiagnosticsReady
                        : l.importDiagnosticsBlocked,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(l.importDiagnosticsSummaryTrips(report.tripCount)),
                  Text(l.importDiagnosticsSummaryPersons(report.personCount)),
                  Text(l.importDiagnosticsSummaryExpenses(report.expenseCount)),
                  Text(
                    l.importDiagnosticsSummaryAllocations(
                      report.allocationCount,
                    ),
                  ),
                  Text(
                    l.importDiagnosticsSummaryPlanPacking(
                      report.planPackingCount,
                    ),
                  ),
                  Text(
                    l.importDiagnosticsSummaryPlanChecklist(
                      report.planChecklistCount,
                    ),
                  ),
                  Text(l.importDiagnosticsSummaryPlanDays(report.planDayCount)),
                  Text(
                    l.importDiagnosticsSummaryPlanImages(report.planImageCount),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    report.autoFixed
                        ? l.importDiagnosticsAutoFixApplied
                        : l.importDiagnosticsNoAutoFix,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            l.importDiagnosticsIssuesTitle,
            style: Theme.of(
              context,
            ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 8),
          if (report.issues.isEmpty)
            Card(child: ListTile(title: Text(l.importDiagnosticsNoIssues)))
          else
            ...report.issues.map(
              (issue) => Card(
                child: ListTile(
                  leading: Icon(switch (issue.level) {
                    ImportIssueLevel.info => Icons.info_outline,
                    ImportIssueLevel.warning => Icons.warning_amber_outlined,
                    ImportIssueLevel.error => Icons.error_outline,
                  }),
                  title: Text(_issueTitle(l, issue)),
                  subtitle: Text(issue.message),
                ),
              ),
            ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        minimum: const EdgeInsets.fromLTRB(20, 0, 20, 20),
        child: FilledButton.icon(
          onPressed: canImport ? _confirmImport : null,
          icon: _importing
              ? const SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : const Icon(Icons.file_download_done_outlined),
          label: Text(
            report.importable
                ? (report.autoFixed
                      ? l.importDiagnosticsImportFixedButton
                      : l.importDiagnosticsImportButton)
                : l.importDiagnosticsImportDisabledButton,
          ),
        ),
      ),
    );
  }

  String _issueTitle(AppLocalizations l, ImportIssue issue) {
    return switch (issue.code) {
      'invalid_json' => l.importIssueInvalidJson,
      'invalid_root' => l.importIssueInvalidRoot,
      'unsupported_schema' => l.importIssueUnsupportedSchema,
      'missing_trips' => l.importIssueMissingTrips,
      'empty_trips' => l.importIssueEmptyTrips,
      'skip_invalid_trip_items' => l.importIssueSkipInvalidTripItems,
      'missing_trip' => l.importIssueMissingTrip,
      'missing_core_lists' => l.importIssueMissingCoreLists,
      'fix_trip_name' => l.importIssueFixTripName,
      'skip_invalid_person' => l.importIssueSkipInvalidPerson,
      'fix_selected_to_payer_only' => l.importIssueFixSelectedToPayerOnly,
      'no_valid_person' => l.importIssueNoValidPerson,
      'no_recoverable_trips' => l.importIssueNoRecoverableTrips,
      _ => l.importIssueUnknown,
    };
  }
}
