import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:travel_budget_app/app_providers.dart';
import 'package:travel_budget_app/core/save_backup_json.dart';
import 'package:travel_budget_app/data/drift/database.dart';
import 'package:travel_budget_app/features/trips/tabs/by_day_tab.dart';
import 'package:travel_budget_app/features/trips/tabs/by_person_tab.dart';
import 'package:travel_budget_app/features/trips/tabs/matrix_tab.dart';
import 'package:travel_budget_app/features/trips/tabs/overview_tab.dart';
import 'package:travel_budget_app/features/trips/tabs/plan_tab.dart';
import 'package:travel_budget_app/widgets/page_shell.dart';
import 'package:travel_budget_app/widgets/line_bottom_action.dart';
import 'package:travel_budget_app/widgets/travel_line_icons.dart';
import 'package:travel_budget_app/l10n/app_localizations.dart';

class TripDetailScreen extends ConsumerWidget {
  const TripDetailScreen({
    super.key,
    required this.tripId,
    this.focusPersonId,
    this.initialTab,
  });

  final int tripId;
  final int? focusPersonId;
  final String? initialTab;

  Future<void> _export(BuildContext context, WidgetRef ref) async {
    final l = AppLocalizations.of(context)!;
    try {
      final json = await ref
          .read(expenseRepositoryProvider)
          .exportJsonString(tripId);
      final name = 'travel_budget_trip_$tripId.backup.json';
      final ok = await saveBackupJson(
        suggestedName: name,
        contents: json,
        context: context,
      );
      if (!context.mounted) return;
      if (ok) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(l.exportBackupSavedSnack)));
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l.exportFailedSnack(e.toString()))),
        );
      }
    }
  }

  Future<void> _showConsistencyDialog(
    BuildContext context,
    WidgetRef ref,
  ) async {
    final l = AppLocalizations.of(context)!;
    final issues = await ref
        .read(expenseRepositoryProvider)
        .consistencyIssues(tripId);
    if (!context.mounted) return;
    showDialog<void>(
      context: context,
      builder: (c) => AlertDialog(
        title: Text(l.dataSelfCheckTitle),
        content: issues.isEmpty
            ? Text(l.dataSelfCheckPassed)
            : SizedBox(
                width: 320,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: issues
                      .take(8)
                      .map(
                        (e) => Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            '• ${e['title']} (${e['amountMinor']}/${e['allocMinor']})',
                          ),
                        ),
                      )
                      .toList(),
                ),
              ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(c),
            child: Text(l.closeButton),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tripAsync = ref.watch(tripStreamProvider(tripId));
    final issuesCountAsync = ref.watch(consistencyIssuesCountProvider(tripId));
    final l = AppLocalizations.of(context)!;

    return PageShell(
      child: tripAsync.when(
        loading: () =>
            const Scaffold(body: Center(child: CircularProgressIndicator())),
        error: (e, _) => Scaffold(
          body: Center(child: Text(l.errorCenterText(e.toString()))),
        ),
        data: (trip) {
          if (trip == null) {
            return Scaffold(
              body: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(l.tripNotFoundOrDeletedMessage),
                    FilledButton(
                      onPressed: () => context.go('/'),
                      child: Text(l.returnButtonLabel),
                    ),
                  ],
                ),
              ),
            );
          }
          return _TripDetailTabs(
            trip: trip,
            tripId: tripId,
            focusPersonId: focusPersonId,
            initialTab: initialTab,
            issuesCount: issuesCountAsync.valueOrNull ?? 0,
            onExport: () => _export(context, ref),
            onSelfCheck: () => _showConsistencyDialog(context, ref),
          );
        },
      ),
    );
  }
}

bool _planTabBeforeTripStart(Trip trip) {
  final now = DateTime.now();
  final start = DateTime.fromMillisecondsSinceEpoch(trip.startDateMillis);
  final today = DateTime(now.year, now.month, now.day);
  final startDay = DateTime(start.year, start.month, start.day);
  return today.isBefore(startDay);
}

int _resolveInitialTabIndex(String? tab, {required bool planTabFirst}) {
  final overviewIdx = planTabFirst ? 1 : 0;
  final planIdx = planTabFirst ? 0 : 1;
  switch (tab) {
    case 'person':
      return 2;
    case 'day':
      return 3;
    case 'matrix':
      return 4;
    case 'plan':
      return planIdx;
    case 'overview':
      return overviewIdx;
    default:
      return overviewIdx;
  }
}

class _TripDetailTabs extends StatefulWidget {
  const _TripDetailTabs({
    required this.trip,
    required this.tripId,
    this.focusPersonId,
    this.initialTab,
    required this.issuesCount,
    required this.onExport,
    required this.onSelfCheck,
  });

  final Trip trip;
  final int tripId;
  final int? focusPersonId;
  final String? initialTab;
  final int issuesCount;
  final VoidCallback onExport;
  final VoidCallback onSelfCheck;

  @override
  State<_TripDetailTabs> createState() => _TripDetailTabsState();
}

