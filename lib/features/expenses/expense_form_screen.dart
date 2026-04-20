import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter/services.dart';
import 'package:travel_budget_app/app_providers.dart';
import 'package:travel_budget_app/core/auth/friendly_auth_message.dart';
import 'package:travel_budget_app/core/auth/auth_service.dart';
import 'package:travel_budget_app/core/vip/vip_service.dart';
import 'package:travel_budget_app/core/expense_categories.dart';
import 'package:travel_budget_app/core/money.dart';
import 'package:travel_budget_app/core/trip_dates.dart';
import 'package:travel_budget_app/data/drift/database.dart';
import 'package:travel_budget_app/domain/split_calculator.dart';
import 'package:travel_budget_app/l10n/app_localizations.dart';
import 'package:travel_budget_app/widgets/page_shell.dart';
import 'package:uuid/uuid.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ExpenseFormScreen extends ConsumerStatefulWidget {
  const ExpenseFormScreen({super.key, required this.tripId, this.expenseId});

  final int tripId;
  final int? expenseId;

  @override
  ConsumerState<ExpenseFormScreen> createState() => _ExpenseFormScreenState();
}

class _ExpenseFormScreenState extends ConsumerState<ExpenseFormScreen> {
  final _titleCtrl = TextEditingController();
  final _amountCtrl = TextEditingController();
  String _category = kExpenseCategoryKeys.first;
  int _dayIndex = 0;
  int? _payerId;
  SplitType _split = SplitType.allMembers;
  final Set<int> _selected = {};
  bool _loading = false;
  bool _expandSplitPreview = false;
  String? _lastEditorUserId;
  String? _resolvedEditorLine;

