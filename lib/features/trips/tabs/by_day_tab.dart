import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:travel_budget_app/app_providers.dart';
import 'package:travel_budget_app/core/auth/friendly_auth_message.dart';
import 'package:travel_budget_app/core/expense_categories.dart';
import 'package:travel_budget_app/core/money.dart';
import 'package:travel_budget_app/core/trip_dates.dart';
import 'package:travel_budget_app/data/drift/database.dart';
import 'package:travel_budget_app/domain/split_calculator.dart';
import 'package:travel_budget_app/features/trips/tabs/matrix_tab.dart';
import 'package:travel_budget_app/l10n/app_localizations.dart';

class ByDayTab extends ConsumerStatefulWidget {
  const ByDayTab({super.key, required this.trip});

  final Trip trip;

  @override
  ConsumerState<ByDayTab> createState() => _ByDayTabState();
}

class _ByDayTabState extends ConsumerState<ByDayTab> {
  @override
  Widget build(BuildContext context) {
    final trip = widget.trip;
    final l = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final start = DateTime.fromMillisecondsSinceEpoch(trip.startDateMillis);
    final end = DateTime.fromMillisecondsSinceEpoch(trip.endDateMillis);
    final dayCount = tripDayCount(start, end);
    final expensesAsync = ref.watch(expensesStreamProvider(trip.id));
    final personsAsync = ref.watch(personsStreamProvider(trip.id));
    final spent = ref.watch(tripSpentProvider(trip.id));

    return personsAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, _) => Center(child: Text(l.errorCenterText(userFacingErrorDetail(l, e)))),
      data: (persons) {
        final personMap = {for (final p in persons) p.id: p};
        return expensesAsync.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, _) => Center(child: Text(l.errorCenterText(userFacingErrorDetail(l, e)))),
          data: (expenses) {
            final dayTotals = <int>[];
            for (var d = 0; d < dayCount; d++) {
              dayTotals.add(
                expenses
                    .where((e) => e.dayIndex == d)
                    .fold<int>(0, (s, e) => s + e.amountMinor),
              );
            }
            final maxDay = dayTotals.isEmpty
                ? 0
                : dayTotals.reduce((a, b) => a > b ? a : b);

            Widget dayTile(int dayIndex) {
              final dayExpenses =
                  expenses.where((e) => e.dayIndex == dayIndex).toList();
              final dayTotal = dayExpenses.fold<int>(
                0,
                (sum, e) => sum + e.amountMinor,
              );
              final ratio = spent > 0 ? dayTotal / spent : 0.0;
              final label = formatTripDayLabel(context, start, dayIndex);
              final catMap = <String, int>{};
              for (final e in dayExpenses) {
                catMap[e.category] =
                    (catMap[e.category] ?? 0) + e.amountMinor;
              }
              final sortedCats = catMap.entries.toList()
                ..sort((a, b) => b.value.compareTo(a.value));
              final detailExpenses = dayExpenses.toList()
                ..sort((a, b) => b.amountMinor.compareTo(a.amountMinor));
              return Card(
                margin: const EdgeInsets.only(bottom: 6),
                child: ExpansionTile(
                  title: Text(label),
                  subtitle: Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(6),
                          child: LinearProgressIndicator(
                            value: ratio.clamp(0.0, 1.0),
                            minHeight: 6,
                            backgroundColor:
                                theme.colorScheme.surfaceContainerHighest,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: sortedCats.map((entry) {
                            return Chip(
                              visualDensity: VisualDensity.compact,
                              label: Text(
                                '${categoryEmoji(entry.key)} ${categoryLabel(context, entry.key)} ${formatMoneyFromMinor(entry.value, trip.currency)}',
                                style: theme.textTheme.labelSmall,
                              ),
                            );
                          }).toList(),
                        ),
                      ],
                    ),
                  ),
                  trailing: Text(
                    formatMoneyFromMinor(dayTotal, trip.currency),
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                  children: detailExpenses.isEmpty
                      ? [
                          ListTile(
                            dense: true,
                            contentPadding: EdgeInsets.zero,
                            title: Text(l.emptyExpenseListTitle),
                          ),
                        ]
                      : detailExpenses.map((e) {
                          final payerName =
                              personMap[e.payerPersonId]?.name ?? '-';
                          final splitNames = _splitNamesForExpense(
                            e,
                            persons,
                            personMap,
                          );
                          return ListTile(
                            dense: true,
                            contentPadding: EdgeInsets.zero,
                            title: Text(e.title),
                            subtitle: Text(
                              '${l.expensePayerDropdownLabel}: $payerName · ${l.byDaySplitMembersLabel(splitNames)}',
                            ),
                            trailing: Text(
                              formatMoneyFromMinor(
                                e.amountMinor,
                                trip.currency,
                              ),
                              style: theme.textTheme.bodyMedium?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          );
                        }).toList(),
                ),
              ).animate().fade(delay: (28 * dayIndex).ms).slideX(begin: 0.03);
            }

