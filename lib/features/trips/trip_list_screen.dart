import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:file_selector/file_selector.dart';
import 'package:go_router/go_router.dart';
import 'package:travel_budget_app/app_providers.dart';
import 'package:travel_budget_app/core/money.dart';
import 'package:travel_budget_app/core/save_backup_json.dart';
import 'package:travel_budget_app/data/drift/database.dart';
import 'package:travel_budget_app/core/trip_dates.dart';
import 'package:travel_budget_app/core/app_language.dart';
import 'package:travel_budget_app/core/language_prefs.dart';
import 'package:travel_budget_app/core/theme_prefs.dart';
import 'package:travel_budget_app/widgets/empty_state.dart';
import 'package:travel_budget_app/widgets/page_shell.dart';
import 'package:travel_budget_app/widgets/line_bottom_action.dart';
import 'package:travel_budget_app/widgets/travel_line_icons.dart';
import 'package:travel_budget_app/l10n/app_localizations.dart';
import 'package:travel_budget_app/core/local_ops_store.dart';

class TripListScreen extends ConsumerStatefulWidget {
  const TripListScreen({super.key});

  @override
  ConsumerState<TripListScreen> createState() => _TripListScreenState();
}

class _TripListScreenState extends ConsumerState<TripListScreen> {
  bool _selectMode = false;
  final Set<int> _selectedIds = {};
  final _searchCtrl = TextEditingController();
  _TripSort _tripSort = _TripSort.recentlyUpdated;

  void _newTrip() => context.push('/trip/new');

  void _exitSelectMode() {
    setState(() {
      _selectMode = false;
      _selectedIds.clear();
    });
  }

  void _toggleSelect(int id) {
    setState(() {
      if (_selectedIds.contains(id)) {
        _selectedIds.remove(id);
      } else {
        _selectedIds.add(id);
      }
    });
  }

  void _selectAll(List<Trip> trips) {
    setState(() {
      _selectedIds
        ..clear()
        ..addAll(trips.map((t) => t.id));
    });
  }

