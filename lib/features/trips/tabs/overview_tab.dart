import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:travel_budget_app/app_providers.dart';
import 'package:travel_budget_app/core/expense_categories.dart';
import 'package:travel_budget_app/core/local_ops_store.dart';
import 'package:travel_budget_app/core/money.dart';
import 'package:travel_budget_app/core/trip_dates.dart';
import 'package:travel_budget_app/data/drift/database.dart';
import 'package:travel_budget_app/l10n/app_localizations.dart';

class OverviewTab extends ConsumerStatefulWidget {
  const OverviewTab({super.key, required this.trip});

  final Trip trip;

  @override
  ConsumerState<OverviewTab> createState() => _OverviewTabState();
}

class _OverviewTabState extends ConsumerState<OverviewTab> {
  bool _expandDaily = false;

  @override
  Widget build(BuildContext context) {
    LocalOpsStore.bumpCounter('build_overview_tab');
    final l = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final trip = widget.trip;
    final start = DateTime.fromMillisecondsSinceEpoch(trip.startDateMillis);
    final end = DateTime.fromMillisecondsSinceEpoch(trip.endDateMillis);
    final days = tripDayCount(start, end);
    final personsAsync = ref.watch(personsStreamProvider(trip.id));
    final expensesAsync = ref.watch(expensesStreamProvider(trip.id));
    final matrixAsync = ref.watch(matrixSumsProvider(trip.id));
    final byDayAsync = ref.watch(sumByDayProvider(trip.id));
    final spent = ref.watch(tripSpentProvider(trip.id));
    final budget = trip.totalBudgetMinor;
    final pCount = personsAsync.valueOrNull?.length ?? 0;
    final grid = pCount * days;
    final suggest = budget != null && grid > 0 ? budget ~/ grid : null;
    final remain = budget != null ? budget - spent : null;
    final avgPerMember = pCount > 0 ? spent ~/ pCount : 0;
    final byDay = byDayAsync.valueOrNull ?? const <int, int>{};
    final matrix = matrixAsync.valueOrNull ?? const <int, Map<int, int>>{};
    final persons = personsAsync.valueOrNull ?? const <Person>[];
    final personMap = {for (final p in persons) p.id: p};
    final expenses = expensesAsync.valueOrNull ?? const <Expense>[];
    final trips = ref.watch(tripsListProvider).valueOrNull ?? const <Trip>[];

    final today = DateTime.now();
    final todayDateOnly = DateTime(today.year, today.month, today.day);
    final startDateOnly = DateTime(start.year, start.month, start.day);
    final todayOffset = todayDateOnly.difference(startDateOnly).inDays;
    final visibleLastDay = todayOffset.clamp(-1, days - 1);
    final allVisibleDayIndexes = <int>[
      for (var i = 0; i <= visibleLastDay; i++) i,
    ];
    const collapsedCount = 3;
    final collapsed = allVisibleDayIndexes.length > collapsedCount;
    final shownDayIndexes = !_expandDaily && collapsed
        ? allVisibleDayIndexes.take(collapsedCount).toList()
        : allVisibleDayIndexes;

    final byCategory = <String, int>{};
    for (final e in expenses) {
      byCategory[e.category] = (byCategory[e.category] ?? 0) + e.amountMinor;
    }
    final categoryEntries = byCategory.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    final spentPercent = budget != null && budget > 0
        ? ((spent / budget) * 100).clamp(0, 999).toStringAsFixed(0)
        : null;

    var topDayIndex = -1;
    var topDayAmount = 0;
    for (final entry in byDay.entries) {
      if (entry.value > topDayAmount) {
        topDayAmount = entry.value;
        topDayIndex = entry.key;
      }
    }
    final daysWithExpense = byDay.values.where((v) => v > 0).length;
    final avgPerSpentDay = daysWithExpense > 0 ? spent ~/ daysWithExpense : 0;
    final todaySpend = todayOffset >= 0 && todayOffset < days
        ? (byDay[todayOffset] ?? 0)
        : 0;
    final remainingDays = tripDaysRemaining(start, end, today);
    final remainPerDay = remain != null && remainingDays > 0
        ? remain ~/ remainingDays
        : null;
    final elapsedDays = (todayOffset + 1).clamp(0, days);
    final elapsedProgress = days > 0 ? elapsedDays / days : 0.0;
    final spendProgress = budget != null && budget > 0
        ? (spent / budget).clamp(0.0, 1.0)
        : null;
    final paceDiff = budget != null && spendProgress != null
        ? (spendProgress - elapsedProgress) * 100
        : null;
    Expense? maxExpense;
    for (final e in expenses) {
      if (maxExpense == null || e.amountMinor > maxExpense.amountMinor) {
        maxExpense = e;
      }
    }

    return ListView(
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 120),
      children: [
        Text(
          l.overviewTitle,
          style: theme.textTheme.titleMedium?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 6),
        Card(
          margin: const EdgeInsets.only(bottom: 6),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(10, 8, 8, 8),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: _mini(
                        context,
                        l.overviewSpentLabel,
                        formatMoneyFromMinor(spent, trip.currency),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: _mini(
                        context,
                        l.overviewRemainingLabel,
                        formatMoneyFromMinor(remain ?? 0, trip.currency),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: _mini(
                        context,
                        l.overviewTodaySpentLabel,
                        formatMoneyFromMinor(todaySpend, trip.currency),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: _mini(
                        context,
                        l.overviewRemainingPerDayLabel,
                        remainPerDay == null
                            ? '-'
                            : formatMoneyFromMinor(remainPerDay, trip.currency),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        if (budget != null) ...[
          const SizedBox(height: 6),
          Card(
            margin: const EdgeInsets.only(bottom: 6),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(10, 8, 8, 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l.overviewBudgetSectionTitle,
                    style: theme.textTheme.labelLarge?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 8),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(6),
                    child: LinearProgressIndicator(
                      value: (spent / budget).clamp(0.0, 1.0),
                      minHeight: 8,
                      backgroundColor:
                          theme.colorScheme.surfaceContainerHighest,
                      color: spent > budget
                          ? theme.colorScheme.error
                          : theme.colorScheme.primary,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: _mini(
                          context,
                          l.overviewTotalBudgetLabel,
                          formatMoneyFromMinor(budget, trip.currency),
                        ),
                      ),
                      Expanded(
                        child: _mini(
                          context,
                          l.overviewRemainingLabel,
                          formatMoneyFromMinor(remain!, trip.currency),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 6),
        ],
        Card(
          margin: const EdgeInsets.only(bottom: 6),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(10, 8, 8, 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _bigStat(
                  context,
                  label: l.overviewSpentLabel,
                  value: formatMoneyFromMinor(spent, trip.currency),
                  emphasize: true,
                  rightMeta: [
                    _StatMetaItem(label: l.overviewDaysLabel, value: '$days'),
                    _StatMetaItem(
                      label: l.overviewMembersLabel,
                      value: '$pCount',
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Text(
                  l.overviewSpentByDayTitle,
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 8),
                if (allVisibleDayIndexes.isEmpty)
                  Text(
                    l.overviewTripNotStartedYet,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  )
                else
                  ...shownDayIndexes.map((idx) {
                    final daySpent = byDay[idx] ?? 0;
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 6),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              formatTripDayLabel(context, start, idx),
                              style: theme.textTheme.bodyMedium,
                            ),
                          ),
                          IconButton(
                            iconSize: 18,
                            visualDensity: VisualDensity.compact,
                            tooltip: l.overviewViewMembersTooltip,
                            onPressed: () {
                              final members = <_MemberDaySpend>[];
                              for (final entry in matrix.entries) {
                                final amount = entry.value[idx] ?? 0;
                                if (amount <= 0) continue;
                                final name = personMap[entry.key]?.name ?? '-';
                                members.add(
                                  _MemberDaySpend(
                                    name: name,
                                    amountMinor: amount,
                                  ),
                                );
                              }
                              members.sort(
                                (a, b) =>
                                    b.amountMinor.compareTo(a.amountMinor),
                              );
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
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          l.overviewMembersDialogTitle(
                                            formatTripDayLabel(
                                              context,
                                              start,
                                              idx,
                                            ),
                                          ),
                                          style: theme.textTheme.titleMedium
                                              ?.copyWith(
                                                fontWeight: FontWeight.w700,
                                              ),
                                        ),
                                        const SizedBox(height: 12),
                                        if (members.isEmpty)
                                          Text(l.overviewNoMembersData)
                                        else
                                          ...members.map(
                                            (m) => Padding(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                    vertical: 6,
                                                  ),
                                              child: Row(
                                                children: [
                                                  Expanded(child: Text(m.name)),
                                                  Text(
                                                    formatMoneyFromMinor(
                                                      m.amountMinor,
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
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            },
                            icon: const Icon(Icons.error_outline),
                          ),
                          Text(
                            formatMoneyFromMinor(daySpent, trip.currency),
                            style: theme.textTheme.bodyMedium?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    );
                  }),
                if (collapsed) ...[
                  TextButton(
                    onPressed: () =>
                        setState(() => _expandDaily = !_expandDaily),
                    child: Text(
                      _expandDaily
                          ? l.overviewCollapseDailyButton
                          : l.overviewExpandDailyButton,
                    ),
                  ),
                ],
                const Divider(height: 20),
              ],
            ),
          ),
        ),
        const SizedBox(height: 6),
        Text(
          l.overviewCategoryStatsTitle,
          style: theme.textTheme.titleMedium?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 6),
        Card(
          margin: const EdgeInsets.only(bottom: 6),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(10, 8, 8, 8),
            child: categoryEntries.isEmpty
                ? Text(
                    l.overviewNoCategoryData,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  )
                : Column(
                    children: categoryEntries.map((entry) {
                      final ratio = spent > 0 ? entry.value / spent : 0.0;
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 6),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                '${categoryEmoji(entry.key)} ${categoryLabel(context, entry.key)}',
                              ),
                            ),
                            Text(
                              l.overviewCategorySharePercent(
                                (ratio * 100).toStringAsFixed(0),
                              ),
                              style: theme.textTheme.labelMedium?.copyWith(
                                color: theme.colorScheme.onSurfaceVariant,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Text(
                              formatMoneyFromMinor(entry.value, trip.currency),
                              style: theme.textTheme.bodyMedium?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                  ),
          ),
        ),
        const SizedBox(height: 6),
        Text(
          l.overviewExtraStatsTitle,
          style: theme.textTheme.titleMedium?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 6),
        Card(
          margin: const EdgeInsets.only(bottom: 6),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(10, 8, 8, 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _mini(
                  context,
                  l.overviewAvgPerMemberLabel,
                  formatMoneyFromMinor(avgPerMember, trip.currency),
                ),
                const SizedBox(height: 10),
                _mini(
                  context,
                  l.overviewAvgPerSpentDayLabel,
                  formatMoneyFromMinor(avgPerSpentDay, trip.currency),
                ),
                const SizedBox(height: 10),
                _mini(
                  context,
                  l.overviewRecordedExpensesCountLabel,
                  '${expenses.length}',
                ),
                if (topDayIndex >= 0) ...[
                  const SizedBox(height: 10),
                  _mini(
                    context,
                    l.overviewTopSpendingDayLabel,
                    '${formatTripDayLabel(context, start, topDayIndex)} · ${formatMoneyFromMinor(topDayAmount, trip.currency)}',
                  ),
                ],
                const SizedBox(height: 10),
                _mini(
                  context,
                  l.overviewTodaySpentLabel,
                  formatMoneyFromMinor(todaySpend, trip.currency),
                ),
                if (maxExpense != null) ...[
                  const SizedBox(height: 10),
                  _mini(
                    context,
                    l.overviewLargestExpenseLabel,
                    '${maxExpense.title} · ${formatMoneyFromMinor(maxExpense.amountMinor, trip.currency)}',
                  ),
                  const SizedBox(height: 10),
                  _mini(
                    context,
                    l.overviewLargestExpenseAttributionLabel,
                    '${categoryEmoji(maxExpense.category)} ${categoryLabel(context, maxExpense.category)} · ${formatTripDayLabel(context, start, maxExpense.dayIndex)}',
                  ),
                ],
                if (spentPercent != null) ...[
                  const SizedBox(height: 10),
                  _mini(
                    context,
                    l.overviewBudgetUsedPercentLabel,
                    l.overviewCategorySharePercent(spentPercent),
                  ),
                ],
                if (paceDiff != null) ...[
                  const SizedBox(height: 10),
                  _mini(
                    context,
                    l.overviewSpendingPaceLabel,
                    paceDiff > 0
                        ? l.overviewPaceFasterLabel(paceDiff.toStringAsFixed(0))
                        : l.overviewPaceSlowerLabel(
                            paceDiff.abs().toStringAsFixed(0),
                          ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    l.overviewPaceCompareTitle,
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 8),
                  _progressCompareRow(
                    context,
                    label: l.overviewTimeProgressLabel,
                    value: elapsedProgress.clamp(0.0, 1.0),
                  ),
                  const SizedBox(height: 6),
                  _progressCompareRow(
                    context,
                    label: l.overviewBudgetProgressLabel,
                    value: spendProgress!.clamp(0.0, 1.0),
                  ),
                ],
              ],
            ),
          ),
        ),
        const SizedBox(height: 6),
        if (categoryEntries.isNotEmpty && trips.length > 1)
          Card(
            margin: const EdgeInsets.only(bottom: 6),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(10, 8, 8, 8),
              child: _categoryAnomaly(
                context,
                trip,
                trips,
                categoryEntries.first,
              ),
            ),
          ),
        if (categoryEntries.isNotEmpty && trips.length > 1)
          const SizedBox(height: 6),
        Text(
          l.overviewHintTitle,
          style: theme.textTheme.titleMedium?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          l.overviewHintBody,
          style: theme.textTheme.bodyMedium?.copyWith(
            height: 1.45,
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        if (suggest != null) ...[
          const SizedBox(height: 10),
          Text(
            '${l.overviewSuggestionTitle}: ${formatMoneyFromMinor(suggest, trip.currency)}',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ],
    );
  }

  Widget _categoryAnomaly(
    BuildContext context,
    Trip currentTrip,
    List<Trip> allTrips,
    MapEntry<String, int> topCurrent,
  ) {
    final l = AppLocalizations.of(context)!;
    final currentExpenses =
        ref.watch(expensesStreamProvider(currentTrip.id)).valueOrNull ??
        const <Expense>[];
    final currentTotal = currentExpenses.fold<int>(
      0,
      (s, e) => s + e.amountMinor,
    );
    final currentShare = currentTotal > 0
        ? (topCurrent.value / currentTotal)
        : 0.0;
    var otherSum = 0.0;
    var n = 0;
    for (final t in allTrips) {
      if (t.id == currentTrip.id) continue;
      final ex =
          ref.watch(expensesStreamProvider(t.id)).valueOrNull ??
          const <Expense>[];
      final total = ex.fold<int>(0, (s, e) => s + e.amountMinor);
      if (total <= 0) continue;
      final cat = ex
          .where((e) => e.category == topCurrent.key)
          .fold<int>(0, (s, e) => s + e.amountMinor);
      otherSum += cat / total;
      n++;
    }
    if (n == 0) return const SizedBox.shrink();
    final avg = otherSum / n;
    final diff = avg > 0 ? ((currentShare - avg) / avg) * 100 : 0.0;
    return Text(
      l.overviewCategoryAnomalyText(
        '${categoryEmoji(topCurrent.key)} ${categoryLabel(context, topCurrent.key)}',
        diff.toStringAsFixed(0),
      ),
    );
  }

  Widget _bigStat(
    BuildContext context, {
    required String label,
    required String value,
    bool emphasize = false,
    Color? valueColor,
    List<_StatMetaItem> rightMeta = const [],
  }) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: theme.textTheme.labelLarge?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 4),
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Expanded(
              child: Text(
                value,
                style:
                    (emphasize
                            ? theme.textTheme.headlineMedium
                            : theme.textTheme.titleLarge)
                        ?.copyWith(
                          fontWeight: FontWeight.w800,
                          color: valueColor,
                        ),
              ),
            ),
            if (rightMeta.isNotEmpty)
              Row(
                children: rightMeta
                    .map(
                      (m) => Padding(
                        padding: const EdgeInsets.only(left: 14),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              m.label,
                              style: theme.textTheme.labelSmall?.copyWith(
                                color: theme.colorScheme.onSurfaceVariant,
                              ),
                            ),
                            Text(
                              m.value,
                              style: theme.textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.w600,
                                color: theme.colorScheme.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                    .toList(),
              ),
          ],
        ),
      ],
    );
  }

  Widget _mini(BuildContext context, String k, String v) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(k, style: theme.textTheme.labelSmall),
        Text(
          v,
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }

  Widget _progressCompareRow(
    BuildContext context, {
    required String label,
    required double value,
  }) {
    final theme = Theme.of(context);
    return Row(
      children: [
        SizedBox(
          width: 72,
          child: Text(
            label,
            style: theme.textTheme.labelSmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: value,
              minHeight: 6,
              backgroundColor: theme.colorScheme.surfaceContainerHighest,
            ),
          ),
        ),
        const SizedBox(width: 8),
        Text(
          '${(value * 100).toStringAsFixed(0)}%',
          style: theme.textTheme.labelSmall?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}

class _MemberDaySpend {
  const _MemberDaySpend({required this.name, required this.amountMinor});
  final String name;
  final int amountMinor;
}

class _StatMetaItem {
  const _StatMetaItem({required this.label, required this.value});
  final String label;
  final String value;
}
