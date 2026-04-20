import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:travel_budget_app/app_providers.dart';
import 'package:travel_budget_app/core/auth/friendly_auth_message.dart';
import 'package:travel_budget_app/core/expense_categories.dart';
import 'package:travel_budget_app/core/local_ops_store.dart';
import 'package:travel_budget_app/core/money.dart';
import 'package:travel_budget_app/data/drift/database.dart';
import 'package:travel_budget_app/domain/split_calculator.dart';
import 'package:travel_budget_app/l10n/app_localizations.dart';

class ByPersonTab extends ConsumerStatefulWidget {
  const ByPersonTab({super.key, required this.trip, this.focusPersonId});

  final Trip trip;
  final int? focusPersonId;

  @override
  ConsumerState<ByPersonTab> createState() => _ByPersonTabState();
}

class _ByPersonTabState extends ConsumerState<ByPersonTab> {
  bool _showSettlement = false;
  final ScrollController _scrollController = ScrollController();
  bool _focusedScrolled = false;

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    LocalOpsStore.bumpCounter('build_by_person_tab');
    final trip = widget.trip;
    final l = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final personsAsync = ref.watch(personsStreamProvider(trip.id));
    final expensesAsync = ref.watch(expensesStreamProvider(trip.id));
    final spent = ref.watch(tripSpentProvider(trip.id));