  Future<void> _importTrip() async {
    final l = AppLocalizations.of(context)!;
    try {
      const group = XTypeGroup(
        label: 'JSON',
        extensions: <String>['json'],
        uniformTypeIdentifiers: <String>['public.json'],
      );
      XFile? file;
      try {
        file = await openFile(acceptedTypeGroups: <XTypeGroup>[group]);
      } on ArgumentError {
        // Some iOS versions reject constrained type groups; fallback to picker default.
        file = await openFile();
      }
      if (file == null) return;
      final jsonString = await file.readAsString();
      final repo = ref.read(tripRepositoryProvider);
      final report = repo.diagnoseImportJson(jsonString);
      if (!mounted) return;
      context.push(
        '/import/diagnostics',
        extra: <String, dynamic>{'report': report, 'repository': repo},
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l.importTripsFailed(e.toString()))),
      );
    }
  }

  Future<void> _exportSelected() async {
    final l = AppLocalizations.of(context)!;
    if (_selectedIds.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l.exportTripsNoSelectionPrompt)));
      return;
    }
    try {
      final sorted = _selectedIds.toList()..sort();
      final repo = ref.read(expenseRepositoryProvider);
      final json = sorted.length == 1
          ? await repo.exportJsonString(sorted.first)
          : await repo.exportMultipleTripsJsonString(sorted);
      final name = sorted.length == 1
          ? 'travel_budget_trip_${sorted.first}.backup.json'
          : 'travel_budget_trips_${sorted.length}.backup.json';
      final ok = await saveBackupJson(
        suggestedName: name,
        contents: json,
        context: context,
      );
      if (!mounted) return;
      if (ok) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(l.exportBackupSavedSnack)));
        _exitSelectMode();
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l.exportTripsFailed(e.toString()))),
      );
    }
  }

  void _showDonate() {
    final l = AppLocalizations.of(context)!;
    showDialog<void>(
      context: context,
      builder: (c) => AlertDialog(
        title: Text(l.donateDialogTitle),
        content: Text(l.donateDialogContent),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(c),
            child: Text(l.closeButton),
          ),
        ],
      ),
    );
  }

  Future<void> _showLanguageDialog() async {
    final l = AppLocalizations.of(context)!;
    final current = AppLanguageResolver.fromSystemLocale(
      Localizations.localeOf(context),
    );

    await showDialog<void>(
      context: context,
      builder: (c) => AlertDialog(
        title: Text(l.languageLabel),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              RadioListTile<AppLanguage>(
                value: AppLanguage.zhHans,
                groupValue: current,
                title: Text(l.languageName_zhHans),
                onChanged: (v) async {
                  if (v == null) return;
                  await LanguagePrefs.saveLanguage(v);
                  ref.invalidate(appLocaleProvider);
                  if (mounted) Navigator.pop(c);
                },
              ),
              RadioListTile<AppLanguage>(
                value: AppLanguage.zhHant,
                groupValue: current,
                title: Text(l.languageName_zhHant),
                onChanged: (v) async {
                  if (v == null) return;
                  await LanguagePrefs.saveLanguage(v);
                  ref.invalidate(appLocaleProvider);
                  if (mounted) Navigator.pop(c);
                },
              ),
              RadioListTile<AppLanguage>(
                value: AppLanguage.en,
                groupValue: current,
                title: Text(l.languageName_en),
                onChanged: (v) async {
                  if (v == null) return;
                  await LanguagePrefs.saveLanguage(v);
                  ref.invalidate(appLocaleProvider);
                  if (mounted) Navigator.pop(c);
                },
              ),
              RadioListTile<AppLanguage>(
                value: AppLanguage.ja,
                groupValue: current,
                title: Text(l.languageName_ja),
                onChanged: (v) async {
                  if (v == null) return;
                  await LanguagePrefs.saveLanguage(v);
                  ref.invalidate(appLocaleProvider);
                  if (mounted) Navigator.pop(c);
                },
              ),
            ],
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

  Future<void> _showThemeDialog() async {
    final l = AppLocalizations.of(context)!;
    final current =
        ref.read(appThemeModeProvider).valueOrNull ?? AppThemeMode.system;
    await showDialog<void>(
      context: context,
      builder: (c) => AlertDialog(
        title: Text(l.themeModeLabel),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            RadioListTile<AppThemeMode>(
              value: AppThemeMode.system,
              groupValue: current,
              title: Text(l.themeModeSystem),
              onChanged: (v) async {
                if (v == null) return;
                await ThemePrefs.saveThemeMode(v);
                ref.invalidate(appThemeModeProvider);
                if (mounted) Navigator.pop(c);
              },
            ),
            RadioListTile<AppThemeMode>(
              value: AppThemeMode.light,
              groupValue: current,
              title: Text(l.themeModeLight),
              onChanged: (v) async {
                if (v == null) return;
                await ThemePrefs.saveThemeMode(v);
                ref.invalidate(appThemeModeProvider);
                if (mounted) Navigator.pop(c);
              },
            ),
            RadioListTile<AppThemeMode>(
              value: AppThemeMode.dark,
              groupValue: current,
              title: Text(l.themeModeDark),
              onChanged: (v) async {
                if (v == null) return;
                await ThemePrefs.saveThemeMode(v);
                ref.invalidate(appThemeModeProvider);
                if (mounted) Navigator.pop(c);
              },
            ),
          ],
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

  Future<void> _showHomeMoreActionsSheet() async {
    final l = AppLocalizations.of(context)!;
    final action = await showModalBottomSheet<String>(
      context: context,
      showDragHandle: true,
      builder: (c) => SafeArea(
        child: ListView(
          shrinkWrap: true,
          children: [
            ListTile(
              leading: const Icon(Icons.language_outlined),
              title: Text(l.languageLabel),
              onTap: () => Navigator.pop(c, 'language'),
            ),
            ListTile(
              leading: const Icon(Icons.palette_outlined),
              title: Text(l.themeModeLabel),
              onTap: () => Navigator.pop(c, 'theme'),
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.delete_outline),
              title: Text(l.trashMenuItem),
              onTap: () => Navigator.pop(c, 'trash'),
            ),
            ListTile(
              leading: const Icon(Icons.history),
              title: Text(l.auditMenuItem),
              onTap: () => Navigator.pop(c, 'audit'),
            ),
            ListTile(
              leading: const Icon(Icons.settings_outlined),
              title: Text(l.opsSettingsMenuItem),
              onTap: () => Navigator.pop(c, 'opsSettings'),
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.info_outline),
              title: Text(l.aboutMenuItem),
              onTap: () => Navigator.pop(c, 'about'),
            ),
            ListTile(
              leading: const Icon(Icons.favorite_border),
              title: Text(l.donateMenuItem),
              onTap: () => Navigator.pop(c, 'donate'),
            ),
          ],
        ),
      ),
    );
    if (!mounted || action == null) return;
    await LocalOpsStore.bumpCounter('home_sheet_$action');
    switch (action) {
      case 'about':
        showDialog<void>(
          context: context,
          builder: (c) => AlertDialog(
            title: Text(l.aboutDialogTitle),
            content: Text(l.aboutDialogContent),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(c),
                child: Text(l.closeButton),
              ),
            ],
          ),
        );
        break;
      case 'donate':
        _showDonate();
        break;
      case 'language':
        await _showLanguageDialog();
        break;
      case 'theme':
        await _showThemeDialog();
        break;
      case 'trash':
        context.push('/ops/trash');
        break;
      case 'audit':
        context.push('/ops/audit');
        break;
      case 'opsSettings':
        context.push('/ops/settings');
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    LocalOpsStore.bumpCounter('build_trip_list');
    final async = ref.watch(tripsListProvider);
    final l = AppLocalizations.of(context)!;
    return PageShell(
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            _selectMode
                ? l.selectedTripsTitle(_selectedIds.length)
                : l.appTitle,
          ),
          leading: _selectMode
              ? IconButton(
                  icon: const Icon(Icons.close),
                  tooltip: l.exitMultiSelectTooltip,
                  onPressed: _exitSelectMode,
                )
              : null,
          actions: [
            if (_selectMode) ...[
              TextButton(
                onPressed: () {
                  async.whenData((trips) {
                    if (trips.isEmpty) return;
                    _selectAll(trips);
                  });
                },
                child: Text(l.selectAllButton),
              ),
              IconButton(
                tooltip: l.exportSelectedTooltip,
                icon: const Icon(Icons.save_alt_outlined),
                onPressed: _exportSelected,
              ),
            ] else
              PopupMenuButton<String>(
                itemBuilder: (context) {
                  final l = AppLocalizations.of(context)!;
                  return [
                    PopupMenuItem(
                      value: 'import',
                      child: Text(l.importTripsMenuItem),
                    ),
                    PopupMenuItem(
                      value: 'select',
                      child: Text(l.multiExportBackupMenuItem),
                    ),
                    PopupMenuItem(
                      value: 'more',
                      child: Text(l.moreActionsMenuItem),
                    ),
                  ];
                },
                onSelected: (v) async {
                  await LocalOpsStore.bumpCounter('home_menu_$v');
                  switch (v) {
                    case 'import':
                      _importTrip();
                      break;
                    case 'select':
                      setState(() => _selectMode = true);
                      break;
                    case 'more':
                      await _showHomeMoreActionsSheet();
                      break;
                  }
                },
              ),
          ],
        ),
        body: async.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, _) => Center(child: Text(l.loadTripsFailed(e.toString()))),
          data: (trips) {
            if (trips.isEmpty) {
              return EmptyState(
                title: l.emptyTripsTitle,
                subtitle: l.emptyTripsSubtitle,
                iconOverride: SizedBox(
                  width: 56,
                  height: 56,
                  child: NewTripLineIcon(
                    size: 56,
                    color: Theme.of(
                      context,
                    ).colorScheme.onSurfaceVariant.withValues(alpha: 0.4),
                  ),
                ),
              );
            }
            final query = _searchCtrl.text.trim().toLowerCase();
            final filtered = trips.where((t) {
              if (query.isEmpty) return true;
              return t.name.toLowerCase().contains(query);
            }).toList();
            filtered.sort((a, b) {
              switch (_tripSort) {
                case _TripSort.startDate:
                  return b.startDateMillis.compareTo(a.startDateMillis);
                case _TripSort.budgetRisk:
                  final aSpent = ref.watch(tripSpentProvider(a.id));
                  final bSpent = ref.watch(tripSpentProvider(b.id));
                  final aRisk =
                      a.totalBudgetMinor != null && a.totalBudgetMinor! > 0
                      ? aSpent / a.totalBudgetMinor!
                      : -1.0;
                  final bRisk =
                      b.totalBudgetMinor != null && b.totalBudgetMinor! > 0
                      ? bSpent / b.totalBudgetMinor!
                      : -1.0;
                  return bRisk.compareTo(aRisk);
                case _TripSort.recentlyUpdated:
                  return b.updatedAtMillis.compareTo(a.updatedAtMillis);
              }
            });
            return ListView.builder(
              padding: const EdgeInsets.fromLTRB(12, 8, 12, 24),
              itemCount: filtered.length + 1,
              itemBuilder: (context, i) {
                if (i == 0) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _searchCtrl,
                            decoration: InputDecoration(
                              hintText: l.tripListSearchHint,
                              prefixIcon: const Icon(Icons.search),
                            ),
                            onChanged: (_) => setState(() {}),
                          ),
                        ),
                        const SizedBox(width: 8),
                        PopupMenuButton<_TripSort>(
                          tooltip: l.tripListSortLabel,
                          onSelected: (v) => setState(() => _tripSort = v),
                          itemBuilder: (context) => [
                            PopupMenuItem(
                              value: _TripSort.recentlyUpdated,
                              child: Text(l.tripListSortRecentlyUpdated),
                            ),
                            PopupMenuItem(
                              value: _TripSort.startDate,
                              child: Text(l.tripListSortStartDate),
                            ),
                            PopupMenuItem(
                              value: _TripSort.budgetRisk,
                              child: Text(l.tripListSortBudgetRisk),
                            ),
                          ],
                          child: const Padding(
                            padding: EdgeInsets.all(8),
                            child: Icon(Icons.sort),
                          ),
                        ),
                      ],
                    ),
                  );
                }
                final t = filtered[i - 1];
                return _TripCard(
                  trip: t,
                  selectionMode: _selectMode,
                  selected: _selectedIds.contains(t.id),
                  onToggleSelect: _toggleSelect,
                ).animate().fade(delay: (40 * (i - 1)).ms).slideY(begin: 0.04);
              },
            );
          },
        ),
        bottomNavigationBar: _selectMode
            ? null
            : LineBottomAction(
                onPressed: _newTrip,
                icon: const NewTripLineIcon(size: 22),
                label: l.newTripButtonLabel,
              ),
      ),
    );
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }
}