            return Padding(
              padding: const EdgeInsets.fromLTRB(12, 8, 12, 120),
              child: CustomScrollView(
                slivers: [
                SliverToBoxAdapter(
                  child: Card(
                    margin: const EdgeInsets.only(bottom: 6),
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(10, 8, 8, 8),
                      child: Column(
                        children: [
                          Align(
                            alignment: Alignment.centerLeft,
                            child: Text(
                              l.byDayTrendTitle,
                              style: theme.textTheme.labelLarge,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Align(
                            alignment: Alignment.centerLeft,
                            child: Text(
                              l.byDayHeatmapTitle,
                              style: theme.textTheme.labelLarge,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Wrap(
                            spacing: 4,
                            runSpacing: 4,
                            children: List.generate(dayCount, (d) {
                              final ratio = maxDay > 0
                                  ? dayTotals[d] / maxDay
                                  : 0.0;
                              final color = Color.lerp(
                                theme.colorScheme.surfaceContainerHighest,
                                theme.colorScheme.primary,
                                ratio.clamp(0.0, 1.0),
                              )!;
                              final dayLabel =
                                  formatTripDayLabel(context, start, d);
                              final amountLabel = formatMoneyFromMinor(
                                dayTotals[d],
                                trip.currency,
                              );
                              return Semantics(
                                label: l.byDayHeatmapCellSemantics(
                                  dayLabel,
                                  amountLabel,
                                ),
                                button: false,
                                child: Tooltip(
                                  message: '$dayLabel $amountLabel',
                                  child: Container(
                                    width: 16,
                                    height: 16,
                                    decoration: BoxDecoration(
                                      color: color,
                                      borderRadius: BorderRadius.circular(4),
                                      border: Border.all(
                                        color: theme.colorScheme.outline
                                            .withValues(alpha: 0.25),
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            }),
                          ),
                          const SizedBox(height: 10),
                          _ByDayTrendChart(
                            dayCount: dayCount,
                            start: start,
                            currency: trip.currency,
                            expenses: expenses,
                          ),
                          const SizedBox(height: 8),
                          Align(
                            alignment: Alignment.centerLeft,
                            child: Text(
                              l.byDayTrendHint,
                              style: theme.textTheme.labelSmall?.copyWith(
                                color: theme.colorScheme.onSurfaceVariant,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, dayIndex) => dayTile(dayIndex),
                    childCount: dayCount,
                  ),
                ),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.only(top: 12, bottom: 8),
                    child: Text(
                      l.matrixTabLabel,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ),
                SliverToBoxAdapter(
                  child: MatrixTab(
                    trip: trip,
                    embeddedInScroll: true,
                  ),
                ),
              ],
              ),
            );
          },
        );
      },
    );
  }

  String _splitNamesForExpense(
    Expense e,
    List<Person> persons,
    Map<int, Person> personMap,
  ) {
    final split = SplitType.fromDb(e.splitType);
    if (split == SplitType.payerOnly) {
      return personMap[e.payerPersonId]?.name ?? '-';
    }
    final ids = split == SplitType.allMembers
        ? persons.map((p) => p.id).toList()
        : parseSelectedIdsJson(e.selectedPersonIdsJson);
    return ids.map((id) => personMap[id]?.name ?? '-').join('、');
  }
}

class _ByDayTrendChart extends StatefulWidget {
  const _ByDayTrendChart({
    required this.dayCount,
    required this.start,
    required this.currency,
    required this.expenses,
  });

  final int dayCount;
  final DateTime start;
  final String currency;
  final List<Expense> expenses;

  @override
  State<_ByDayTrendChart> createState() => _ByDayTrendChartState();
}

class _ByDayTrendChartState extends State<_ByDayTrendChart> {
  int? _selectedDayIndex;

  static const double _chartHeight = 180;
  static const double _pad = 14;

  int _dayIndexFromTapX(double localDx, double chartWidth) {
    final n = widget.dayCount;
    if (n <= 0) return 0;
    final w = chartWidth - _pad * 2;
    if (w <= 0) return 0;
    final x = (localDx - _pad).clamp(0.0, w);
    final slot = w / n;
    final i = (x / slot).floor();
    return i.clamp(0, n - 1);
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final totals = List<int>.filled(widget.dayCount, 0);
    final counts = List<int>.filled(widget.dayCount, 0);
    for (final e in widget.expenses) {
      if (e.dayIndex < 0 || e.dayIndex >= widget.dayCount) continue;
      totals[e.dayIndex] += e.amountMinor;
      counts[e.dayIndex] += 1;
    }
    final maxTotal = totals.fold<int>(0, (a, b) => a > b ? a : b);
    final maxCount = counts.fold<int>(0, (a, b) => a > b ? a : b);
    final peakIndex = totals.indexWhere((v) => v == maxTotal);
    final selected = _selectedDayIndex;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          l.byDayTrendTapHint,
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 6),
        LayoutBuilder(
          builder: (context, constraints) {
            final theme = Theme.of(context);
            final yTop = formatMoneyFromMinor(maxTotal, widget.currency);
            final yBottom = formatMoneyFromMinor(0, widget.currency);
            final xStart = formatTripDayLabel(context, widget.start, 0);
            final xEnd = formatTripDayLabel(
              context,
              widget.start,
              widget.dayCount > 1 ? widget.dayCount - 1 : 0,
            );
            final xMid = widget.dayCount > 2
                ? formatTripDayLabel(
                    context,
                    widget.start,
                    widget.dayCount ~/ 2,
                  )
                : null;
            const yAxisW = 52.0;
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    SizedBox(
                      width: yAxisW,
                      child: Padding(
                        padding: const EdgeInsets.only(right: 4),
                        child: SizedBox(
                          height: _chartHeight,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                yTop,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: theme.textTheme.labelSmall?.copyWith(
                                  color: theme.colorScheme.onSurfaceVariant,
                                  fontFeatures: const [
                                    FontFeature.tabularFigures(),
                                  ],
                                ),
                              ),
                              Text(
                                yBottom,
                                style: theme.textTheme.labelSmall?.copyWith(
                                  color: theme.colorScheme.onSurfaceVariant,
                                  fontFeatures: const [
                                    FontFeature.tabularFigures(),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: Semantics(
                        label: '${l.byDayTrendTitle}. ${l.byDayTrendHint}',
                        child: SizedBox(
                          height: _chartHeight,
                          child: GestureDetector(
                            behavior: HitTestBehavior.opaque,
                            onTapDown: (d) {
                              final idx = _dayIndexFromTapX(
                                d.localPosition.dx,
                                constraints.maxWidth - yAxisW,
                              );
                              setState(() {
                                _selectedDayIndex =
                                    _selectedDayIndex == idx ? null : idx;
                              });
                            },
                            onLongPress: () {
                              setState(() => _selectedDayIndex = null);
                            },
                            child: CustomPaint(
                              size: Size(
                                constraints.maxWidth - yAxisW,
                                _chartHeight,
                              ),
                              painter: _BarAmountPainter(
                                totals: totals,
                                maxTotal: maxTotal == 0 ? 1 : maxTotal,
                                amountColor: theme.colorScheme.primary,
                                axisColor: theme.colorScheme.outline,
                                selectedIndex: selected,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.only(left: yAxisW, top: 2),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          xStart,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ),
                      if (xMid != null) ...[
                        Expanded(
                          child: Text(
                            xMid,
                            textAlign: TextAlign.center,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ),
                      ],
                      Expanded(
                        child: Text(
                          xEnd,
                          textAlign: TextAlign.end,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: yAxisW, top: 2),
                  child: Row(
                    children: [
                      Text(
                        l.byDayTrendYAxisLabel,
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: theme.colorScheme.outline,
                        ),
                      ),
                      Text(
                        ' · ',
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: theme.colorScheme.outline,
                        ),
                      ),
                      Text(
                        l.byDayTrendXAxisLabel,
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: theme.colorScheme.outline,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
        if (selected != null &&
            selected >= 0 &&
            selected < widget.dayCount) ...[
          const SizedBox(height: 8),
          Card(
            margin: EdgeInsets.zero,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              child: Row(
                children: [
                  Icon(
                    Icons.touch_app_outlined,
                    size: 18,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      l.byDayTrendDayDetail(
                        formatTripDayLabel(context, widget.start, selected),
                        formatMoneyFromMinor(totals[selected], widget.currency),
                        '${counts[selected]}',
                      ),
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
        const SizedBox(height: 6),
        Row(
          children: [
            _LegendDot(
              color: Theme.of(context).colorScheme.primary,
              text: l.byDayTrendAmountLegend,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                l.byDayTrendCountLegend,
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Align(
          alignment: Alignment.centerLeft,
          child: Text(
            l.byDayTrendPeakLabel(
              formatTripDayLabel(
                context,
                widget.start,
                peakIndex < 0 ? 0 : peakIndex,
              ),
              formatMoneyFromMinor(maxTotal, widget.currency),
              '$maxCount',
            ),
            style: Theme.of(context).textTheme.labelSmall,
          ),
        ),
      ],
    );
  }
}

class _BarAmountPainter extends CustomPainter {
  _BarAmountPainter({
    required this.totals,
    required this.maxTotal,
    required this.amountColor,
    required this.axisColor,
    this.selectedIndex,
  });

  final List<int> totals;
  final int maxTotal;
  final Color amountColor;
  final Color axisColor;
  final int? selectedIndex;

  @override
  void paint(Canvas canvas, Size size) {
    const pad = 14.0;
    final w = size.width - pad * 2;
    final h = size.height - pad * 2;
    if (totals.isEmpty) return;

    final axis = Paint()
      ..color = axisColor
      ..strokeWidth = 1;
    canvas.drawLine(Offset(pad, pad + h), Offset(pad + w, pad + h), axis);
    canvas.drawLine(Offset(pad, pad), Offset(pad, pad + h), axis);

    final n = totals.length;
    final slotW = w / n;
    const barFillRatio = 0.58;

    for (var i = 0; i < n; i++) {
      final barW = slotW * barFillRatio;
      final gap = (slotW - barW) / 2;
      final left = pad + i * slotW + gap;
      final barH = maxTotal > 0 ? h * (totals[i] / maxTotal) : 0.0;
      final top = pad + h - barH;
      final r = RRect.fromRectAndRadius(
        Rect.fromLTRB(left, top, left + barW, pad + h),
        const Radius.circular(3),
      );
      final isSel = selectedIndex == i;
      canvas.drawRRect(
        r,
        Paint()
          ..color = isSel
              ? amountColor.withValues(alpha: 0.95)
              : amountColor.withValues(alpha: 0.72),
      );
      if (isSel) {
        canvas.drawRRect(
          r,
          Paint()
            ..color = axisColor.withValues(alpha: 0.55)
            ..style = PaintingStyle.stroke
            ..strokeWidth = 1.5,
        );
      }
    }
  }

  @override
  bool shouldRepaint(covariant _BarAmountPainter oldDelegate) {
    return oldDelegate.totals != totals ||
        oldDelegate.maxTotal != maxTotal ||
        oldDelegate.selectedIndex != selectedIndex;
  }
}

class _LegendDot extends StatelessWidget {
  const _LegendDot({required this.color, required this.text});
  final Color color;
  final String text;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 6),
        Text(text, style: Theme.of(context).textTheme.labelSmall),
      ],
    );
  }
}