    return personsAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, _) => Center(child: Text(l.errorCenterText(userFacingErrorDetail(l, e)))),
      data: (persons) {
        if (persons.isEmpty) {
          return Center(child: Text(l.pleaseAddMembersFirst));
        }
        return expensesAsync.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, _) => Center(child: Text(l.errorCenterText(userFacingErrorDetail(l, e)))),
          data: (expenses) {
            final personMap = {for (final p in persons) p.id: p};
            final netByPerson = <int, int>{};
            for (final p in persons) {
              final paid = expenses
                  .where((e) => e.payerPersonId == p.id)
                  .fold<int>(0, (sum, e) => sum + e.amountMinor);
              final shouldShare = expenses.fold<int>(
                0,
                (sum, e) => sum + _shareOfPersonInExpense(e, p.id, persons),
              );
              netByPerson[p.id] = paid - shouldShare;
            }
            final suggestions = _buildSettlementSuggestions(
              persons,
              netByPerson,
            );
            if (!_focusedScrolled && widget.focusPersonId != null) {
              final focusIdx = persons.indexWhere(
                (p) => p.id == widget.focusPersonId,
              );
              if (focusIdx >= 0) {
                _focusedScrolled = true;
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  if (!_scrollController.hasClients) return;
                  final offset = (focusIdx + 1) * 140.0;
                  _scrollController.animateTo(
                    offset.clamp(0, _scrollController.position.maxScrollExtent),
                    duration: const Duration(milliseconds: 360),
                    curve: Curves.easeOut,
                  );
                });
              }
            }
            return ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.fromLTRB(12, 8, 12, 120),
              itemCount: persons.length + 1,
              itemBuilder: (context, i) {
                if (i == 0) {
                  if (suggestions.isEmpty) return const SizedBox.shrink();
                  return Card(
                    margin: const EdgeInsets.only(bottom: 6),
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(10, 8, 8, 8),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const Icon(
                                Icons.tips_and_updates_outlined,
                                size: 20,
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  l.byPersonSettlementHintTitle,
                                  style: theme.textTheme.titleSmall?.copyWith(
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                              TextButton(
                                onPressed: () {
                                  setState(
                                    () => _showSettlement = !_showSettlement,
                                  );
                                },
                                child: Text(
                                  _showSettlement
                                      ? l.byPersonHideSettlementButton
                                      : l.byPersonShowSettlementButton,
                                ),
                              ),
                              IconButton(
                                tooltip: l.byPersonCopySettlementButton,
                                onPressed: () async {
                                  final text = _buildSettlementCopyText(
                                    l: l,
                                    tripName: trip.name,
                                    tripCurrency: trip.currency,
                                    personMap: personMap,
                                    suggestions: suggestions,
                                  );
                                  await Clipboard.setData(
                                    ClipboardData(text: text),
                                  );
                                  if (!context.mounted) return;
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        l.byPersonSettlementCopiedToast,
                                      ),
                                    ),
                                  );
                                },
                                icon: const Icon(Icons.copy_all_outlined),
                              ),
                            ],
                          ),
                          if (_showSettlement) ...[
                            const SizedBox(height: 8),
                            ...suggestions.map((s) {
                              final fromName =
                                  personMap[s.fromPersonId]?.name ?? '-';
                              final toName =
                                  personMap[s.toPersonId]?.name ?? '-';
                              return ListTile(
                                dense: true,
                                contentPadding: EdgeInsets.zero,
                                leading: const Icon(Icons.swap_horiz, size: 18),
                                title: Text(
                                  l.byPersonSettlementTransferLine(
                                    fromName,
                                    toName,
                                    formatMoneyFromMinor(
                                      s.amountMinor,
                                      trip.currency,
                                    ),
                                  ),
                                ),
                              );
                            }),
                          ],
                        ],
                      ),
                    ),
                  );
                }
                final personIndex = i - 1;
                final p = persons[personIndex];
                final paid = expenses
                    .where((e) => e.payerPersonId == p.id)
                    .fold<int>(0, (sum, e) => sum + e.amountMinor);
                final shouldShare = expenses.fold<int>(
                  0,
                  (sum, e) => sum + _shareOfPersonInExpense(e, p.id, persons),
                );
                final net = paid - shouldShare;
                final ratio = spent > 0 ? shouldShare / spent : 0.0;
                final related = expenses
                    .where(
                      (e) =>
                          e.payerPersonId == p.id ||
                          _isSplitterInExpense(e, p.id, persons),
                    )
                    .toList();
                return Card(
                  margin: const EdgeInsets.only(bottom: 6),
                  child: ExpansionTile(
                    initiallyExpanded: widget.focusPersonId == p.id,
                    tilePadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 4,
                    ),
                    childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                    title: Row(
                      children: [
                        CircleAvatar(
                          backgroundColor: Color(p.colorArgb),
                          radius: 18,
                          child: Text(
                            p.name.isEmpty ? '?' : p.name[0],
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            p.name,
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  l.byPersonPaidLabel(
                                    formatMoneyFromMinor(paid, trip.currency),
                                  ),
                                  style: theme.textTheme.bodyMedium,
                                ),
                              ),
                              Expanded(
                                child: Text(
                                  l.byPersonShouldShareLabel(
                                    formatMoneyFromMinor(
                                      shouldShare,
                                      trip.currency,
                                    ),
                                  ),
                                  textAlign: TextAlign.end,
                                  style: theme.textTheme.bodyMedium?.copyWith(
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 6),
                          Align(
                            alignment: Alignment.centerLeft,
                            child: _netChip(context, net, trip.currency),
                          ),
                          const SizedBox(height: 8),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(6),
                            child: LinearProgressIndicator(
                              value: ratio.clamp(0.0, 1.0),
                              minHeight: 6,
                              backgroundColor:
                                  theme.colorScheme.surfaceContainerHighest,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            l.byPersonPercentLine(
                              (ratio * 100).toStringAsFixed(0),
                            ),
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                    children: related.map((e) {
                      final role = _roleTag(context, e, p.id, persons);
                      final splitMembers = _splitMemberNames(
                        e,
                        persons,
                        personMap,
                      );
                      return ListTile(
                        dense: true,
                        contentPadding: EdgeInsets.zero,
                        title: Text(e.title),
                        subtitle: Text(
                          '${categoryEmoji(e.category)} ${categoryLabel(context, e.category)} · ${l.byPersonSplitMembersLabel(splitMembers)}',
                        ),
                        trailing: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              formatMoneyFromMinor(
                                e.amountMinor,
                                trip.currency,
                              ),
                              style: theme.textTheme.bodyMedium?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            Text(
                              role,
                              style: theme.textTheme.labelSmall?.copyWith(
                                color: theme.colorScheme.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                  ),
                ).animate().fade(delay: (35 * personIndex).ms).slideX(begin: 0.03);
              },
            );
          },
        );
      },
    );
  }

  bool _isSplitterInExpense(Expense e, int personId, List<Person> persons) {
    final split = SplitType.fromDb(e.splitType);
    if (split == SplitType.payerOnly) return e.payerPersonId == personId;
    if (split == SplitType.allMembers) {
      return persons.any((p) => p.id == personId);
    }
    return parseSelectedIdsJson(e.selectedPersonIdsJson).contains(personId);
  }

  int _shareOfPersonInExpense(Expense e, int personId, List<Person> persons) {
    final split = SplitType.fromDb(e.splitType);
    if (split == SplitType.payerOnly) {
      return e.payerPersonId == personId ? e.amountMinor : 0;
    }
    final members = split == SplitType.allMembers
        ? persons.map((p) => p.id).toList()
        : parseSelectedIdsJson(e.selectedPersonIdsJson);
    if (!members.contains(personId) || members.isEmpty) return 0;
    final base = e.amountMinor ~/ members.length;
    final rem = e.amountMinor % members.length;
    final idx = members.indexOf(personId);
    return base + (idx >= 0 && idx < rem ? 1 : 0);
  }

  String _roleTag(
    BuildContext context,
    Expense e,
    int personId,
    List<Person> persons,
  ) {
    final l = AppLocalizations.of(context)!;
    final isPayer = e.payerPersonId == personId;
    final split = SplitType.fromDb(e.splitType);
    final isSplitter = _isSplitterInExpense(e, personId, persons);
    if (isPayer && isSplitter && split != SplitType.payerOnly) {
      return l.byPersonRolePaidAndShared;
    }
    if (isPayer && split == SplitType.payerOnly) return l.byPersonRolePaidOnly;
    return l.byPersonRoleSharedOnly;
  }

  String _splitMemberNames(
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

  Widget _netChip(BuildContext context, int netMinor, String currency) {
    final l = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    if (netMinor > 0) {
      return Chip(
        visualDensity: VisualDensity.compact,
        backgroundColor: theme.colorScheme.primaryContainer,
        label: Text(
          l.byPersonNetReceivableLabel(
            formatMoneyFromMinor(netMinor, currency),
          ),
          style: theme.textTheme.labelSmall,
        ),
      );
    }
    if (netMinor < 0) {
      return Chip(
        visualDensity: VisualDensity.compact,
        backgroundColor: theme.colorScheme.errorContainer,
        label: Text(
          l.byPersonNetPayableLabel(
            formatMoneyFromMinor(netMinor.abs(), currency),
          ),
          style: theme.textTheme.labelSmall,
        ),
      );
    }
    return Chip(
      visualDensity: VisualDensity.compact,
      label: Text(l.byPersonNetSettledLabel, style: theme.textTheme.labelSmall),
    );
  }

  List<_TransferSuggestion> _buildSettlementSuggestions(
    List<Person> persons,
    Map<int, int> netByPerson,
  ) {
    final creditors = <_BalanceNode>[];
    final debtors = <_BalanceNode>[];
    for (final p in persons) {
      final net = netByPerson[p.id] ?? 0;
      if (net > 0) {
        creditors.add(_BalanceNode(personId: p.id, amountMinor: net));
      }
      if (net < 0) debtors.add(_BalanceNode(personId: p.id, amountMinor: -net));
    }
    creditors.sort((a, b) => b.amountMinor.compareTo(a.amountMinor));
    debtors.sort((a, b) => b.amountMinor.compareTo(a.amountMinor));

    final out = <_TransferSuggestion>[];
    var i = 0;
    var j = 0;
    while (i < debtors.length && j < creditors.length) {
      final d = debtors[i];
      final c = creditors[j];
      final amount = d.amountMinor < c.amountMinor
          ? d.amountMinor
          : c.amountMinor;
      out.add(
        _TransferSuggestion(
          fromPersonId: d.personId,
          toPersonId: c.personId,
          amountMinor: amount,
        ),
      );
      d.amountMinor -= amount;
      c.amountMinor -= amount;
      if (d.amountMinor == 0) i++;
      if (c.amountMinor == 0) j++;
    }
    return out;
  }

  String _buildSettlementCopyText({
    required AppLocalizations l,
    required String tripName,
    required String tripCurrency,
    required Map<int, Person> personMap,
    required List<_TransferSuggestion> suggestions,
  }) {
    final lines = <String>[
      l.byPersonSettlementCopyTitle(tripName),
      '',
      ...suggestions.map((s) {
        final fromName = personMap[s.fromPersonId]?.name ?? '-';
        final toName = personMap[s.toPersonId]?.name ?? '-';
        final amount = formatMoneyFromMinor(s.amountMinor, tripCurrency);
        return '- ${l.byPersonSettlementTransferLine(fromName, toName, amount)}';
      }),
    ];
    return lines.join('\n');
  }
}

class _BalanceNode {
  _BalanceNode({required this.personId, required this.amountMinor});

  final int personId;
  int amountMinor;
}

class _TransferSuggestion {
  const _TransferSuggestion({
    required this.fromPersonId,
    required this.toPersonId,
    required this.amountMinor,
  });

  final int fromPersonId;
  final int toPersonId;
  final int amountMinor;
}
