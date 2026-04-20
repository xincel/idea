import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter/services.dart';
import 'package:travel_budget_app/app_providers.dart';
import 'package:travel_budget_app/core/auth/friendly_auth_message.dart';
import 'package:travel_budget_app/core/last_active_trip_prefs.dart';
import 'package:travel_budget_app/core/money.dart';
import 'package:travel_budget_app/core/onboarding_prefs.dart';
import 'package:travel_budget_app/core/save_backup_json.dart';
import 'package:travel_budget_app/core/share/trip_share_service.dart';
import 'package:travel_budget_app/data/drift/database.dart';
import 'package:travel_budget_app/features/trips/tabs/by_day_tab.dart';
import 'package:travel_budget_app/features/trips/tabs/by_person_tab.dart';
import 'package:travel_budget_app/features/trips/tabs/overview_tab.dart';
import 'package:travel_budget_app/features/trips/tabs/plan_tab.dart';
import 'package:travel_budget_app/widgets/page_shell.dart';
import 'package:travel_budget_app/widgets/line_bottom_action.dart';
import 'package:travel_budget_app/widgets/export_saved_dialog.dart';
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

  String _mapTripShareErrorMessage(Object error, AppLocalizations l) {
    final message = error.toString();
    if (message.contains(TripShareErrorCode.loginRequired)) {
      return l.loginRequired;
    }
    if (message.contains(TripShareErrorCode.inviteNotFound)) {
      return l.joinInviteCodeNotFound;
    }
    if (message.contains(TripShareErrorCode.invalidInviteData)) {
      return l.joinInviteInvalidData;
    }
    if (message.contains(TripShareErrorCode.vipRequired)) {
      return l.tripShareVipRequired;
    }
    if (message.contains(TripShareErrorCode.inviteAlreadyUsed)) {
      return l.joinInviteAlreadyUsed;
    }
    if (message.contains(TripShareErrorCode.inviteExpired)) {
      return l.joinInviteExpired;
    }
    if (message.contains(TripShareErrorCode.alreadyMember)) {
      return l.joinTripAlreadyMember;
    }
    return userFacingErrorDetail(l, error);
  }

  Future<void> _export(BuildContext context, WidgetRef ref) async {
    final l = AppLocalizations.of(context)!;
    try {
      final json = await ref
          .read(expenseRepositoryProvider)
          .exportJsonString(tripId);
      if (!context.mounted) return;
      final name = 'travel_budget_trip_$tripId.backup.json';
      final ok = await saveBackupJson(
        suggestedName: name,
        contents: json,
        context: context,
      );
      if (!context.mounted) return;
      if (ok) {
        await showExportSavedDialog(context);
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l.exportFailedSnack(userFacingErrorDetail(l, e))),
          ),
        );
      }
    }
  }

  Future<void> _exportCsv(BuildContext context, WidgetRef ref) async {
    final l = AppLocalizations.of(context)!;
    try {
      final csv = await ref
          .read(expenseRepositoryProvider)
          .exportCsvString(tripId);
      if (!context.mounted) return;
      final name = 'travel_budget_trip_$tripId.expenses.csv';
      final ok = await saveBackupCsv(
        suggestedName: name,
        contents: csv,
        context: context,
      );
      if (!context.mounted) return;
      if (ok) {
        await showExportSavedDialog(context);
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l.exportFailedSnack(userFacingErrorDetail(l, e))),
          ),
        );
      }
    }
  }

  Future<void> _showConsistencyDialog(
    BuildContext context,
    WidgetRef ref,
  ) async {
    final l = AppLocalizations.of(context)!;
    final trip = await ref.read(tripRepositoryProvider).getTrip(tripId);
    final currency = trip?.currency ?? 'CNY';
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
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: issues.take(12).map((row) {
                      final title = row['title'] as String? ?? '';
                      final am = row['amountMinor'] as int;
                      final al = row['allocMinor'] as int;
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: Text(
                          l.dataSelfCheckIssueLine(
                            title,
                            formatMoneyFromMinor(am, currency),
                            formatMoneyFromMinor(al, currency),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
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

  Future<void> _shareInvite(BuildContext context, WidgetRef ref, Trip trip) async {
    final l = AppLocalizations.of(context)!;
    try {
      final auth = ref.read(authServiceProvider);
      if (!auth.isSignedIn) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(l.loginRequired)),
          );
          context.push('/auth');
        }
        return;
      }
      if (!auth.isEmailVerified) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(l.emailVerifyRequired)),
          );
        }
        return;
      }
      final code = await ref
          .read(tripShareServiceProvider)
          .createInviteCodeForTrip(trip);
      await Clipboard.setData(ClipboardData(text: code));
      if (!context.mounted) return;
      showDialog<void>(
        context: context,
        builder: (c) => AlertDialog(
          title: Text(l.inviteCodeCreatedTitle),
          content: Text(l.inviteCodeCopiedBody(code)),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(c),
              child: Text(l.closeButton),
            ),
          ],
        ),
      );
    } catch (e) {
      if (!context.mounted) return;
      final msg = _mapTripShareErrorMessage(e, l);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l.createInviteFailed(msg))),
      );
    }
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
          body: Center(child: Text(l.errorCenterText(userFacingErrorDetail(l, e)))),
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
          WidgetsBinding.instance.addPostFrameCallback((_) {
            LastActiveTripPrefs.saveTripId(trip.id);
          });
          return _TripDetailTabs(
            trip: trip,
            tripId: tripId,
            focusPersonId: focusPersonId,
            initialTab: initialTab,
            issuesCount: issuesCountAsync.valueOrNull ?? 0,
            onExport: () => _export(context, ref),
            onExportCsv: () => _exportCsv(context, ref),
            onSelfCheck: () => _showConsistencyDialog(context, ref),
            onShareInvite: () => _shareInvite(context, ref, trip),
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
      return 3;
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
    required this.onExportCsv,
    required this.onSelfCheck,
    required this.onShareInvite,
  });

  final Trip trip;
  final int tripId;
  final int? focusPersonId;
  final String? initialTab;
  final int issuesCount;
  final VoidCallback onExport;
  final VoidCallback onExportCsv;
  final VoidCallback onSelfCheck;
  final VoidCallback onShareInvite;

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
    ).clamp(0, 3);
    _tabController = TabController(
      length: 4,
      vsync: this,
      initialIndex: initialIndex,
    );
    _tabController!.addListener(() {
      if (mounted) setState(() {});
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _maybeShowTabOnboarding();
    });
  }

  Future<void> _maybeShowTabOnboarding() async {
    if (!mounted) return;
    if (await OnboardingPrefs.tripTabsIntroSeen()) return;
    if (!mounted) return;
    final l = AppLocalizations.of(context)!;
    await showDialog<void>(
      context: context,
      builder: (c) => AlertDialog(
        title: Text(l.tripTabsOnboardingTitle),
        content: SingleChildScrollView(
          child: Text(l.tripTabsOnboardingBody),
        ),
        actions: [
          FilledButton(
            onPressed: () async {
              await OnboardingPrefs.setTripTabsIntroSeen();
              if (c.mounted) Navigator.pop(c);
            },
            child: Text(l.tripTabsOnboardingGotIt),
          ),
        ],
      ),
    );
  }

  @override
  void didUpdateWidget(covariant _TripDetailTabs oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.trip.id != widget.trip.id) {
      final planFirst = _planTabBeforeTripStart(widget.trip);
      final initialIndex = _resolveInitialTabIndex(
        widget.initialTab,
        planTabFirst: planFirst,
      ).clamp(0, 3);
      _tabController?.dispose();
      _tabController = TabController(
        length: 4,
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
          ]
        : [
            Tab(text: l.overviewTabLabel),
            Tab(text: l.planTabLabel),
            Tab(text: l.byPersonTabLabel),
            Tab(text: l.byDayTabLabel),
          ];

    final views = planFirst
        ? [
            PlanTab(trip: trip),
            OverviewTab(trip: trip),
            ByPersonTab(trip: trip, focusPersonId: widget.focusPersonId),
            ByDayTab(trip: trip),
          ]
        : [
            OverviewTab(trip: trip),
            PlanTab(trip: trip),
            ByPersonTab(trip: trip, focusPersonId: widget.focusPersonId),
            ByDayTab(trip: trip),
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
              icon: const Icon(Icons.more_vert),
              itemBuilder: (context) => [
                PopupMenuItem(
                  value: 'export',
                  child: Row(
                    children: [
                      Icon(
                        Icons.save_alt_outlined,
                        size: 20,
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                      const SizedBox(width: 12),
                      Expanded(child: Text(l.exportJsonTooltip)),
                    ],
                  ),
                ),
                PopupMenuItem(
                  value: 'exportCsv',
                  child: Row(
                    children: [
                      Icon(
                        Icons.table_chart_outlined,
                        size: 20,
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                      const SizedBox(width: 12),
                      Expanded(child: Text(l.exportCsvMenuItem)),
                    ],
                  ),
                ),
                PopupMenuItem(
                  value: 'matrix',
                  child: Row(
                    children: [
                      Icon(
                        Icons.grid_on_outlined,
                        size: 20,
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                      const SizedBox(width: 12),
                      Expanded(child: Text(l.tripDetailJumpMatrixMenuItem)),
                    ],
                  ),
                ),
                PopupMenuItem(
                  value: 'selfCheck',
                  child: Row(
                    children: [
                      Icon(
                        Icons.health_and_safety_outlined,
                        size: 20,
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                      const SizedBox(width: 12),
                      Expanded(child: Text(l.dataSelfCheckTooltip)),
                    ],
                  ),
                ),
                PopupMenuItem(
                  value: 'shareTrip',
                  child: Row(
                    children: [
                      Icon(
                        Icons.share_outlined,
                        size: 20,
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                      const SizedBox(width: 12),
                      Expanded(child: Text(l.shareTripMenuItem)),
                    ],
                  ),
                ),
              ],
              onSelected: (v) async {
                if (v == 'export') {
                  widget.onExport();
                } else if (v == 'exportCsv') {
                  widget.onExportCsv();
                } else if (v == 'matrix') {
                  tabCtrl.animateTo(3);
                } else if (v == 'selfCheck') {
                  widget.onSelfCheck();
                } else if (v == 'shareTrip') {
                  widget.onShareInvite();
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