  bool get isEdit => widget.expenseId != null;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _load());
  }

  Future<void> _load() async {
    final trip = await ref.read(tripRepositoryProvider).getTrip(widget.tripId);
    if (trip == null || !mounted) return;

    if (isEdit) {
      final e = await ref
          .read(expenseRepositoryProvider)
          .getExpense(widget.expenseId!);
      if (e == null || !mounted) return;
      setState(() {
        _lastEditorUserId = e.updatedByUserId;
        _resolvedEditorLine = null;
        _titleCtrl.text = e.title;
        _amountCtrl.text = (e.amountMinor / 100).toStringAsFixed(2);
        _category = kExpenseCategoryKeys.contains(e.category)
            ? e.category
            : kExpenseCategoryKeys.first;
        _dayIndex = e.dayIndex;
        _payerId = e.payerPersonId;
        _split = SplitType.fromDb(e.splitType);
        final extra = parseSelectedIdsJson(e.selectedPersonIdsJson);
        _selected
          ..clear()
          ..addAll(extra);
      });
      await _resolveEditorSubtitle();
    } else {
      if (!mounted) return;
      final start = DateTime.fromMillisecondsSinceEpoch(trip.startDateMillis);
      final end = DateTime.fromMillisecondsSinceEpoch(trip.endDateMillis);
      final defaultDay = dayIndexForCalendarDateInTrip(start, end, DateTime.now());
      setState(() {
        _lastEditorUserId = null;
        _resolvedEditorLine = null;
        _titleCtrl.clear();
        _amountCtrl.clear();
        _category = kExpenseCategoryKeys.first;
        _dayIndex = defaultDay;
        _payerId = null;
        _split = SplitType.allMembers;
        _selected.clear();
      });
    }
  }

  @override
  void dispose() {
    _titleCtrl.dispose();
    _amountCtrl.dispose();
    super.dispose();
  }

  void _toast(String m) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(m)));
  }

  Future<void> _resolveEditorSubtitle() async {
    final l = AppLocalizations.of(context)!;
    if (!isEdit || !mounted) return;
    final id = _lastEditorUserId;
    if (id == null || id.isEmpty) {
      if (mounted) setState(() => _resolvedEditorLine = null);
      return;
    }
    String line;
    if (AuthService.isConfigured) {
      try {
        final me = Supabase.instance.client.auth.currentUser?.id;
        if (me != null && me == id) {
          line = l.expenseLastEditedByYou;
        } else {
          final map = await VipService(
            Supabase.instance.client,
          ).fetchDisplayNamesForUserIds([id]);
          final name = map[id];
          if (name != null && name.isNotEmpty) {
            line = l.expenseLastEditedByDisplayName(name);
          } else {
            line = l.expenseLastEditedByCollaboratorAnonymous;
          }
        }
      } catch (_) {
        line = l.expenseLastEditedByCollaboratorAnonymous;
      }
    } else {
      line = l.expenseLastEditedByCollaboratorAnonymous;
    }
    if (mounted) setState(() => _resolvedEditorLine = line);
  }

  Future<void> _save() async {
    final l = AppLocalizations.of(context)!;
    final rawTitle = _titleCtrl.text.trim();
    final title = rawTitle.isEmpty ? categoryLabel(context, _category) : rawTitle;
    final minor = parseMoneyMinor(_amountCtrl.text);
    if (minor == null || minor <= 0) {
      _toast(l.expenseAmountInvalidToast);
      return;
    }
    final payer = _payerId;
    if (payer == null) {
      _toast(l.expensePayerRequiredToast);
      return;
    }

    if (_split == SplitType.selectedMembers && _selected.isEmpty) {
      _toast(l.expenseSplitMembersEmptyToast);
      return;
    }

    setState(() => _loading = true);
    try {
      final exp = ref.read(expenseRepositoryProvider);
      if (isEdit) {
        await exp.updateExpense(
          expenseId: widget.expenseId!,
          tripId: widget.tripId,
          title: title,
          category: _category,
          amountMinor: minor,
          dayIndex: _dayIndex,
          payerPersonId: payer,
          splitType: _split,
          selectedPersonIds: _split == SplitType.selectedMembers
              ? _selected.toList()
              : null,
        );
      } else {
        await exp.insertExpense(
          tripId: widget.tripId,
          title: title,
          category: _category,
          amountMinor: minor,
          dayIndex: _dayIndex,
          payerPersonId: payer,
          splitType: _split,
          selectedPersonIds: _split == SplitType.selectedMembers
              ? _selected.toList()
              : null,
          clientUuid: const Uuid().v4(),
        );
      }
      if (mounted) context.pop();
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _delete() async {
    if (!isEdit) return;
    final l = AppLocalizations.of(context)!;
    final ok = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: Text(l.expenseDeleteDialogTitle),
        content: Text(l.expenseDeleteDialogContent),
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
    if (ok == true && mounted) {
      await ref
          .read(expenseRepositoryProvider)
          .softDeleteExpense(widget.expenseId!, widget.tripId);
      if (mounted) context.pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l = AppLocalizations.of(context)!;
    final tripAsync = ref.watch(tripStreamProvider(widget.tripId));
    final personsAsync = ref.watch(personsStreamProvider(widget.tripId));

    return PageShell(
      child: tripAsync.when(
        loading: () =>
            const Scaffold(body: Center(child: CircularProgressIndicator())),
        error: (e, _) =>
            Scaffold(body: Center(child: Text(l.errorCenterText(userFacingErrorDetail(l, e))))),
        data: (trip) {
          if (trip == null) {
            return Scaffold(body: Center(child: Text(l.tripNotFound)));
          }
          final start = DateTime.fromMillisecondsSinceEpoch(
            trip.startDateMillis,
          );
          final end = DateTime.fromMillisecondsSinceEpoch(trip.endDateMillis);
          final dayCount = tripDayCount(start, end);
          // Date label + category label depend on current app locale.

          if (_dayIndex >= dayCount) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (mounted) setState(() => _dayIndex = 0);
            });
          }

          return Scaffold(
            appBar: AppBar(
              title: Text(isEdit ? l.expenseEditTitle : l.expenseNewTitle),
              actions: [
                if (isEdit)
                  IconButton(
                    onPressed: _delete,
                    icon: const Icon(Icons.delete_outline),
                  ),
              ],
            ),
            body: personsAsync.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) =>
                  Center(child: Text(l.errorCenterText(userFacingErrorDetail(l, e)))),
              data: (persons) {
                if (persons.isEmpty) {
                  return Center(child: Text(l.expenseMembersEmptyState));
                }
                if (!isEdit && persons.length == 1 && _payerId == null) {
                  final onlyId = persons.first.id;
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    if (!mounted) return;
                    setState(() {
                      _payerId = onlyId;
                      if (_split == SplitType.allMembers) {
                        _selected
                          ..clear()
                          ..add(onlyId);
                      } else if (_split == SplitType.payerOnly) {
                        _selected
                          ..clear()
                          ..add(onlyId);
                      }
                    });
                  });
                }
                final payerId = _payerId;
                final minor = parseMoneyMinor(_amountCtrl.text);
                final canPreviewAmount = minor != null && minor > 0;
                final canPreviewPayer =
                    payerId != null && persons.any((p) => p.id == payerId);
                final needsMembersPick =
                    _split == SplitType.selectedMembers && _selected.isEmpty;

                final allocs =
                    canPreviewAmount && canPreviewPayer && !needsMembersPick
                        ? computeAllocations(
                            totalMinor: minor,
                            dayIndex: _dayIndex,
                            splitType: _split,
                            allPersonIdsOrdered:
                                persons.map((p) => p.id).toList(),
                            payerPersonId: payerId,
                            selectedPersonIds: _split == SplitType.selectedMembers
                                ? _selected.toList()
                                : null,
                          )
                        : const <AllocationInput>[];
                final allocSum = allocs.fold<int>(0, (s, a) => s + a.amountMinor);
                final previewOk =
                    !canPreviewAmount || allocs.isEmpty || allocSum == minor;

                return ListView(
                  padding: const EdgeInsets.fromLTRB(12, 8, 12, 36),
                  children: [
                    TextField(
                      controller: _amountCtrl,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      inputFormatters: [
                        // Allow only digits with an optional decimal part (max 2 places).
                        FilteringTextInputFormatter.allow(
                          RegExp(r'^\d*\.?\d{0,2}$'),
                        ),
                      ],
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w800,
                        color: theme.colorScheme.primary,
                      ),
                      decoration: InputDecoration(
                        isDense: true,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),
                        labelText: l.expenseAmountLabel,
                        prefixIcon: const Icon(Icons.payments_outlined, size: 20),
                      ),
                      onChanged: (_) => setState(() {}),
                    ),
                    const SizedBox(height: 16),
                    TextField(
                      controller: _titleCtrl,
                      decoration: InputDecoration(
                        isDense: true,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 12,
                        ),
                        labelText: l.expenseTitleLabel,
                        hintText: l.expenseTitleOptionalHint,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      l.expenseCategoryLabel,
                      style: theme.textTheme.labelLarge,
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: kExpenseCategoryKeys.map((k) {
                        final sel = _category == k;
                        return FilterChip(
                          label: Text(
                            '${categoryEmoji(k)} ${categoryLabel(context, k)}',
                            style: theme.textTheme.labelMedium?.copyWith(
                              color: theme.colorScheme.onSurface,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          selected: sel,
                          visualDensity: VisualDensity.compact,
                          selectedColor: theme.colorScheme.primaryContainer,
                          backgroundColor: theme.colorScheme.surface,
                          side: BorderSide(
                            color: theme.colorScheme.outline.withValues(
                              alpha: 0.45,
                            ),
                          ),
                          onSelected: (_) => setState(() => _category = k),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 20),
                    InputDecorator(
                      decoration: InputDecoration(
                        isDense: true,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 10,
                        ),
                        labelText: l.expenseDayDropdownLabel,
                      ),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<int>(
                          isDense: true,
                          isExpanded: true,
                          value: _dayIndex.clamp(0, dayCount - 1),
                          items: List.generate(dayCount, (d) {
                            return DropdownMenuItem(
                              value: d,
                              child: Text(formatTripDayLabel(context, start, d)),
                            );
                          }),
                          onChanged: (v) => setState(() => _dayIndex = v ?? 0),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    InputDecorator(
                      decoration: InputDecoration(
                        isDense: true,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 10,
                        ),
                        labelText: l.expensePayerDropdownLabel,
                      ),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<int?>(
                          isDense: true,
                          isExpanded: true,
                          value: _payerId,
                          hint: Text(l.expensePayerUnselectedHint),
                          items: [
                            DropdownMenuItem<int?>(
                              value: null,
                              child: Text(l.expensePayerUnselectedHint),
                            ),
                            ...persons.map(
                              (p) => DropdownMenuItem<int?>(
                                value: p.id,
                                child: Text(p.name),
                              ),
                            ),
                          ],
                          onChanged: (v) => setState(() => _payerId = v),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      l.expenseSplitMethodLabel,
                      style: theme.textTheme.labelLarge,
                    ),
                    const SizedBox(height: 8),
                    SegmentedButton<SplitType>(
                      segments: [
                        ButtonSegment(
                          value: SplitType.allMembers,
                          label: Text(l.expenseSplitAllLabel),
                          icon: Icon(Icons.groups_2_outlined),
                        ),
                        ButtonSegment(
                          value: SplitType.selectedMembers,
                          label: Text(l.expenseSplitSelectedLabel),
                          icon: Icon(Icons.person_search_outlined),
                        ),
                        ButtonSegment(
                          value: SplitType.payerOnly,
                          label: Text(l.expenseSplitSingleLabel),
                          icon: Icon(Icons.person_outlined),
                        ),
                      ],
                      selected: {_split},
                      onSelectionChanged: (s) {
                        setState(() {
                          _split = s.first;
                          if (_split == SplitType.allMembers) {
                            _selected
                              ..clear()
                              ..addAll(persons.map((p) => p.id));
                          } else if (_split == SplitType.selectedMembers) {
                            _selected.clear();
                          } else if (_split == SplitType.payerOnly &&
                              _payerId != null) {
                            _selected
                              ..clear()
                              ..add(_payerId!);
                          }
                        });
                      },
                    ),
                    if (_split == SplitType.payerOnly && _payerId != null) ...[
                      const SizedBox(height: 8),
                      Text(
                        l.expenseSingleSplitHint,
                        style: theme.textTheme.labelMedium?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                    if (_split == SplitType.selectedMembers) ...[
                      const SizedBox(height: 12),
                      Text(
                        l.expenseSelectedMembersHint,
                        style: theme.textTheme.labelMedium?.copyWith(
                          color: theme.colorScheme.onSurface,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: persons.map((p) {
                          final on = _selected.contains(p.id);
                          final personColor = Color(p.colorArgb);
                          return FilterChip(
                            avatar: CircleAvatar(
                              backgroundColor: personColor,
                              radius: 12,
                            ),
                            label: Text(
                              p.name,
                            style: theme.textTheme.labelMedium?.copyWith(
                              // Chips use a light background when unselected,
                              // so keep label text as the normal onSurface color.
                              color: theme.colorScheme.onSurface,
                              fontWeight: FontWeight.w700,
                            ),
                            ),
                            selected: on,
                          visualDensity: VisualDensity.compact,
                            selectedColor: personColor.withValues(alpha: 0.18),
                            backgroundColor: theme.colorScheme.surface,
                            side: BorderSide(
                              color: on
                                  ? personColor
                                  : theme.colorScheme.outline.withValues(
                                      alpha: 0.35,
                                    ),
                            ),
                            onSelected: (v) {
                              setState(() {
                                if (v) {
                                  _selected.add(p.id);
                                } else {
                                  _selected.remove(p.id);
                                }
                              });
                            },
                          );
                        }).toList(),
                      ),
                    ],
                    if (canPreviewAmount) ...[
                      const SizedBox(height: 20),
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      l.expenseSplitPreviewTitle,
                                      style: theme.textTheme.labelLarge?.copyWith(
                                        fontWeight: FontWeight.w800,
                                      ),
                                    ),
                                  ),
                                  TextButton(
                                    onPressed: allocs.isEmpty
                                        ? null
                                        : () => setState(
                                              () => _expandSplitPreview =
                                                  !_expandSplitPreview,
                                            ),
                                    child: Text(
                                      _expandSplitPreview
                                          ? l.expenseSplitPreviewCollapseButton
                                          : l.expenseSplitPreviewExpandButton,
                                    ),
                                  ),
                                ],
                              ),
                              if (!canPreviewPayer)
                                Padding(
                                  padding: const EdgeInsets.only(top: 6),
                                  child: Text(
                                    l.expensePayerRequiredToast,
                                    style: theme.textTheme.bodyMedium?.copyWith(
                                      color: theme.colorScheme.onSurfaceVariant,
                                    ),
                                  ),
                                )
                              else if (needsMembersPick)
                                Padding(
                                  padding: const EdgeInsets.only(top: 6),
                                  child: Text(
                                    l.expenseSplitPreviewSelectMembersHint,
                                    style: theme.textTheme.bodyMedium?.copyWith(
                                      color: theme.colorScheme.onSurfaceVariant,
                                    ),
                                  ),
                                )
                              else if (!previewOk)
                                Padding(
                                  padding: const EdgeInsets.only(top: 6),
                                  child: Text(
                                    l.expenseSplitPreviewTotalMismatchHint,
                                    style: theme.textTheme.bodyMedium?.copyWith(
                                      color: theme.colorScheme.error,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                )
                              else if (allocs.isEmpty)
                                Padding(
                                  padding: const EdgeInsets.only(top: 6),
                                  child: Text(
                                    l.expenseSplitPreviewEmptyHint,
                                    style: theme.textTheme.bodyMedium?.copyWith(
                                      color: theme.colorScheme.onSurfaceVariant,
                                    ),
                                  ),
                                )
                              else
                                _SplitPreviewList(
                                  tripCurrency: trip.currency,
                                  payerPersonId: payerId,
                                  persons: persons,
                                  allocations: allocs,
                                  expanded: _expandSplitPreview,
                                ),
                              Padding(
                                padding: const EdgeInsets.only(top: 10),
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        l.expenseSplitPreviewTotalLabel,
                                        style: theme.textTheme.labelSmall
                                            ?.copyWith(
                                          color: theme
                                              .colorScheme
                                              .onSurfaceVariant,
                                        ),
                                      ),
                                    ),
                                    Text(
                                      formatMoneyFromMinor(
                                        minor,
                                        trip.currency,
                                      ),
                                      style: theme.textTheme.titleSmall?.copyWith(
                                        fontWeight: FontWeight.w800,
                                        color: previewOk
                                            ? theme.colorScheme.onSurface
                                            : theme.colorScheme.error,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                    if (isEdit && _resolvedEditorLine != null) ...[
                      const SizedBox(height: 20),
                      Text(
                        _resolvedEditorLine!,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                    const SizedBox(height: 32),
                    FilledButton(
                      onPressed: _loading || !previewOk ? null : _save,
                      child: _loading
                          ? const SizedBox(
                              width: 22,
                              height: 22,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : Text(
                              isEdit
                                  ? l.saveExpenseButtonEditLabel
                                  : l.saveExpenseButtonNewLabel,
                            ),
                    ),
                  ],
                );
              },
            ),
          );
        },
      ),
    );
  }
}

class _SplitPreviewList extends StatelessWidget {
  const _SplitPreviewList({
    required this.tripCurrency,
    required this.payerPersonId,
    required this.persons,
    required this.allocations,
    required this.expanded,
  });

  final String tripCurrency;
  final int payerPersonId;
  final List<Person> persons;
  final List<AllocationInput> allocations;
  final bool expanded;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l = AppLocalizations.of(context)!;
    final personMap = {for (final p in persons) p.id: p};

    final rows = allocations
        .where((a) => a.amountMinor > 0)
        .map(
          (a) => _SplitPreviewRow(
            personId: a.personId,
            name: personMap[a.personId]?.name ?? '-',
            amountMinor: a.amountMinor,
          ),
        )
        .toList()
      ..sort((a, b) => b.amountMinor.compareTo(a.amountMinor));

    const collapsedCount = 3;
    final collapsed = rows.length > collapsedCount;
    final visible = expanded || !collapsed
        ? rows
        : rows.take(collapsedCount).toList();
    final hiddenCount = rows.length - visible.length;

    return Column(
      children: [
        const SizedBox(height: 6),
        ...visible.map((r) {
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    r.name,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                Text(
                  formatMoneyFromMinor(r.amountMinor, tripCurrency),
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          );
        }),
        if (!expanded && hiddenCount > 0)
          Padding(
            padding: const EdgeInsets.only(top: 2),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                l.expenseSplitPreviewOthers(hiddenCount),
                style: theme.textTheme.labelSmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class _SplitPreviewRow {
  const _SplitPreviewRow({
    required this.personId,
    required this.name,
    required this.amountMinor,
  });

  final int personId;
  final String name;
  final int amountMinor;
}