class _TripDetailTabsState extends State<_TripDetailTabs>
    with SingleTickerProviderStateMixin {
  TabController? _tabController;

  @override
  void initState() {
    super.initState();
    final planFirst = _planTabBeforeTripStart(widget.trip);
    final initialIndex = _resolveInitialTabIndex(
      widget.initialTab,
      planTabFirst: planFirst,
    ).clamp(0, 4);
    _tabController = TabController(
      length: 5,
      vsync: this,
      initialIndex: initialIndex,
    );
    _tabController!.addListener(() {
      if (mounted) setState(() {});
    });
  }

  @override
  void didUpdateWidget(covariant _TripDetailTabs oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.trip.id != widget.trip.id) {
      final planFirst = _planTabBeforeTripStart(widget.trip);
      final initialIndex = _resolveInitialTabIndex(
        widget.initialTab,
        planTabFirst: planFirst,
      ).clamp(0, 4);
      _tabController?.dispose();
      _tabController = TabController(
        length: 5,
        vsync: this,
        initialIndex: initialIndex,
      );
      _tabController!.addListener(() {
        if (mounted) setState(() {});
      });
    }
  }

  @override
  void dispose() {
    _tabController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final trip = widget.trip;
    final planFirst = _planTabBeforeTripStart(trip);
    final tabCtrl = _tabController;
    if (tabCtrl == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    final overviewTabIndex = planFirst ? 1 : 0;
    final onOverviewTab = tabCtrl.index == overviewTabIndex;

    final tabs = planFirst
        ? [
            Tab(text: l.planTabLabel),
            Tab(text: l.overviewTabLabel),
            Tab(text: l.byPersonTabLabel),
            Tab(text: l.byDayTabLabel),
            Tab(text: l.matrixTabLabel),
          ]
        : [
            Tab(text: l.overviewTabLabel),
            Tab(text: l.planTabLabel),
            Tab(text: l.byPersonTabLabel),
            Tab(text: l.byDayTabLabel),
            Tab(text: l.matrixTabLabel),
          ];

    final views = planFirst
        ? [
            PlanTab(trip: trip),
            OverviewTab(trip: trip),
            ByPersonTab(trip: trip, focusPersonId: widget.focusPersonId),
            ByDayTab(trip: trip),
            MatrixTab(trip: trip),
          ]
        : [
            OverviewTab(trip: trip),
            PlanTab(trip: trip),
            ByPersonTab(trip: trip, focusPersonId: widget.focusPersonId),
            ByDayTab(trip: trip),
            MatrixTab(trip: trip),
          ];

    return Scaffold(
        appBar: AppBar(
          title: Text(trip.name),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () {
              if (context.canPop()) {
                context.pop();
              } else {
                context.go('/');
              }
            },
          ),
          actions: [
            if (onOverviewTab) ...[
              IconButton(
                tooltip: l.tripCardQuickLedger,
                iconSize: 18,
                visualDensity: VisualDensity.compact,
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints.tightFor(width: 32, height: 32),
                icon: const Icon(Icons.receipt_long_outlined),
                onPressed: () =>
                    context.push('/trip/${widget.tripId}/ledger'),
              ),
              IconButton(
                tooltip: l.tripCardQuickEdit,
                iconSize: 18,
                visualDensity: VisualDensity.compact,
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints.tightFor(width: 32, height: 32),
                icon: const Icon(Icons.edit_outlined),
                onPressed: () => context.push('/trip/${widget.tripId}/edit'),
              ),
              IconButton(
                tooltip: l.tripCardQuickMembers,
                iconSize: 18,
                visualDensity: VisualDensity.compact,
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints.tightFor(width: 32, height: 32),
                icon: const Icon(Icons.group_outlined),
                onPressed: () =>
                    context.push('/trip/${widget.tripId}/members'),
              ),
            ],
            if (widget.issuesCount > 0)
              IconButton(
                tooltip: l.dataSelfCheckTooltip,
                icon: const Icon(Icons.health_and_safety_outlined),
                onPressed: widget.onSelfCheck,
              ),
            PopupMenuButton<String>(
              itemBuilder: (context) => [
                PopupMenuItem(
                  value: 'export',
                  child: Text(l.exportJsonTooltip),
                ),
                PopupMenuItem(
                  value: 'selfCheck',
                  child: Text(l.dataSelfCheckTooltip),
                ),
              ],
              onSelected: (v) async {
                if (v == 'export') {
                  widget.onExport();
                } else if (v == 'selfCheck') {
                  widget.onSelfCheck();
                }
              },
            ),
          ],
          bottom: TabBar(
            controller: tabCtrl,
            isScrollable: true,
            tabs: tabs,
          ),
        ),
        body: TabBarView(controller: tabCtrl, children: views),
        bottomNavigationBar: LineBottomAction(
          onPressed: () => context.push('/trip/${widget.tripId}/expense/new'),
          icon: const RecordExpenseLineIcon(size: 22),
          label: l.addExpenseBottomNavLabel,
        ),
    );
  }
}
