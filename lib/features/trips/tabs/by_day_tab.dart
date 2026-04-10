import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:travel_budget_app/app_providers.dart';
import 'package:travel_budget_app/core/expense_categories.dart';
import 'package:travel_budget_app/core/money.dart';
import 'package:travel_budget_app/core/trip_dates.dart';
import 'package:travel_budget_app/data/drift/database.dart';
import 'package:travel_budget_app/domain/split_calculator.dart';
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
      error: (e, _) => Center(child: Text('$e')),
      data: (persons) {
        final personMap = {for (final p in persons) p.id: p};
        return expensesAsync.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, _) => Center(child: Text('$e')),
          data: (expenses) {
            return ListView.builder(
              padding: const EdgeInsets.fromLTRB(12, 8, 12, 120),
              itemCount: dayCount + 1,
              itemBuilder: (context, i) {
                if (i == 0) {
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
                  return Card(
                    margin: const EdgeInsets.only(bottom: 6),
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(10, 8, 8, 8),
                      child: Column(
                        children: [
                          SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              children: [
                                Text(
                                  l.byDayTrendTitle,
                                  style: theme.textTheme.labelLarge,
                                ),
                              ],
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
                                Colors.red.shade400,
                                ratio.clamp(0.0, 1.0),
                              )!;
                              return Tooltip(
                                message:
                                    '${formatTripDayLabel(context, start, d)} ${formatMoneyFromMinor(dayTotals[d], trip.currency)}',
                                child: Container(
                                  width: 16,
                                  height: 16,
                                  decoration: BoxDecoration(
                                    color: color,
                                    borderRadius: BorderRadius.circular(4),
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
                  );
                }
                final dayIndex = i - 1;
                final dayExpenses = expenses
                    .where((e) => e.dayIndex == dayIndex)
                    .toList();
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
                                  '${categoryLabel(context, entry.key)} ${formatMoneyFromMinor(entry.value, trip.currency)}',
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
              },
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
    if (n == 1) return 0;
    final w = chartWidth - _pad * 2;
    if (w <= 0) return 0;
    final x = (localDx - _pad).clamp(0.0, w);
    final i = ((x / w) * (n - 1)).round();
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
            return SizedBox(
              height: _chartHeight,
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTapDown: (d) {
                  final idx = _dayIndexFromTapX(
                    d.localPosition.dx,
                    constraints.maxWidth,
                  );
                  setState(() {
                    _selectedDayIndex = _selectedDayIndex == idx ? null : idx;
                  });
                },
                onLongPress: () {
                  setState(() => _selectedDayIndex = null);
                },
                child: CustomPaint(
                  size: Size(constraints.maxWidth, _chartHeight),
                  painter: _TrendPainter(
                    totals: totals,
                    counts: counts,
                    maxTotal: maxTotal == 0 ? 1 : maxTotal,
                    maxCount: maxCount == 0 ? 1 : maxCount,
                    amountColor: Theme.of(context).colorScheme.primary,
                    countColor: Theme.of(context).colorScheme.tertiary,
                    axisColor: Theme.of(context).colorScheme.outline,
                    selectedIndex: selected,
                  ),
                ),
              ),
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
            const SizedBox(width: 12),
            _LegendDot(
              color: Theme.of(context).colorScheme.tertiary,
              text: l.byDayTrendCountLegend,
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

class _TrendPainter extends CustomPainter {
  _TrendPainter({
    required this.totals,
    required this.counts,
    required this.maxTotal,
    required this.maxCount,
    required this.amountColor,
    required this.countColor,
    required this.axisColor,
    this.selectedIndex,
  });

  final List<int> totals;
  final List<int> counts;
  final int maxTotal;
  final int maxCount;
  final Color amountColor;
  final Color countColor;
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

    if (selectedIndex != null &&
        selectedIndex! >= 0 &&
        selectedIndex! < totals.length) {
      final sx = totals.length == 1
          ? pad + w / 2
          : pad + (w * selectedIndex! / (totals.length - 1));
      final fill = Paint()
        ..color = axisColor.withValues(alpha: 0.12)
        ..style = PaintingStyle.fill;
      canvas.drawRect(Rect.fromLTRB(sx - 10, pad, sx + 10, pad + h), fill);
      final vline = Paint()
        ..color = axisColor.withValues(alpha: 0.45)
        ..strokeWidth = 1;
      canvas.drawLine(Offset(sx, pad), Offset(sx, pad + h), vline);
    }

    if (totals.length == 1) {
      final x = pad + w / 2;
      final yAmount = pad + h - (h * totals[0] / maxTotal);
      final yCount = pad + h - (h * counts[0] / maxCount);
      _drawDot(canvas, Offset(x, yAmount), amountColor);
      _drawDot(canvas, Offset(x, yCount), countColor);
      return;
    }

    final amountPath = Path();
    final countPath = Path();
    for (var i = 0; i < totals.length; i++) {
      final x = pad + (w * i / (totals.length - 1));
      final yAmount = pad + h - (h * totals[i] / maxTotal);
      final yCount = pad + h - (h * counts[i] / maxCount);
      if (i == 0) {
        amountPath.moveTo(x, yAmount);
        countPath.moveTo(x, yCount);
      } else {
        amountPath.lineTo(x, yAmount);
        countPath.lineTo(x, yCount);
      }
    }
    canvas.drawPath(
      amountPath,
      Paint()
        ..color = amountColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.2,
    );
    canvas.drawPath(
      countPath,
      Paint()
        ..color = countColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.2,
    );
    for (var i = 0; i < totals.length; i++) {
      final x = pad + (w * i / (totals.length - 1));
      final yAmount = pad + h - (h * totals[i] / maxTotal);
      final yCount = pad + h - (h * counts[i] / maxCount);
      _drawDot(canvas, Offset(x, yAmount), amountColor);
      _drawDot(canvas, Offset(x, yCount), countColor);
    }
  }

  void _drawDot(Canvas canvas, Offset c, Color color) {
    canvas.drawCircle(c, 3.5, Paint()..color = color);
  }

  @override
  bool shouldRepaint(covariant _TrendPainter oldDelegate) {
    return oldDelegate.totals != totals ||
        oldDelegate.counts != counts ||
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