class _TripCard extends ConsumerStatefulWidget {
  const _TripCard({
    required this.trip,
    required this.selectionMode,
    required this.selected,
    required this.onToggleSelect,
  });

  final Trip trip;
  final bool selectionMode;
  final bool selected;
  final void Function(int tripId) onToggleSelect;

  @override
  ConsumerState<_TripCard> createState() => _TripCardState();
}

class _TripCardState extends ConsumerState<_TripCard> {
  bool _expandMembers = false;
  _MemberSort _memberSort = _MemberSort.amountDesc;

  @override
  Widget build(BuildContext context) {
    final trip = widget.trip;
    final selectionMode = widget.selectionMode;
    final selected = widget.selected;
    final onToggleSelect = widget.onToggleSelect;
    final theme = Theme.of(context);
    final l = AppLocalizations.of(context)!;
    final start = DateTime.fromMillisecondsSinceEpoch(trip.startDateMillis);
    final end = DateTime.fromMillisecondsSinceEpoch(trip.endDateMillis);
    final spent = ref.watch(tripSpentProvider(trip.id));
    final persons =
        ref.watch(personsStreamProvider(trip.id)).valueOrNull ??
        const <Person>[];
    final byPerson =
        ref.watch(sumByPersonProvider(trip.id)).valueOrNull ??
        const <int, int>{};
    final expenses =
        ref.watch(expensesStreamProvider(trip.id)).valueOrNull ??
        const <Expense>[];
    final personsCount = persons.length;
    final perMember = personsCount > 0 ? spent ~/ personsCount : 0;
    final budget = trip.totalBudgetMinor;
    final progress = budget != null && budget > 0
        ? (spent / budget).clamp(0.0, 1.0)
        : 0.0;
    final over = budget != null && spent > budget;
    final progressRaw = budget != null && budget > 0 ? (spent / budget) : 0.0;
    final progressColor = progressRaw <= 0.7
        ? Colors.green.shade600
        : progressRaw <= 1.0
        ? Colors.orange.shade700
        : theme.colorScheme.error;
    final memberRows = persons
        .map(
          (p) => _MemberSpentRow(
            personId: p.id,
            name: p.name,
            amountMinor: byPerson[p.id] ?? 0,
          ),
        )
        .toList();
    if (_memberSort == _MemberSort.amountDesc) {
      memberRows.sort((a, b) => b.amountMinor.compareTo(a.amountMinor));
    } else {
      memberRows.sort(
        (a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()),
      );
    }
    const previewCount = 3;
    final hasMoreMembers = memberRows.length > previewCount;
    final shownMembers = !_expandMembers && hasMoreMembers
        ? memberRows.take(previewCount).toList()
        : memberRows;
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final tripEnd = DateTime(end.year, end.month, end.day);
    final remainingDays = tripEnd.difference(today).inDays + 1;
    final dailyRemaining = budget != null && remainingDays > 0
        ? (budget - spent) ~/ remainingDays
        : null;
    final elapsedDays =
        (today.difference(DateTime(start.year, start.month, start.day)).inDays +
                1)
            .clamp(0, tripDayCount(start, end));
    final timeProgress = tripDayCount(start, end) > 0
        ? elapsedDays / tripDayCount(start, end)
        : 0.0;
    const paceWarningThreshold = 0.15;
    final showPaceWarning =
        budget != null && progressRaw > (timeProgress + paceWarningThreshold);
    final riskLabel = progressRaw <= 0.7
        ? l.tripCardRiskLow
        : progressRaw <= 1.0
        ? l.tripCardRiskMedium
        : l.tripCardRiskHigh;

    return Card(
      margin: const EdgeInsets.only(bottom: 6),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () {
          if (selectionMode) {
            onToggleSelect(trip.id);
          } else {
            context.push('/trip/${trip.id}');
          }
        },
        child: Padding(
          padding: const EdgeInsets.fromLTRB(12, 10, 10, 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (selectionMode) ...[
                    Padding(
                      padding: const EdgeInsets.only(right: 8, top: 2),
                      child: Icon(
                        selected ? Icons.check_circle : Icons.circle_outlined,
                        color: selected
                            ? theme.colorScheme.primary
                            : theme.colorScheme.outline,
                      ),
                    ),
                  ],
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          trip.name,
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                            letterSpacing: 0.15,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          formatTripCardLine(context, start, end),
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                            height: 1.4,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (!selectionMode)
                    PopupMenuButton<String>(
                      child: Icon(
                        Icons.more_horiz,
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                      onSelected: (v) async {
                        if (v == 'delete') {
                          final ok = await showDialog<bool>(
                            context: context,
                            builder: (c) => AlertDialog(
                              title: Text(l.deleteTripDialogTitle),
                              content: Text(l.deleteTripDialogContent),
                              actions: [
                                TextButton(
                                  onPressed: () => Navigator.pop(c, false),
                                  child: Text(l.cancelButton),
                                ),
                                FilledButton(
                                  onPressed: () => Navigator.pop(c, true),
                                  child: Text(l.deleteButton),
                                ),
                              ],
                            ),
                          );
                          if (ok == true && context.mounted) {
                            await ref
                                .read(tripRepositoryProvider)
                                .softDeleteTrip(
                                  trip.id,
                                  ref.read(expenseRepositoryProvider),
                                );
                          }
                        }
                      },
                      itemBuilder: (context) => [
                        PopupMenuItem(
                          value: 'delete',
                          child: Text(l.deleteButton),
                        ),
                      ],
                    ),
                ],
              ),
              const SizedBox(height: 8),
              if (showPaceWarning) ...[
                  Chip(
                    visualDensity: VisualDensity.compact,
                    backgroundColor: Colors.orange.withValues(alpha: 0.15),
                    side: BorderSide(color: Colors.orange.shade700),
                    label: Text(
                      l.tripCardOverSpeedBadge,
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: Colors.orange.shade900,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                ],
                if (budget != null) ...[
                  ClipRRect(
                    borderRadius: BorderRadius.circular(2),
                    child: LinearProgressIndicator(
                      value: progress.toDouble(),
                      minHeight: 4,
                      backgroundColor: theme.colorScheme.outlineVariant,
                      color: over ? theme.colorScheme.error : progressColor,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        l.tripCardUsedLabel(
                          formatMoneyFromMinor(spent, trip.currency),
                        ),
                        style: theme.textTheme.bodySmall?.copyWith(
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Text(
                        l.tripCardBudgetLabel(
                          formatMoneyFromMinor(budget, trip.currency),
                        ),
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    l.tripCardRiskLabel(riskLabel),
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: progressColor,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    l.tripCardPerMemberLabel(
                      formatMoneyFromMinor(perMember, trip.currency),
                    ),
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  if (dailyRemaining != null) ...[
                    const SizedBox(height: 4),
                    Text(
                      l.tripCardDailyRemainingBudgetLabel(
                        formatMoneyFromMinor(dailyRemaining, trip.currency),
                      ),
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: dailyRemaining >= 0
                            ? theme.colorScheme.onSurfaceVariant
                            : theme.colorScheme.error,
                      ),
                    ),
                  ],
                ] else
                  Text(
                    l.tripCardRecordedLabel(
                      formatMoneyFromMinor(spent, trip.currency),
                    ),
                    style: theme.textTheme.bodySmall?.copyWith(
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        l.tripCardMemberActualSpendTitle,
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ),
                    PopupMenuButton<_MemberSort>(
                      tooltip: l.tripCardSortMenuTooltip,
                      onSelected: (v) => setState(() => _memberSort = v),
                      itemBuilder: (context) => [
                        PopupMenuItem(
                          value: _MemberSort.amountDesc,
                          child: Text(l.tripCardSortByAmount),
                        ),
                        PopupMenuItem(
                          value: _MemberSort.nameAsc,
                          child: Text(l.tripCardSortByName),
                        ),
                      ],
                      child: Padding(
                        padding: const EdgeInsets.all(4),
                        child: Icon(
                          Icons.sort,
                          size: 18,
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                if (shownMembers.isNotEmpty)
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: shownMembers.map((m) {
                    final personExpenses =
                        expenses
                            .where((e) => e.payerPersonId == m.personId)
                            .toList()
                          ..sort(
                            (a, b) =>
                                b.createdAtMillis.compareTo(a.createdAtMillis),
                          );
                    return GestureDetector(
                      onLongPress: () {
                        showModalBottomSheet<void>(
                          context: context,
                          backgroundColor: theme.colorScheme.surface,
                          shape: const RoundedRectangleBorder(
                            borderRadius: BorderRadius.vertical(
                              top: Radius.circular(16),
                            ),
                          ),
                          builder: (c) => SafeArea(
                            child: Padding(
                              padding: const EdgeInsets.fromLTRB(
                                16,
                                12,
                                16,
                                20,
                              ),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    l.tripCardMemberSummaryTitle(m.name),
                                    style: theme.textTheme.titleMedium
                                        ?.copyWith(fontWeight: FontWeight.w700),
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    l.tripCardMemberSummaryPaidLabel(
                                      formatMoneyFromMinor(
                                        personExpenses.fold<int>(
                                          0,
                                          (sum, e) => sum + e.amountMinor,
                                        ),
                                        trip.currency,
                                      ),
                                    ),
                                    style: theme.textTheme.bodyMedium?.copyWith(
                                      color: theme.colorScheme.onSurfaceVariant,
                                    ),
                                  ),
                                  const SizedBox(height: 10),
                                  if (personExpenses.isEmpty)
                                    Text(l.tripCardMemberSummaryEmpty)
                                  else
                                    ...personExpenses
                                        .take(5)
                                        .map(
                                          (e) => Padding(
                                            padding: const EdgeInsets.symmetric(
                                              vertical: 5,
                                            ),
                                            child: InkWell(
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                              onTap: () {
                                                Navigator.pop(c);
                                                context.push(
                                                  '/trip/${trip.id}/expense/${e.id}',
                                                );
                                              },
                                              child: Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                      horizontal: 8,
                                                      vertical: 8,
                                                    ),
                                                child: Row(
                                                  children: [
                                                    Expanded(
                                                      child: Text(e.title),
                                                    ),
                                                    Text(
                                                      formatMoneyFromMinor(
                                                        e.amountMinor,
                                                        trip.currency,
                                                      ),
                                                      style: theme
                                                          .textTheme
                                                          .bodyMedium
                                                          ?.copyWith(
                                                            fontWeight:
                                                                FontWeight.w700,
                                                          ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                      child: ActionChip(
                        visualDensity: VisualDensity.compact,
                        label: Text(
                          '${m.name} ${formatMoneyFromMinor(m.amountMinor, trip.currency)}',
                          style: theme.textTheme.labelSmall,
                        ),
                        onPressed: () {
                          context.push(
                            '/trip/${trip.id}?tab=person&personId=${m.personId}',
                          );
                        },
                      ),
                    );
                  }).toList(),
                ),
                if (hasMoreMembers)
                  Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: TextButton(
                      onPressed: () =>
                          setState(() => _expandMembers = !_expandMembers),
                      child: Text(
                        _expandMembers
                            ? l.tripCardCollapseMembersButton
                            : l.tripCardMoreMembersHint(
                                memberRows.length - previewCount,
                              ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
    );
  }
}

class _MemberSpentRow {
  const _MemberSpentRow({
    required this.personId,
    required this.name,
    required this.amountMinor,
  });
  final int personId;
  final String name;
  final int amountMinor;
}

enum _MemberSort { amountDesc, nameAsc }

enum _TripSort { recentlyUpdated, startDate, budgetRisk }
