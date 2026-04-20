import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:linked_scroll_controller/linked_scroll_controller.dart';
import 'package:travel_budget_app/app_providers.dart';
import 'package:travel_budget_app/core/auth/friendly_auth_message.dart';
import 'package:travel_budget_app/core/money.dart';
import 'package:travel_budget_app/core/theme/app_theme.dart';
import 'package:travel_budget_app/core/trip_dates.dart';
import 'package:travel_budget_app/data/drift/database.dart';
import 'package:travel_budget_app/l10n/app_localizations.dart';

const _nameColW = 88.0;
const _dayColW = 78.0;
const _cellH = 46.0;
const _headerH = 36.0;
const _subHeaderH = 28.0;

class MatrixTab extends ConsumerStatefulWidget {
  const MatrixTab({super.key, required this.trip, this.embeddedInScroll = false});

  final Trip trip;
  /// When true, used inside another scroll view (e.g. By day tab).
  final bool embeddedInScroll;

  @override
  ConsumerState<MatrixTab> createState() => _MatrixTabState();
}

class _MatrixTabState extends ConsumerState<MatrixTab> {
  LinkedScrollControllerGroup? _group;
  ScrollController? _headerScroll;
  ScrollController? _subScroll;
  final List<ScrollController> _rowScrolls = [];

  void _ensureRows(int n) {
    if (_group == null) {
      _group = LinkedScrollControllerGroup();
      _headerScroll = _group!.addAndGet();
      _subScroll = _group!.addAndGet();
    }
    while (_rowScrolls.length < n) {
      _rowScrolls.add(_group!.addAndGet());
    }
    while (_rowScrolls.length > n) {
      _rowScrolls.removeLast().dispose();
    }
  }

  @override
  void dispose() {
    _headerScroll?.dispose();
    _subScroll?.dispose();
    for (final c in _rowScrolls) {
      c.dispose();
    }
    super.dispose();
  }

  Color _matrixCellForeground(
    ThemeData theme, {
    required int paid,
    required int share,
  }) {
    if (paid == 0 && share == 0) {
      return theme.colorScheme.onSurface.withValues(alpha: 0.58);
    }
    if (paid == share) {
      return theme.colorScheme.onPrimaryContainer;
    }
    if (paid > share) {
      return theme.colorScheme.onTertiaryContainer;
    }
    return theme.colorScheme.onSecondaryContainer;
  }

