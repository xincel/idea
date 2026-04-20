import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter/services.dart';
import 'package:travel_budget_app/app_providers.dart';
import 'package:travel_budget_app/core/money.dart';
import 'package:travel_budget_app/core/person_palette.dart';
import 'package:travel_budget_app/core/trip_dates.dart';
import 'package:travel_budget_app/l10n/app_localizations.dart';
import 'package:travel_budget_app/widgets/page_shell.dart';
import 'package:uuid/uuid.dart';

const _currencies = ['CNY', 'USD', 'EUR', 'JPY', 'HKD'];

class TripFormScreen extends ConsumerStatefulWidget {
  const TripFormScreen({super.key, this.existingTripId});

  final int? existingTripId;

  @override
  ConsumerState<TripFormScreen> createState() => _TripFormScreenState();
}

class _TripFormScreenState extends ConsumerState<TripFormScreen> {
  final _nameCtrl = TextEditingController();
  final _budgetCtrl = TextEditingController();
  final List<TextEditingController> _memberCtrls = [];
  DateTimeRange? _range;
  String _currency = 'CNY';
  bool _loading = false;
  bool _didInitDefaultMember = false;

  InputDecoration _fieldDecoration(ThemeData theme, {String? label, String? hint}) {
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: BorderSide(color: theme.colorScheme.outlineVariant),
    );
    return InputDecoration(
      labelText: label,
      hintText: hint,
      filled: true,
      fillColor: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.45),
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      border: border,
      enabledBorder: border,
      focusedBorder: border.copyWith(
        borderSide: BorderSide(color: theme.colorScheme.primary, width: 1.4),
      ),
    );
  }

  bool get isEdit => widget.existingTripId != null;

  @override
  void initState() {
    super.initState();
    if (isEdit) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _load());
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!isEdit && !_didInitDefaultMember) {
      _didInitDefaultMember = true;
      _memberCtrls.add(
        TextEditingController(
          text: AppLocalizations.of(context)!.defaultMemberName,
        ),
      );
    }
  }

  Future<void> _load() async {
    final id = widget.existingTripId!;
    final t = await ref.read(tripRepositoryProvider).getTrip(id);
    if (t == null || !mounted) return;
    setState(() {
      _nameCtrl.text = t.name;
      _currency = t.currency;
      _budgetCtrl.text = t.totalBudgetMinor != null
          ? (t.totalBudgetMinor! / 100).toStringAsFixed(2)
          : '';
      _range = DateTimeRange(
        start: DateTime.fromMillisecondsSinceEpoch(t.startDateMillis),
        end: DateTime.fromMillisecondsSinceEpoch(t.endDateMillis),
      );
    });
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _budgetCtrl.dispose();
    for (final c in _memberCtrls) {
      c.dispose();
    }
    super.dispose();
  }

  void _addMemberField() {
    setState(() {
      _memberCtrls.add(TextEditingController());
    });
  }

  void _removeMemberField(int index) {
    if (_memberCtrls.length <= 1) return;
    setState(() {
      _memberCtrls.removeAt(index).dispose();
    });
  }

  Future<void> _pickRange() async {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final picked = await showDateRangePicker(
      context: context,
      firstDate: DateTime(now.year - 2),
      lastDate: DateTime(now.year + 3),
      initialDateRange:
          _range ??
          DateTimeRange(start: today, end: today.add(const Duration(days: 2))),
    );
    if (picked != null) setState(() => _range = picked);
  }

  Future<void> _save() async {
    final l = AppLocalizations.of(context)!;
    final name = _nameCtrl.text.trim();
    if (name.isEmpty) {
      _toast(l.tripNameEmptyToast);
      return;
    }
    final range = _range;
    if (range == null) {
      _toast(l.tripDateRangePickToast);
      return;
    }
    if (range.end.isBefore(range.start)) {
      _toast(l.tripEndBeforeStartToast);
      return;
    }

    final budgetMinor = _budgetCtrl.text.trim().isEmpty
        ? null
        : parseMoneyMinor(_budgetCtrl.text);
    if (_budgetCtrl.text.trim().isNotEmpty && budgetMinor == null) {
      _toast(l.tripBudgetInvalidToast);
      return;
    }

    List<String> memberNames = const [];
    if (!isEdit) {
      memberNames = _memberCtrls
          .map((c) => c.text.trim())
          .where((s) => s.isNotEmpty)
          .toList();
      if (memberNames.isEmpty) {
        _toast(l.tripMembersEmptyToast);
        return;
      }
    }

    setState(() => _loading = true);
    try {
      final trips = ref.read(tripRepositoryProvider);
      if (isEdit) {
        await trips.updateTrip(
          id: widget.existingTripId!,
          name: name,
          start: range.start,
          end: range.end,
          currency: _currency,
          totalBudgetMinor: budgetMinor,
        );
        if (mounted) context.pop();
      } else {
        final id = await trips.createTrip(
          name: name,
          start: range.start,
          end: range.end,
          currency: _currency,
          totalBudgetMinor: budgetMinor,
          clientUuid: const Uuid().v4(),
        );
        for (var i = 0; i < memberNames.length; i++) {
          await trips.addPerson(
            tripId: id,
            name: memberNames[i],
            colorArgb: colorForPersonIndex(i),
          );
        }
        if (mounted) context.go('/trip/$id');
      }
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  void _toast(String m) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(m)));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l = AppLocalizations.of(context)!;

    return PageShell(
      child: Scaffold(
        appBar: AppBar(
          title: Text(isEdit ? l.tripFormEditTitle : l.tripFormNewTitle),
        ),
        body: ListView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
          children: [
            Card(
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
                side: BorderSide(color: theme.colorScheme.outlineVariant),
              ),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(14, 14, 14, 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TextField(
                      controller: _nameCtrl,
                      textInputAction: TextInputAction.next,
                      decoration: _fieldDecoration(
                        theme,
                        label: l.tripNameLabel,
                        hint: l.tripNameHintExample,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      l.tripDateSectionTitle,
                      style: theme.textTheme.labelLarge?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Material(
                      color: theme.colorScheme.surfaceContainerHighest.withValues(
                        alpha: 0.85,
                      ),
                      borderRadius: BorderRadius.circular(14),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(14),
                        onTap: _pickRange,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 14,
                          ),
                          child: Row(
                            children: [
                              Icon(
                                Icons.calendar_month_outlined,
                                color: theme.colorScheme.primary,
                                size: 24,
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  _range == null
                                      ? l.tripDatePickHint
                                      : '${formatSingleDate(context, _range!.start)} — ${formatSingleDate(context, _range!.end)}',
                                  style: theme.textTheme.titleSmall?.copyWith(
                                    fontWeight: FontWeight.w600,
                                    color: _range == null
                                        ? theme.colorScheme.onSurfaceVariant
                                        : theme.colorScheme.onSurface,
                                  ),
                                ),
                              ),
                              Icon(
                                Icons.chevron_right,
                                color: theme.colorScheme.outline,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          flex: 3,
                          child: TextField(
                            controller: _budgetCtrl,
                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                            ),
                            inputFormatters: [
                              FilteringTextInputFormatter.allow(
                                RegExp(r'^\d*\.?\d{0,2}$'),
                              ),
                            ],
                            decoration: _fieldDecoration(
                              theme,
                              label: l.totalBudgetOptionalLabel,
                              hint: l.totalBudgetOptionalHint,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          flex: 2,
                          // Controlled selection still uses `value` (Flutter SDK deprecation on FormField).
                          child: DropdownButtonFormField<String>(
                            // ignore: deprecated_member_use
                            value: _currency,
                            isExpanded: true,
                            isDense: true,
                            decoration: _fieldDecoration(
                              theme,
                              label: l.currencyPickerLabel,
                            ),
                            items: _currencies
                                .map(
                                  (c) => DropdownMenuItem(
                                    value: c,
                                    child: Text(
                                      currencyLabel(context, c),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                )
                                .toList(),
                            onChanged: (v) => setState(() => _currency = v ?? 'CNY'),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            if (!isEdit) ...[
              const SizedBox(height: 14),
              Card(
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                  side: BorderSide(color: theme.colorScheme.outlineVariant),
                ),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(14, 14, 14, 10),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Text(
                            l.tripMembersSectionTitle,
                            style: theme.textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const Spacer(),
                          TextButton.icon(
                            onPressed: _addMemberField,
                            icon: const Icon(Icons.person_add_outlined, size: 20),
                            label: Text(l.addMemberDialogAddButtonLabel),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      ...List.generate(_memberCtrls.length, (index) {
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: TextField(
                                  controller: _memberCtrls[index],
                                  decoration: _fieldDecoration(
                                    theme,
                                    label: l.tripMemberFieldLabel(index + 1),
                                    hint: l.memberNameFieldLabel,
                                  ),
                                  textInputAction: TextInputAction.next,
                                ),
                              ),
                              if (_memberCtrls.length > 1)
                                IconButton(
                                  tooltip: l.removeMemberButtonLabel,
                                  onPressed: () => _removeMemberField(index),
                                  icon: const Icon(Icons.remove_circle_outline),
                                ),
                            ],
                          ),
                        );
                      }),
                    ],
                  ),
                ),
              ),
            ],
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: _loading ? null : _save,
                child: _loading
                    ? const SizedBox(
                        height: 22,
                        width: 22,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : Text(
                        isEdit
                            ? l.saveTripButtonEditLabel
                            : l.createAndEnterButtonLabel,
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
