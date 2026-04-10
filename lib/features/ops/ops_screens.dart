import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:travel_budget_app/app_providers.dart';
import 'package:travel_budget_app/core/auto_backup_service.dart';
import 'package:travel_budget_app/core/local_ops_store.dart';
import 'package:travel_budget_app/l10n/app_localizations.dart';

class TrashScreen extends ConsumerStatefulWidget {
  const TrashScreen({super.key});

  @override
  ConsumerState<TrashScreen> createState() => _TrashScreenState();
}

class _TrashScreenState extends ConsumerState<TrashScreen> {
  late Future<List<TrashItem>> _future;

  @override
  void initState() {
    super.initState();
    _future = LocalOpsStore.loadTrash();
  }

  Future<void> _reload() async {
    setState(() => _future = LocalOpsStore.loadTrash());
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(title: Text(l.trashTitle)),
      body: FutureBuilder<List<TrashItem>>(
        future: _future,
        builder: (context, snap) {
          if (!snap.hasData)
            return const Center(child: CircularProgressIndicator());
          final items = snap.data!;
          if (items.isEmpty) {
            return Center(
              child: Text(
                '${l.trashEmpty}\n${l.emptyStateActionHint}',
                textAlign: TextAlign.center,
              ),
            );
          }
          return ListView.builder(
            itemCount: items.length,
            itemBuilder: (context, i) {
              final it = items[i];
              return Card(
                child: ListTile(
                  title: Text(it.title),
                  subtitle: Text(
                    '${it.type} · ${DateFormat.yMd(Localizations.localeOf(context).toString()).add_Hm().format(DateTime.fromMillisecondsSinceEpoch(it.deletedAtMillis))}',
                  ),
                  trailing: TextButton(
                    onPressed: () async {
                      if (it.type == 'trip') {
                        await ref
                            .read(tripRepositoryProvider)
                            .restoreTripFromTrashPayload(it.payloadJson);
                      } else if (it.type == 'expense') {
                        await ref
                            .read(expenseRepositoryProvider)
                            .restoreExpenseFromTrashPayload(it.payloadJson);
                      }
                      await LocalOpsStore.removeTrash(it.id);
                      await _reload();
                    },
                    child: Text(l.restoreButton),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class AuditScreen extends StatefulWidget {
  const AuditScreen({super.key});

  @override
  State<AuditScreen> createState() => _AuditScreenState();
}

class _AuditScreenState extends State<AuditScreen> {
  late Future<List<AuditEntry>> _future;

  @override
  void initState() {
    super.initState();
    _future = LocalOpsStore.loadAudit();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(title: Text(l.auditTitle)),
      body: FutureBuilder<List<AuditEntry>>(
        future: _future,
        builder: (context, snap) {
          if (!snap.hasData)
            return const Center(child: CircularProgressIndicator());
          final rows = snap.data!;
          if (rows.isEmpty) {
            return Center(
              child: Text(
                '${l.auditEmpty}\n${l.emptyStateActionHint}',
                textAlign: TextAlign.center,
              ),
            );
          }
          return ListView.builder(
            itemCount: rows.length,
            itemBuilder: (context, i) {
              final r = rows[i];
              return ListTile(
                title: Text(r.action),
                subtitle: Text(r.detail),
                trailing: Text(
                  DateFormat.Hm(
                    Localizations.localeOf(context).toString(),
                  ).format(DateTime.fromMillisecondsSinceEpoch(r.atMillis)),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class OpsSettingsScreen extends StatefulWidget {
  const OpsSettingsScreen({super.key});

  @override
  State<OpsSettingsScreen> createState() => _OpsSettingsScreenState();
}

class _OpsSettingsScreenState extends State<OpsSettingsScreen> {
  int _hours = 24;
  Map<String, int> _counters = const {};

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final h = await AutoBackupService.loadFrequencyHours();
    final c = await LocalOpsStore.loadUiCounters();
    if (!mounted) return;
    setState(() {
      _hours = h;
      _counters = c;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(title: Text(l.opsSettingsTitle)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: ListTile(
              title: Text(l.backupFrequencyTitle),
              subtitle: Text(l.backupFrequencyHint),
              trailing: DropdownButton<int>(
                value: _hours,
                items: const [6, 12, 24, 72, 168]
                    .map(
                      (e) => DropdownMenuItem(value: e, child: Text('${e}h')),
                    )
                    .toList(),
                onChanged: (v) async {
                  if (v == null) return;
                  await AutoBackupService.saveFrequencyHours(v);
                  setState(() => _hours = v);
                },
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            l.performancePanelTitle,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          if (_counters.isEmpty)
            Text(l.performancePanelEmpty)
          else
            ..._counters.entries.map(
              (e) => Card(
                child: ListTile(
                  title: Text(e.key),
                  trailing: Text('${e.value}'),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