  Color _cellTint(
    ThemeData theme, {
    required int paid,
    required int share,
  }) {
    final cs = theme.colorScheme;
    if (paid == 0 && share == 0) {
      return cs.surfaceContainerHighest.withValues(alpha: 0.25);
    }
    if (paid == share) {
      return cs.primaryContainer.withValues(alpha: 0.28);
    }
    if (paid > share) {
      return cs.tertiaryContainer.withValues(alpha: theme.brightness == Brightness.dark ? 0.42 : 0.72);
    }
    return cs.secondaryContainer.withValues(alpha: theme.brightness == Brightness.dark ? 0.38 : 0.72);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l = AppLocalizations.of(context)!;
    final desk = theme.extension<DraftingDeskTheme>()!;
    final t = widget.trip;
    final start = DateTime.fromMillisecondsSinceEpoch(t.startDateMillis);
    final end = DateTime.fromMillisecondsSinceEpoch(t.endDateMillis);
    final dayCount = tripDayCount(start, end);
    final personsAsync = ref.watch(personsStreamProvider(t.id));
    final matrixAsync = ref.watch(matrixSumsProvider(t.id));
    final paidMatrix = ref.watch(payerPaidByDayMatrixProvider(t.id));
    final billByDay = ref.watch(expenseBillTotalsByDayProvider(t.id));

    final budget = t.totalBudgetMinor;
    final persons = personsAsync.valueOrNull ?? [];
    final grid = persons.length * dayCount;
    final suggest = budget != null && grid > 0 ? budget ~/ grid : null;

    _ensureRows(persons.length);

    return personsAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, _) => Center(child: Text(l.errorCenterText(userFacingErrorDetail(l, e)))),
      data: (_) {
        if (persons.isEmpty) {
          final msg = Text(l.pleaseAddMembersFirst);
          if (widget.embeddedInScroll) {
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 8),
              child: msg,
            );
          }
          return Center(child: msg);
        }
        return matrixAsync.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, _) => Center(child: Text(l.errorCenterText(userFacingErrorDetail(l, e)))),
          data: (shareMatrix) {
            var mismatchCells = 0;
            for (final p in persons) {
              final sm = shareMatrix[p.id] ?? {};
              final pm = paidMatrix[p.id] ?? {};
              for (var d = 0; d < dayCount; d++) {
                final a = pm[d] ?? 0;
                final b = sm[d] ?? 0;
                if (a != b && (a > 0 || b > 0)) mismatchCells++;
              }
            }

            final spent = ref.watch(tripSpentProvider(t.id));
            final budgetPct = budget != null && budget > 0
                ? ((spent / budget) * 100).clamp(0, 999).round()
                : null;
            final now = DateTime.now();
            final today = DateTime(now.year, now.month, now.day);
            final tripStart = DateTime(start.year, start.month, start.day);
            final tripEnd = DateTime(end.year, end.month, end.day);
            final totalDays = dayCount;
            final elapsed = today.isBefore(tripStart)
                ? 0
                : (today.isAfter(tripEnd)
                      ? totalDays
                      : today.difference(tripStart).inDays + 1);
            final timePct = totalDays > 0
                ? ((elapsed / totalDays) * 100).round().clamp(0, 100)
                : 0;

            Widget dayColumns({
              required ScrollController? controller,
              required double height,
              required Widget Function(int d) cellBuilder,
            }) {
              return SingleChildScrollView(
                controller: controller,
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: List.generate(dayCount, (d) {
                    return SizedBox(
                      width: _dayColW,
                      height: height,
                      child: cellBuilder(d),
                    );
                  }),
                ),
              );
            }

            return ListView(
              shrinkWrap: widget.embeddedInScroll,
              physics: widget.embeddedInScroll
                  ? const NeverScrollableScrollPhysics()
                  : null,
              padding: widget.embeddedInScroll
                  ? const EdgeInsets.fromLTRB(12, 0, 12, 40)
                  : const EdgeInsets.fromLTRB(12, 8, 12, 96),
              children: [
                if (!widget.embeddedInScroll) ...[
                  Text(
                    l.matrixTableTitle,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 6),
                ] else
                  const SizedBox(height: 2),
                Text(
                  l.matrixTableIntro,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurface.withValues(alpha: 0.78),
                    height: 1.35,
                  ),
                ),
                if (suggest != null) ...[
                  const SizedBox(height: 8),
                  Text(
                    l.matrixBudgetHintLine(
                      formatMoneyFromMinor(suggest, t.currency),
                    ),
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: theme.colorScheme.onSurface.withValues(alpha: 0.76),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ] else ...[
                  const SizedBox(height: 8),
                  Text(
                    l.matrixNoBudgetTableHint,
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: theme.colorScheme.onSurface.withValues(alpha: 0.76),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
                const SizedBox(height: 12),
                Wrap(
                  spacing: 10,
                  runSpacing: 8,
                  children: [
                    _legendSwatch(
                      context,
                      color: theme.colorScheme.primaryContainer.withValues(
                        alpha: 0.35,
                      ),
                      label: l.matrixLegendBalanced,
                    ),
                    _legendSwatch(
                      context,
                      color: theme.colorScheme.tertiaryContainer.withValues(
                        alpha: theme.brightness == Brightness.dark ? 0.42 : 0.72,
                      ),
                      label: l.matrixLegendPaidMore,
                    ),
                    _legendSwatch(
                      context,
                      color: theme.colorScheme.secondaryContainer.withValues(
                        alpha: theme.brightness == Brightness.dark ? 0.38 : 0.72,
                      ),
                      label: l.matrixLegendShareMore,
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  '${l.matrixLegendPaidShort} · ${l.matrixLegendShareShort}',
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: theme.colorScheme.onSurface.withValues(alpha: 0.8),
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 14),
                Container(
                  padding: const EdgeInsets.fromLTRB(10, 8, 10, 8),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.surfaceContainerHighest.withValues(
                      alpha: 0.35,
                    ),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: theme.colorScheme.outlineVariant.withValues(
                        alpha: 0.65,
                      ),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l.matrixStatSummaryTitle,
                        style: theme.textTheme.labelLarge?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        l.matrixStatMismatchCells(mismatchCells),
                        style: theme.textTheme.bodySmall?.copyWith(
                          height: 1.3,
                          color: theme.colorScheme.onSurface.withValues(
                            alpha: 0.88,
                          ),
                        ),
                      ),
                      if (budgetPct != null) ...[
                        const SizedBox(height: 4),
                        Text(
                          l.matrixStatBudgetProgress(budgetPct, timePct),
                          style: theme.textTheme.bodySmall?.copyWith(
                            height: 1.3,
                            color: theme.colorScheme.onSurface.withValues(
                              alpha: 0.88,
                            ),
                          ),
                        ),
                      ] else ...[
                        const SizedBox(height: 4),
                        Text(
                          l.matrixStatNoBudgetForProgress,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onSurface.withValues(
                              alpha: 0.78,
                            ),
                            height: 1.3,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: _nameColW,
                      child: Column(
                        children: [
                          _fixedCorner(
                            theme,
                            desk,
                            height: _headerH,
                            child: Text(
                              l.matrixCornerLabel,
                              style: theme.textTheme.labelSmall?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                          _fixedCorner(
                            theme,
                            desk,
                            height: _subHeaderH,
                            child: Text(
                              l.matrixDayBillsRowLabel,
                              style: theme.textTheme.labelSmall,
                              maxLines: 2,
                              textAlign: TextAlign.center,
                            ),
                          ),
                          ...List.generate(persons.length, (pi) {
                            final p = persons[pi];
                            return Container(
                              width: _nameColW,
                              height: _cellH,
                              alignment: Alignment.centerLeft,
                              padding: const EdgeInsets.only(left: 4, right: 4),
                              decoration: BoxDecoration(
                                border: Border(
                                  bottom: BorderSide(color: desk.gridLine),
                                ),
                              ),
                              child: Row(
                                children: [
                                  Container(
                                    width: 7,
                                    height: 7,
                                    decoration: BoxDecoration(
                                      color: Color(p.colorArgb),
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                  const SizedBox(width: 6),
                                  Expanded(
                                    child: Text(
                                      p.name,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: theme.textTheme.labelMedium
                                          ?.copyWith(fontWeight: FontWeight.w600),
                                    ),
                                  ),
                                ],
                              ),
                            );
                          }),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          dayColumns(
                            controller: _headerScroll,
                            height: _headerH,
                            cellBuilder: (d) {
                              return Container(
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  border: Border.all(color: desk.gridLine),
                                  color: desk.matrixCellIdle.withValues(
                                    alpha: 0.4,
                                  ),
                                ),
                                child: Text(
                                  'D${d + 1}',
                                  style: theme.textTheme.labelSmall?.copyWith(
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              );
                            },
                          ),
                          dayColumns(
                            controller: _subScroll,
                            height: _subHeaderH,
                            cellBuilder: (d) {
                              final v = billByDay[d] ?? 0;
                              return Container(
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  border: Border.all(color: desk.gridLine),
                                ),
                                child: Text(
                                  v == 0
                                      ? '—'
                                      : formatMoneyFromMinor(v, t.currency),
                                  style: theme.textTheme.labelSmall?.copyWith(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w600,
                                    color: theme.colorScheme.onSurface
                                        .withValues(alpha: 0.82),
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              );
                            },
                          ),
                          ...List.generate(persons.length, (pi) {
                            final p = persons[pi];
                            final rowCtrl = _rowScrolls[pi];
                            final pmapPaid = paidMatrix[p.id] ?? {};
                            final pmapShare = shareMatrix[p.id] ?? {};
                            return SizedBox(
                              height: _cellH,
                              child: dayColumns(
                                controller: rowCtrl,
                                height: _cellH,
                                cellBuilder: (d) {
                                  final paid = pmapPaid[d] ?? 0;
                                  final share = pmapShare[d] ?? 0;
                                  final overSuggest =
                                      suggest != null && share > suggest;
                                  final bg = _cellTint(
                                    theme,
                                    paid: paid,
                                    share: share,
                                  );
                                  final fg = _matrixCellForeground(
                                    theme,
                                    paid: paid,
                                    share: share,
                                  );
                                  return Container(
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                      color: overSuggest
                                          ? Color.lerp(
                                              bg,
                                              desk.matrixCellOver,
                                              0.35,
                                            )!
                                          : bg,
                                      border: Border.all(color: desk.gridLine),
                                    ),
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 2,
                                    ),
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Text(
                                          paid == 0
                                              ? '—'
                                              : formatMoneyFromMinor(
                                                  paid,
                                                  t.currency,
                                                ),
                                          style: theme.textTheme.labelSmall
                                              ?.copyWith(
                                                fontSize: 10,
                                                fontWeight: FontWeight.w700,
                                                color: fg,
                                              ),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                        Text(
                                          share == 0
                                              ? '—'
                                              : formatMoneyFromMinor(
                                                  share,
                                                  t.currency,
                                                ),
                                          style: theme.textTheme.labelSmall
                                              ?.copyWith(
                                                fontSize: 9.5,
                                                fontWeight: FontWeight.w600,
                                                color: fg,
                                              ),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              ),
                            );
                          }),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Text(
                  l.matrixScrollAlignText(
                    formatTripDayLabel(context, start, 0),
                  ),
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: theme.colorScheme.onSurface.withValues(alpha: 0.72),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }

  Widget _legendSwatch(
    BuildContext context, {
    required Color color,
    required String label,
  }) {
    final theme = Theme.of(context);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 14,
          height: 14,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(4),
            border: Border.all(
              color: theme.colorScheme.outlineVariant.withValues(alpha: 0.7),
            ),
          ),
        ),
        const SizedBox(width: 6),
        Text(
          label,
          style: theme.textTheme.labelSmall?.copyWith(
            color: theme.colorScheme.onSurface.withValues(alpha: 0.85),
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _fixedCorner(
    ThemeData theme,
    DraftingDeskTheme desk, {
    required double height,
    required Widget child,
  }) {
    return Container(
      width: _nameColW,
      height: height,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        border: Border.all(color: desk.gridLine),
        color: desk.matrixCellIdle.withValues(alpha: 0.45),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: FittedBox(fit: BoxFit.scaleDown, child: child),
    );
  }
}
