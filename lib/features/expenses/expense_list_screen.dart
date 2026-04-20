import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:travel_budget_app/app_providers.dart';
import 'package:travel_budget_app/core/auth/friendly_auth_message.dart';
import 'package:travel_budget_app/core/expense_categories.dart';
import 'package:travel_budget_app/core/money.dart';
import 'package:travel_budget_app/core/trip_dates.dart';
import 'package:travel_budget_app/l10n/app_localizations.dart';
import 'package:travel_budget_app/widgets/page_shell.dart';
import 'package:travel_budget_app/widgets/line_bottom_action.dart';
import 'package:travel_budget_app/widgets/travel_line_icons.dart';
import 'package:travel_budget_app/widgets/empty_state.dart';

enum _ExpenseSort {
  dateDesc,
  amountDesc,
  amountAsc,
}

class ExpenseListScreenStateful extends ConsumerStatefulWidget {
  const ExpenseListScreenStateful({super.key, required this.tripId});
  final int tripId;
  @override
  ConsumerState<ExpenseListScreenStateful> createState() =>
      _ExpenseListScreenStatefulState();
}

class _ExpenseListScreenStatefulState
    extends ConsumerState<ExpenseListScreenStateful> {
  bool _selectMode = false;
  final Set<int> _selected = {};
  final _searchCtrl = TextEditingController();
  String? _categoryFilter;
  int? _payerFilter;
  int? _dayFilter;
  _ExpenseSort _sort = _ExpenseSort.dateDesc;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l = AppLocalizations.of(context)!;
    final tripAsync = ref.watch(tripStreamProvider(widget.tripId));
    final expensesAsync = ref.watch(expensesStreamProvider(widget.tripId));
    final personsAsync = ref.watch(personsStreamProvider(widget.tripId));

    return PageShell(
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            _selectMode
                ? l.selectedTripsTitle(_selected.length)
                : l.expenseListTitle,
          ),
          actions: [
            if (_selectMode)
              IconButton(
                icon: const Icon(Icons.edit_outlined),
                onPressed: _selected.isEmpty
                    ? null
                    : () async {
                        final picked = await showModalBottomSheet<String>(
                          context: context,
                          builder: (c) => SafeArea(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                ListTile(
                                  title: Text(l.bulkChangeCategory),
                                  onTap: () => Navigator.pop(c, 'category'),
                                ),
                                ListTile(
                                  title: Text(l.bulkChangePayer),
                                  onTap: () => Navigator.pop(c, 'payer'),
                                ),
                              ],
                            ),
                          ),
                        );
                        if (!context.mounted) return;
                        if (picked == 'category') {
                          final category = await showModalBottomSheet<String>(
                            context: context,
                            builder: (c) => SafeArea(
                              child: ListView(
                                shrinkWrap: true,
                                children: kExpenseCategoryKeys
                                    .map(
                                      (cat) => ListTile(
                                        title: Text(
                                          '${categoryEmoji(cat)} ${categoryLabel(context, cat)}',
                                        ),
                                        onTap: () => Navigator.pop(c, cat),
                                      ),
                                    )
                                    .toList(),
                              ),
                            ),
                          );
                          if (category != null) {
                            await ref
                                .read(expenseRepositoryProvider)
                                .bulkUpdateCategory(_selected, category);
                          }
                        } else if (picked == 'payer') {
                          if (!context.mounted) return;
                          final persons = await ref
                              .read(tripRepositoryProvider)
                              .personsOnce(widget.tripId);
                          if (!context.mounted) return;
                          final payer = await showModalBottomSheet<int>(
                            context: context,
                            builder: (c) => SafeArea(
                              child: ListView(
                                shrinkWrap: true,
                                children: persons
                                    .map(
                                      (p) => ListTile(
                                        title: Text(p.name),
                                        onTap: () => Navigator.pop(c, p.id),
                                      ),
                                    )
                                    .toList(),
                              ),
                            ),
                          );
                          if (payer != null) {
                            await ref
                                .read(expenseRepositoryProvider)
                                .bulkUpdatePayer(_selected, payer);
                          }
                        }
                        setState(() {
                          _selected.clear();
                          _selectMode = false;
                        });
                      },
              )
            else
              const SizedBox.shrink(),
            if (_selectMode)
              IconButton(
                icon: const Icon(Icons.delete_outline),
                onPressed: _selected.isEmpty
                    ? null
                    : () async {
                        final repo = ref.read(expenseRepositoryProvider);
                        for (final id in _selected) {
                          await repo.softDeleteExpense(id, widget.tripId);
                        }
                        setState(() {
                          _selected.clear();
                          _selectMode = false;
                        });
                      },
              )
            else
              IconButton(
                icon: const Icon(Icons.checklist_outlined),
                onPressed: () => setState(() => _selectMode = true),
              ),
          ],
        ),
        body: tripAsync.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, _) => Center(child: Text(l.errorCenterText(userFacingErrorDetail(l, e)))),
          data: (trip) {
            if (trip == null) return Center(child: Text(l.tripNotFound));
            final start = DateTime.fromMillisecondsSinceEpoch(
              trip.startDateMillis,
            );
            return expensesAsync.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) => Center(child: Text(l.errorCenterText(userFacingErrorDetail(l, e)))),
              data: (list) {
                if (list.isEmpty) {
                  return EmptyState(
                    title: l.emptyExpenseListTitle,
                    subtitle: l.emptyExpenseListSubtitle,
                    iconOverride: SizedBox(
                      width: 52,
                      height: 52,
                      child: RecordExpenseLineIcon(
                        size: 52,
                        color: theme.colorScheme.onSurfaceVariant
                            .withValues(alpha: 0.4),
                      ),
                    ),
                    action: FilledButton.tonal(
                      onPressed: () =>
                          context.push('/trip/${widget.tripId}/expense/new'),
                      child: Text(l.addExpenseBottomNavLabel),
                    ),
                  );
                }
                final filtered = list.where((e) {
                  if (_searchCtrl.text.trim().isNotEmpty &&
                      !e.title.toLowerCase().contains(
                        _searchCtrl.text.trim().toLowerCase(),
                      )) {
                    return false;
                  }
                  if (_categoryFilter != null &&
                      e.category != _categoryFilter) {
                    return false;
                  }
                  if (_payerFilter != null && e.payerPersonId != _payerFilter) {
                    return false;
                  }
                  if (_dayFilter != null && e.dayIndex != _dayFilter) {
                    return false;
                  }
                  return true;
                }).toList();
                switch (_sort) {
                  case _ExpenseSort.dateDesc:
                    filtered.sort(
                      (a, b) => b.createdAtMillis.compareTo(a.createdAtMillis),
                    );
                    break;
                  case _ExpenseSort.amountDesc:
                    filtered.sort(
                      (a, b) => b.amountMinor.compareTo(a.amountMinor),
                    );
                    break;
                  case _ExpenseSort.amountAsc:
                    filtered.sort(
                      (a, b) => a.amountMinor.compareTo(b.amountMinor),
                    );
                    break;
                }
                if (filtered.isEmpty) {
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 32),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.filter_alt_outlined,
                            size: 44,
                            color: theme.colorScheme.onSurfaceVariant
                                .withValues(alpha: 0.45),
                          ),
                          const SizedBox(height: 20),
                          Text(
                            l.expenseListFilteredEmptyTitle,
                            textAlign: TextAlign.center,
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            l.expenseListFilteredEmptySubtitle,
                            textAlign: TextAlign.center,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                              height: 1.55,
                            ),
                          ),
                          const SizedBox(height: 24),
                          FilledButton.tonal(
                            onPressed: () => setState(() {
                              _searchCtrl.clear();
                              _categoryFilter = null;
                              _payerFilter = null;
                              _dayFilter = null;
                            }),
                            child: Text(l.expenseListClearFiltersButton),
                          ),
                        ],
                      ),
                    ),
                  );
                }
                return ListView.separated(
                  padding: const EdgeInsets.fromLTRB(12, 8, 12, 24),
                  itemCount: filtered.length + 1,
                  separatorBuilder: (context, _) =>
                      const SizedBox(height: 8),
                  itemBuilder: (context, i) {
                    if (i == 0) {
                      return Card(
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(12, 8, 12, 10),
                          child: Column(
                            children: [
                              TextField(
                                controller: _searchCtrl,
                                decoration: InputDecoration(
                                  isDense: true,
                                  contentPadding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 12,
                                  ),
                                  hintText: l.expenseListSearchHint,
                                  prefixIcon: const Icon(Icons.search),
                                  suffixIcon: _searchCtrl.text.isEmpty
                                      ? null
                                      : IconButton(
                                          icon: const Icon(Icons.clear),
                                          onPressed: () {
                                            _searchCtrl.clear();
                                            setState(() {});
                                          },
                                        ),
                                ),
                                onChanged: (_) => setState(() {}),
                              ),
                              const SizedBox(height: 8),
                              Column(
                                crossAxisAlignment:
                                    CrossAxisAlignment.stretch,
                                children: [
                                  Align(
                                    alignment: Alignment.centerLeft,
                                    child: Wrap(
                                  spacing: 8,
                                  runSpacing: 6,
                                  children: [
                                    FilterChip(
                                      label: Text(
                                        _categoryFilter == null
                                            ? l.byDayFilterCategoryLabel
                                            : '${categoryEmoji(_categoryFilter!)} ${categoryLabel(
                                                context,
                                                _categoryFilter!,
                                              )}',
                                        style:
                                            theme.textTheme.labelMedium?.copyWith(
                                          color: theme.colorScheme.onSurface,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                      selected: _categoryFilter != null,
                                      visualDensity: VisualDensity.compact,
                                      backgroundColor: theme.colorScheme.surface,
                                      selectedColor:
                                          theme.colorScheme.primaryContainer,
                                      side: BorderSide(
                                        color: theme.colorScheme.outline
                                            .withValues(alpha: 0.45),
                                      ),
                                      onSelected: (_) async {
                                        final picked =
                                            await showModalBottomSheet<String?>(
                                              context: context,
                                              builder: (c) => SafeArea(
                                                child: ListView(
                                                  shrinkWrap: true,
                                                  children: [
                                                    ListTile(
                                                      title: Text(
                                                        l.byDayFilterAllOption,
                                                      ),
                                                      onTap: () =>
                                                          Navigator.pop(
                                                            c,
                                                            null,
                                                          ),
                                                    ),
                                                    ...kExpenseCategoryKeys.map(
                                                      (cat) => ListTile(
                                                        title: Text(
                                                          '${categoryEmoji(cat)} ${categoryLabel(
                                                            context,
                                                            cat,
                                                          )}',
                                                        ),
                                                        onTap: () =>
                                                            Navigator.pop(
                                                              c,
                                                              cat,
                                                            ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            );
                                        setState(
                                          () => _categoryFilter = picked,
                                        );
                                      },
                                    ),
                                    FilterChip(
                                      label: Text(
                                        _payerFilter == null
                                            ? l.byDayFilterPayerLabel
                                            : () {
                                                final persons =
                                                    personsAsync.valueOrNull ??
                                                    const [];
                                                for (final p in persons) {
                                                  if (p.id == _payerFilter) {
                                                    return p.name;
                                                  }
                                                }
                                                return l.byDayFilterPayerLabel;
                                              }(),
                                        style:
                                            theme.textTheme.labelMedium?.copyWith(
                                          color: theme.colorScheme.onSurface,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                      selected: _payerFilter != null,
                                      visualDensity: VisualDensity.compact,
                                      backgroundColor: theme.colorScheme.surface,
                                      selectedColor:
                                          theme.colorScheme.primaryContainer,
                                      side: BorderSide(
                                        color: theme.colorScheme.outline
                                            .withValues(alpha: 0.45),
                                      ),
                                      onSelected: (_) async {
                                        final persons =
                                            personsAsync.valueOrNull ?? [];
                                        final picked =
                                            await showModalBottomSheet<int?>(
                                              context: context,
                                              builder: (c) => SafeArea(
                                                child: ListView(
                                                  shrinkWrap: true,
                                                  children: [
                                                    ListTile(
                                                      title: Text(
                                                        l.byDayFilterAllOption,
                                                      ),
                                                      onTap: () =>
                                                          Navigator.pop(
                                                            c,
                                                            null,
                                                          ),
                                                    ),
                                                    ...persons.map(
                                                      (p) => ListTile(
                                                        title: Text(p.name),
                                                        onTap: () =>
                                                            Navigator.pop(
                                                              c,
                                                              p.id,
                                                            ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            );
                                        setState(() => _payerFilter = picked);
                                      },
                                    ),
                                    FilterChip(
                                      label: Text(
                                        _dayFilter == null
                                            ? l.expenseListDayFilterLabel
                                            : formatTripDayLabel(
                                                context,
                                                start,
                                                _dayFilter!,
                                              ),
                                        style:
                                            theme.textTheme.labelMedium?.copyWith(
                                          color: theme.colorScheme.onSurface,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                      selected: _dayFilter != null,
                                      visualDensity: VisualDensity.compact,
                                      backgroundColor: theme.colorScheme.surface,
                                      selectedColor:
                                          theme.colorScheme.primaryContainer,
                                      side: BorderSide(
                                        color: theme.colorScheme.outline
                                            .withValues(alpha: 0.45),
                                      ),
                                      onSelected: (_) async {
                                        final picked =
                                            await showModalBottomSheet<int?>(
                                              context: context,
                                              builder: (c) => SafeArea(
                                                child: ListView(
                                                  shrinkWrap: true,
                                                  children: [
                                                    ListTile(
                                                      title: Text(
                                                        l.byDayFilterAllOption,
                                                      ),
                                                      onTap: () =>
                                                          Navigator.pop(
                                                            c,
                                                            null,
                                                          ),
                                                    ),
                                                    ...List.generate(
                                                      tripDayCount(
                                                        start,
                                                        DateTime.fromMillisecondsSinceEpoch(
                                                          trip.endDateMillis,
                                                        ),
                                                      ),
                                                      (d) => ListTile(
                                                        title: Text(
                                                          formatTripDayLabel(
                                                            context,
                                                            start,
                                                            d,
                                                          ),
                                                        ),
                                                        onTap: () =>
                                                            Navigator.pop(c, d),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            );
                                        setState(() => _dayFilter = picked);
                                      },
                                    ),
                                  ],
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  Align(
                                    alignment: Alignment.centerRight,
                                    child: PopupMenuButton<_ExpenseSort>(
                                      tooltip: l.expenseListSortMenuTooltip,
                                      onSelected: (v) =>
                                          setState(() => _sort = v),
                                      itemBuilder: (c) => [
                                        PopupMenuItem(
                                          value: _ExpenseSort.dateDesc,
                                          child: Text(
                                            l.expenseListSortDateDesc,
                                          ),
                                        ),
                                        PopupMenuItem(
                                          value: _ExpenseSort.amountDesc,
                                          child: Text(
                                            l.expenseListSortAmountDesc,
                                          ),
                                        ),
                                        PopupMenuItem(
                                          value: _ExpenseSort.amountAsc,
                                          child: Text(
                                            l.expenseListSortAmountAsc,
                                          ),
                                        ),
                                      ],
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Icon(
                                            Icons.sort,
                                            size: 18,
                                            color: theme.colorScheme.primary,
                                          ),
                                          const SizedBox(width: 6),
                                          Text(
                                            _sort == _ExpenseSort.dateDesc
                                                ? l.expenseListSortDateDesc
                                                : _sort ==
                                                        _ExpenseSort.amountDesc
                                                    ? l.expenseListSortAmountDesc
                                                    : l.expenseListSortAmountAsc,
                                            style: theme.textTheme.labelMedium
                                                ?.copyWith(
                                              color: theme.colorScheme.primary,
                                              fontWeight: FontWeight.w700,
                                            ),
                                          ),
                                          Icon(
                                            Icons.arrow_drop_down,
                                            color: theme.colorScheme.primary,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    }
                    final e = filtered[i - 1];
                    return Card(
                      child: ListTile(
                        onLongPress: () {
                          setState(() {
                            _selectMode = true;
                            if (_selected.contains(e.id)) {
                              _selected.remove(e.id);
                            } else {
                              _selected.add(e.id);
                            }
                          });
                        },
                        onTap: () {
                          if (_selectMode) {
                            setState(() {
                              if (_selected.contains(e.id)) {
                                _selected.remove(e.id);
                              } else {
                                _selected.add(e.id);
                              }
                            });
                            return;
                          }
                          context.push(
                            '/trip/${widget.tripId}/expense/${e.id}',
                          );
                        },
                        leading: _selectMode
                            ? Icon(
                                _selected.contains(e.id)
                                    ? Icons.check_circle
                                    : Icons.circle_outlined,
                                color: theme.colorScheme.primary,
                              )
                            : null,
                        title: Text(e.title),
                        subtitle: Text(
                          '${categoryEmoji(e.category)} ${categoryLabel(context, e.category)} · ${formatTripDayLabel(context, start, e.dayIndex)}',
                        ),
                        trailing: Text(
                          formatMoneyFromMinor(e.amountMinor, trip.currency),
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    );
                  },
                );
              },
            );
          },
        ),
        bottomNavigationBar: LineBottomAction(
          onPressed: () => context.push('/trip/${widget.tripId}/expense/new'),
          icon: const RecordExpenseLineIcon(size: 22),
          label: l.addExpenseBottomNavLabel,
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
