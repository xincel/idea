import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:travel_budget_app/app_providers.dart';
import 'package:travel_budget_app/core/auth/auth_service.dart';
import 'package:travel_budget_app/core/auto_backup_service.dart';
import 'package:travel_budget_app/core/local_ops_store.dart';
import 'package:travel_budget_app/core/sync/sync_prefs.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:travel_budget_app/l10n/app_localizations.dart';
import 'package:travel_budget_app/widgets/empty_state.dart';
import 'package:travel_budget_app/widgets/page_shell.dart';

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
    final theme = Theme.of(context);
    return PageShell(
      child: Scaffold(
        appBar: AppBar(title: Text(l.trashTitle)),
        body: FutureBuilder<List<TrashItem>>(
          future: _future,
          builder: (context, snap) {
            if (!snap.hasData) {
              return const Center(child: CircularProgressIndicator());
            }
            final items = snap.data!;
            if (items.isEmpty) {
              return EmptyState(
                title: l.trashEmpty,
                subtitle: l.trashEmptySubtitle,
                icon: Icons.delete_outline,
              );
            }
            return ListView.builder(
              padding: const EdgeInsets.fromLTRB(12, 8, 12, 24),
              itemCount: items.length,
              itemBuilder: (context, i) {
                final it = items[i];
                return Card(
                  margin: const EdgeInsets.only(bottom: 8),
                  elevation: 0,
                  color: theme.colorScheme.surfaceContainerLow,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                    side: BorderSide(color: theme.colorScheme.outlineVariant),
                  ),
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
      ),
    );
  }
}

String _auditActionTitle(AppLocalizations l, String action) {
  return switch (action) {
    'delete_trip' => l.auditActionDeleteTrip,
    'restore_trip' => l.auditActionRestoreTrip,
    'delete_expense' => l.auditActionDeleteExpense,
    'restore_expense' => l.auditActionRestoreExpense,
    _ => l.auditActionUnknown(action),
  };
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
    final theme = Theme.of(context);
    return PageShell(
      child: Scaffold(
        appBar: AppBar(title: Text(l.auditTitle)),
        body: FutureBuilder<List<AuditEntry>>(
          future: _future,
          builder: (context, snap) {
            if (!snap.hasData) {
              return const Center(child: CircularProgressIndicator());
            }
            final rows = snap.data!;
            if (rows.isEmpty) {
              return EmptyState(
                title: l.auditEmpty,
                subtitle: l.auditEmptySubtitle,
                icon: Icons.history,
              );
            }
            return ListView.builder(
              padding: const EdgeInsets.fromLTRB(12, 8, 12, 24),
              itemCount: rows.length,
              itemBuilder: (context, i) {
                final r = rows[i];
                return Card(
                  margin: const EdgeInsets.only(bottom: 8),
                  elevation: 0,
                  color: theme.colorScheme.surfaceContainerLow,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                    side: BorderSide(color: theme.colorScheme.outlineVariant),
                  ),
                  child: ListTile(
                    title: Text(_auditActionTitle(l, r.action)),
                    subtitle: Text(r.detail),
                    trailing: Text(
                      DateFormat.Hm(
                        Localizations.localeOf(context).toString(),
                      ).format(DateTime.fromMillisecondsSinceEpoch(r.atMillis)),
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}

class OpsSettingsScreen extends ConsumerStatefulWidget {
  const OpsSettingsScreen({super.key});

  @override
  ConsumerState<OpsSettingsScreen> createState() => _OpsSettingsScreenState();
}

class _OpsSettingsScreenState extends ConsumerState<OpsSettingsScreen> {
  int _hours = 24;
  Map<String, int> _counters = const {};
  int? _lastCloudSyncWallMillis;
  bool _syncBusy = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final h = await AutoBackupService.loadFrequencyHours();
    final c = await LocalOpsStore.loadUiCounters();
    int? wall;
    if (AuthService.isConfigured) {
      try {
        final uid = Supabase.instance.client.auth.currentUser?.id;
        if (uid != null) {
          wall = await SyncPrefs.loadLastCloudSyncSuccessWallMillis(uid);
        }
      } catch (_) {}
    }
    if (!mounted) return;
    setState(() {
      _hours = h;
      _counters = c;
      _lastCloudSyncWallMillis = wall;
    });
  }

  Future<void> _syncNow() async {
    final l = AppLocalizations.of(context)!;
    setState(() => _syncBusy = true);
    bool ok = false;
    try {
      ok = await ref.read(supabaseSyncServiceProvider).runOnce();
    } finally {
      if (mounted) {
        await _load();
        setState(() => _syncBusy = false);
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(ok ? l.syncCompletedSnack : l.syncFailedSnack),
            ),
          );
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final auth = ref.watch(authServiceProvider);
    final loc = Localizations.localeOf(context).toString();
    final df = DateFormat.yMMMd(loc).add_Hm();

    Widget syncCard;
    if (!AuthService.isConfigured) {
      syncCard = Card(
        elevation: 0,
        color: theme.colorScheme.surfaceContainerLow,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(color: theme.colorScheme.outlineVariant),
        ),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l.syncSectionTitle,
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                l.syncUnavailableNotConfigured,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      );
    } else if (!auth.isSignedIn) {
      syncCard = Card(
        elevation: 0,
        color: theme.colorScheme.surfaceContainerLow,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(color: theme.colorScheme.outlineVariant),
        ),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l.syncSectionTitle,
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                l.syncUnavailableNeedSignIn,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      );
    } else if (!auth.isEmailVerified) {
      syncCard = Card(
        elevation: 0,
        color: theme.colorScheme.surfaceContainerLow,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(color: theme.colorScheme.outlineVariant),
        ),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l.syncSectionTitle,
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                l.syncUnavailableNeedEmailVerify,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      );
    } else {
      final wall = _lastCloudSyncWallMillis;
      final subtitle = wall == null
          ? l.syncLastSuccessNever
          : l.syncLastSuccessAt(
              df.format(
                DateTime.fromMillisecondsSinceEpoch(wall).toLocal(),
              ),
            );
      syncCard = Card(
        elevation: 0,
        color: theme.colorScheme.surfaceContainerLow,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(color: theme.colorScheme.outlineVariant),
        ),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                l.syncSectionTitle,
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                subtitle,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 12),
              FilledButton.tonal(
                onPressed: _syncBusy ? null : _syncNow,
                child: _syncBusy
                    ? const SizedBox(
                        width: 22,
                        height: 22,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : Text(l.syncNowButton),
              ),
            ],
          ),
        ),
      );
    }

    return PageShell(
      child: Scaffold(
        appBar: AppBar(title: Text(l.opsSettingsTitle)),
        body: ListView(
          padding: const EdgeInsets.fromLTRB(12, 8, 12, 24),
          children: [
            Card(
              elevation: 0,
              color: theme.colorScheme.surfaceContainerLow,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
                side: BorderSide(color: theme.colorScheme.outlineVariant),
              ),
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
            syncCard,
            const SizedBox(height: 12),
            Text(
              l.performancePanelTitle,
              style: theme.textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            if (_counters.isEmpty)
              Text(l.performancePanelEmpty)
            else
              ..._counters.entries.map(
                (e) => Card(
                  margin: const EdgeInsets.only(bottom: 8),
                  elevation: 0,
                  color: theme.colorScheme.surfaceContainerLow,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                    side: BorderSide(color: theme.colorScheme.outlineVariant),
                  ),
                  child: ListTile(
                    title: Text(e.key),
                    trailing: Text('${e.value}'),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
