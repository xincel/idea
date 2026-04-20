import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:file_selector/file_selector.dart';
import 'package:go_router/go_router.dart';
import 'package:travel_budget_app/app_providers.dart';
import 'package:travel_budget_app/core/auth/friendly_auth_message.dart';
import 'package:travel_budget_app/core/money.dart';
import 'package:travel_budget_app/core/save_backup_json.dart';
import 'package:travel_budget_app/data/drift/database.dart';
import 'package:travel_budget_app/core/trip_dates.dart';
import 'package:travel_budget_app/core/app_language.dart';
import 'package:travel_budget_app/core/language_prefs.dart';
import 'package:travel_budget_app/core/theme_prefs.dart';
import 'package:travel_budget_app/widgets/empty_state.dart';
import 'package:travel_budget_app/widgets/page_shell.dart';
import 'package:travel_budget_app/widgets/line_bottom_action.dart';
import 'package:travel_budget_app/widgets/travel_line_icons.dart';
import 'package:travel_budget_app/l10n/app_localizations.dart';
import 'package:travel_budget_app/core/local_ops_store.dart';
import 'package:travel_budget_app/core/share/trip_share_service.dart';
import 'package:travel_budget_app/widgets/export_saved_dialog.dart';

/// Trips that contain today's calendar date (inclusive of start/end days),
/// most recently updated first.
List<Trip> pickOngoingTrips(List<Trip> trips) {
  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);
  final ongoing = <Trip>[];
  for (final t in trips) {
    final s = DateTime.fromMillisecondsSinceEpoch(t.startDateMillis);
    final e = DateTime.fromMillisecondsSinceEpoch(t.endDateMillis);
    final sd = DateTime(s.year, s.month, s.day);
    final ed = DateTime(e.year, e.month, e.day);
    if (!today.isBefore(sd) && !today.isAfter(ed)) {
      ongoing.add(t);
    }
  }
  ongoing.sort((a, b) => b.updatedAtMillis.compareTo(a.updatedAtMillis));
  return ongoing;
}

class TripListScreen extends ConsumerStatefulWidget {
  const TripListScreen({super.key});

  @override
  ConsumerState<TripListScreen> createState() => _TripListScreenState();
}

class _TripListScreenState extends ConsumerState<TripListScreen> {
  bool _selectMode = false;
  final Set<int> _selectedIds = {};
  final _searchCtrl = TextEditingController();
  _TripSort _tripSort = _TripSort.recentlyUpdated;

  String _mapTripShareErrorMessage(Object error, AppLocalizations l) {
    final message = error.toString();
    if (message.contains(TripShareErrorCode.loginRequired)) {
      return l.loginRequired;
    }
    if (message.contains(TripShareErrorCode.inviteNotFound)) {
      return l.joinInviteCodeNotFound;
    }
    if (message.contains(TripShareErrorCode.invalidInviteData)) {
      return l.joinInviteInvalidData;
    }
    if (message.contains(TripShareErrorCode.vipRequired)) {
      return l.tripShareVipRequired;
    }
    if (message.contains(TripShareErrorCode.inviteAlreadyUsed)) {
      return l.joinInviteAlreadyUsed;
    }
    if (message.contains(TripShareErrorCode.inviteExpired)) {
      return l.joinInviteExpired;
    }
    if (message.contains(TripShareErrorCode.alreadyMember)) {
      return l.joinTripAlreadyMember;
    }
    return userFacingErrorDetail(l, error);
  }

  void _newTrip() => context.push('/trip/new');

  void _exitSelectMode() {
    setState(() {
      _selectMode = false;
      _selectedIds.clear();
    });
  }

  void _toggleSelect(int id) {
    setState(() {
      if (_selectedIds.contains(id)) {
        _selectedIds.remove(id);
      } else {
        _selectedIds.add(id);
      }
    });
  }

  void _selectAll(List<Trip> trips) {
    setState(() {
      _selectedIds
        ..clear()
        ..addAll(trips.map((t) => t.id));
    });
  }

  Future<void> _importTrip() async {
    final l = AppLocalizations.of(context)!;
    try {
      const group = XTypeGroup(
        label: 'JSON',
        extensions: <String>['json'],
        uniformTypeIdentifiers: <String>['public.json'],
      );
      XFile? file;
      try {
        file = await openFile(acceptedTypeGroups: <XTypeGroup>[group]);
      } on ArgumentError {
        // Some iOS versions reject constrained type groups; fallback to picker default.
        file = await openFile();
      }
      if (file == null) return;
      final jsonString = await file.readAsString();
      if (!mounted || !context.mounted) return;
      final repo = ref.read(tripRepositoryProvider);
      final report = repo.diagnoseImportJson(jsonString);
      if (!mounted || !context.mounted) return;
      context.push(
        '/import/diagnostics',
        extra: <String, dynamic>{'report': report, 'repository': repo},
      );
    } catch (e) {
      if (!mounted || !context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l.importTripsFailed(userFacingErrorDetail(l, e))),
        ),
      );
    }
  }

  Future<void> _exportSelected() async {
    final l = AppLocalizations.of(context)!;
    if (_selectedIds.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l.exportTripsNoSelectionPrompt)));
      return;
    }
    try {
      final sorted = _selectedIds.toList()..sort();
      final repo = ref.read(expenseRepositoryProvider);
      final json = sorted.length == 1
          ? await repo.exportJsonString(sorted.first)
          : await repo.exportMultipleTripsJsonString(sorted);
      if (!mounted || !context.mounted) return;
      final name = sorted.length == 1
          ? 'travel_budget_trip_${sorted.first}.backup.json'
          : 'travel_budget_trips_${sorted.length}.backup.json';
      final ok = await saveBackupJson(
        suggestedName: name,
        contents: json,
        context: context,
      );
      if (!mounted || !context.mounted) return;
      if (ok) {
        await showExportSavedDialog(context);
        _exitSelectMode();
      }
    } catch (e) {
      if (!mounted || !context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l.exportTripsFailed(userFacingErrorDetail(l, e))),
        ),
      );
    }
  }

  void _showDonate() {
    final l = AppLocalizations.of(context)!;
    showDialog<void>(
      context: context,
      builder: (c) => AlertDialog(
        title: Text(l.donateDialogTitle),
        content: Text(l.donateDialogContent),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(c),
            child: Text(l.closeButton),
          ),
        ],
      ),
    );
  }

  Future<void> _showLanguageDialog() async {
    final l = AppLocalizations.of(context)!;
    final current = AppLanguageResolver.fromSystemLocale(
      Localizations.localeOf(context),
    );

    await showDialog<void>(
      context: context,
      builder: (c) => AlertDialog(
        title: Text(l.languageLabel),
        content: SingleChildScrollView(
          child: RadioGroup<AppLanguage>(
            groupValue: current,
            onChanged: (v) async {
              if (v == null) return;
              await LanguagePrefs.saveLanguage(v);
              ref.invalidate(appLocaleProvider);
              if (!context.mounted) return;
              Navigator.pop(c);
            },
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                RadioListTile<AppLanguage>(
                  value: AppLanguage.zhHans,
                  title: Text(l.languageName_zhHans),
                ),
                RadioListTile<AppLanguage>(
                  value: AppLanguage.zhHant,
                  title: Text(l.languageName_zhHant),
                ),
                RadioListTile<AppLanguage>(
                  value: AppLanguage.en,
                  title: Text(l.languageName_en),
                ),
                RadioListTile<AppLanguage>(
                  value: AppLanguage.ja,
                  title: Text(l.languageName_ja),
                ),
              ],
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(c),
            child: Text(l.closeButton),
          ),
        ],
      ),
    );
  }

  Future<void> _showThemeDialog() async {
    final l = AppLocalizations.of(context)!;
    final current =
        ref.read(appThemeModeProvider).valueOrNull ?? AppThemeMode.system;
    await showDialog<void>(
      context: context,
      builder: (c) => AlertDialog(
        title: Text(l.themeModeLabel),
        content: RadioGroup<AppThemeMode>(
          groupValue: current,
          onChanged: (v) async {
            if (v == null) return;
            await ThemePrefs.saveThemeMode(v);
            ref.invalidate(appThemeModeProvider);
            if (!context.mounted) return;
            Navigator.pop(c);
          },
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              RadioListTile<AppThemeMode>(
                value: AppThemeMode.system,
                title: Text(l.themeModeSystem),
              ),
              RadioListTile<AppThemeMode>(
                value: AppThemeMode.light,
                title: Text(l.themeModeLight),
              ),
              RadioListTile<AppThemeMode>(
                value: AppThemeMode.dark,
                title: Text(l.themeModeDark),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(c),
            child: Text(l.closeButton),
          ),
        ],
      ),
    );
  }

  Future<void> _acceptInvite() async {
    final l = AppLocalizations.of(context)!;
    final codeCtrl = TextEditingController();
    final code = await showDialog<String>(
      context: context,
      builder: (c) => AlertDialog(
        title: Text(l.joinTripDialogTitle),
        content: TextField(
          controller: codeCtrl,
          autofocus: true,
          textCapitalization: TextCapitalization.characters,
          decoration: InputDecoration(hintText: l.joinTripCodeHint),
          onSubmitted: (_) => Navigator.pop(c, codeCtrl.text.trim()),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(c),
            child: Text(l.cancelButton),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(c, codeCtrl.text.trim()),
            child: Text(l.joinButton),
          ),
        ],
      ),
    );
    if (code == null || code.trim().isEmpty) return;
    if (!mounted || !context.mounted) return;
    showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => PopScope(
        canPop: false,
        child: AlertDialog(
          content: Row(
            children: [
              const SizedBox(
                width: 28,
                height: 28,
                child: CircularProgressIndicator(strokeWidth: 2.5),
              ),
              const SizedBox(width: 18),
              Expanded(child: Text(l.joinTripProgressMessage)),
            ],
          ),
        ),
      ),
    );
    try {
      await ref.read(tripShareServiceProvider).acceptInviteCode(code.trim());
      await ref.read(supabaseSyncServiceProvider).runOnce();
      if (mounted && context.mounted) Navigator.of(context).pop();
      if (!mounted || !context.mounted) return;
      await showDialog<void>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: Text(l.joinTripSuccessDialogTitle),
          content: Text(l.joinTripSuccessDialogBody),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: Text(l.closeButton),
            ),
          ],
        ),
      );
    } catch (e) {
      if (mounted && context.mounted) Navigator.of(context).pop();
      if (!mounted || !context.mounted) return;
      final msg = _mapTripShareErrorMessage(e, l);
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l.joinFailed(msg))));
    }
  }

  Future<void> _showHomeSyncSheet() async {
    final l = AppLocalizations.of(context)!;
    final action = await showModalBottomSheet<String>(
      context: context,
      showDragHandle: true,
      builder: (c) => SafeArea(
        child: ListView(
          shrinkWrap: true,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
              child: Text(
                l.homeSyncSheetTitle,
                style: Theme.of(
                  c,
                ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.upload_file_outlined),
              title: Text(l.importTripsMenuItem),
              onTap: () => Navigator.pop(c, 'import'),
            ),
            ListTile(
              leading: const Icon(Icons.save_alt_outlined),
              title: Text(l.multiExportBackupMenuItem),
              onTap: () => Navigator.pop(c, 'export'),
            ),
            ListTile(
              leading: const Icon(Icons.group_add_outlined),
              title: Text(l.joinTripMenuItem),
              onTap: () => Navigator.pop(c, 'joinTrip'),
            ),
          ],
        ),
      ),
    );
    if (!mounted || action == null) return;
    await LocalOpsStore.bumpCounter('home_sync_$action');
    if (!mounted) return;
    switch (action) {
      case 'import':
        _importTrip();
        break;
      case 'export':
        setState(() => _selectMode = true);
        break;
      case 'joinTrip':
        final auth = ref.read(authServiceProvider);
        if (!auth.isSignedIn) {
          if (!mounted || !context.mounted) return;
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(l.loginRequired)));
          context.push('/auth');
          return;
        }
        await _acceptInvite();
        break;
    }
  }

  Future<void> _showHomeSettingsSheet() async {
    final l = AppLocalizations.of(context)!;
    final action = await showModalBottomSheet<String>(
      context: context,
      showDragHandle: true,
      builder: (c) => SafeArea(
        child: ListView(
          shrinkWrap: true,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
              child: Text(
                l.homeSettingsSheetTitle,
                style: Theme.of(
                  c,
                ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 4),
              child: Text(
                l.homeMoreSectionPreferences,
                style: Theme.of(c).textTheme.labelSmall?.copyWith(
                  color: Theme.of(c).colorScheme.primary,
                ),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.language_outlined),
              title: Text(l.languageLabel),
              onTap: () => Navigator.pop(c, 'language'),
            ),
            ListTile(
              leading: const Icon(Icons.palette_outlined),
              title: Text(l.themeModeLabel),
              onTap: () => Navigator.pop(c, 'theme'),
            ),
            const Divider(height: 1),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
              child: Text(
                l.homeMoreSectionTools,
                style: Theme.of(c).textTheme.labelSmall?.copyWith(
                  color: Theme.of(c).colorScheme.primary,
                ),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.delete_outline),
              title: Text(l.trashMenuItem),
              onTap: () => Navigator.pop(c, 'trash'),
            ),
            ListTile(
              leading: const Icon(Icons.history),
              title: Text(l.auditMenuItem),
              onTap: () => Navigator.pop(c, 'audit'),
            ),
            ListTile(
              leading: const Icon(Icons.tune_outlined),
              title: Text(l.opsSettingsMenuItem),
              onTap: () => Navigator.pop(c, 'opsSettings'),
            ),
            const Divider(height: 1),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
              child: Text(
                l.homeMoreSectionAbout,
                style: Theme.of(c).textTheme.labelSmall?.copyWith(
                  color: Theme.of(c).colorScheme.primary,
                ),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.info_outline),
              title: Text(l.aboutMenuItem),
              onTap: () => Navigator.pop(c, 'about'),
            ),
            ListTile(
              leading: const Icon(Icons.favorite_border),
              title: Text(l.donateMenuItem),
              onTap: () => Navigator.pop(c, 'donate'),
            ),
          ],
        ),
      ),
    );
    if (!mounted || action == null) return;
    await LocalOpsStore.bumpCounter('home_settings_$action');
    if (!mounted) return;
    switch (action) {
      case 'about':
        showDialog<void>(
          context: context,
          builder: (c) => AlertDialog(
            title: Text(l.aboutDialogTitle),
            content: Text(l.aboutDialogContent),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(c),
                child: Text(l.closeButton),
              ),
            ],
          ),
        );
        break;
      case 'donate':
        _showDonate();
        break;
      case 'language':
        await _showLanguageDialog();
        break;
      case 'theme':
        await _showThemeDialog();
        break;
      case 'trash':
        context.push('/ops/trash');
        break;
      case 'audit':
        context.push('/ops/audit');
        break;
      case 'opsSettings':
        context.push('/ops/settings');
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    LocalOpsStore.bumpCounter('build_trip_list');
    final async = ref.watch(tripsListProvider);
    final l = AppLocalizations.of(context)!;
    return PageShell(
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            _selectMode
                ? l.selectedTripsTitle(_selectedIds.length)
                : l.appTitle,
          ),
          leading: _selectMode
              ? Semantics(
                  label: l.exitMultiSelectTooltip,
                  button: true,
                  child: IconButton(
                    icon: const Icon(Icons.close),
                    tooltip: l.exitMultiSelectTooltip,
                    onPressed: _exitSelectMode,
                  ),
                )
              : null,
          actions: [
            if (_selectMode) ...[
              TextButton(
                onPressed: () {
                  async.whenData((trips) {
                    if (trips.isEmpty) return;
                    _selectAll(trips);
                  });
                },
                child: Text(l.selectAllButton),
              ),
              Semantics(
                label: l.exportSelectedTooltip,
                button: true,
                child: IconButton(
                  tooltip: l.exportSelectedTooltip,
                  icon: const Icon(Icons.save_alt_outlined),
                  onPressed: _exportSelected,
                ),
              ),
            ] else
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Semantics(
                    label: l.homeProfileTooltip,
                    button: true,
                    child: IconButton(
                      tooltip: l.homeProfileTooltip,
                      icon: const Icon(Icons.person_outline),
                      onPressed: () {
                        LocalOpsStore.bumpCounter('home_profile');
                        context.push('/profile');
                      },
                    ),
                  ),
                  Semantics(
                    label: l.homeSettingsTooltip,
                    button: true,
                    child: IconButton(
                      tooltip: l.homeSettingsTooltip,
                      icon: const Icon(Icons.settings_outlined),
                      onPressed: () {
                        LocalOpsStore.bumpCounter('home_settings_open');
                        _showHomeSettingsSheet();
                      },
                    ),
                  ),
                  Semantics(
                    label: l.homeSyncTooltip,
                    button: true,
                    child: IconButton(
                      tooltip: l.homeSyncTooltip,
                      icon: const Icon(Icons.cloud_sync_outlined),
                      onPressed: () {
                        LocalOpsStore.bumpCounter('home_sync_open');
                        _showHomeSyncSheet();
                      },
                    ),
                  ),
                ],
              ),
          ],
        ),
        body: async.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, _) => Center(
            child: Text(l.loadTripsFailed(userFacingErrorDetail(l, e))),
          ),
          data: (trips) {
            if (trips.isEmpty) {
              return EmptyState(
                title: l.emptyTripsTitle,
                subtitle: l.emptyTripsSubtitle,
                iconOverride: SizedBox(
                  width: 56,
                  height: 56,
                  child: NewTripLineIcon(
                    size: 56,
                    color: Theme.of(
                      context,
                    ).colorScheme.onSurfaceVariant.withValues(alpha: 0.4),
                  ),
                ),
              );
            }
            final query = _searchCtrl.text.trim().toLowerCase();
            final filtered = trips.where((t) {
              if (query.isEmpty) return true;
              return t.name.toLowerCase().contains(query);
            }).toList();
            filtered.sort((a, b) {
              switch (_tripSort) {
                case _TripSort.startDate:
                  return b.startDateMillis.compareTo(a.startDateMillis);
                case _TripSort.budgetRisk:
                  final aSpent = ref.watch(tripSpentProvider(a.id));
                  final bSpent = ref.watch(tripSpentProvider(b.id));
                  final aRisk =
                      a.totalBudgetMinor != null && a.totalBudgetMinor! > 0
                      ? aSpent / a.totalBudgetMinor!
                      : -1.0;
                  final bRisk =
                      b.totalBudgetMinor != null && b.totalBudgetMinor! > 0
                      ? bSpent / b.totalBudgetMinor!
                      : -1.0;
                  return bRisk.compareTo(aRisk);
                case _TripSort.recentlyUpdated:
                  return b.updatedAtMillis.compareTo(a.updatedAtMillis);
              }
            });
            final ongoingList = _selectMode ? const <Trip>[] : pickOngoingTrips(trips);
            final headerSlots = 1 + (ongoingList.isNotEmpty ? 1 : 0);
            return ListView.builder(
              padding: const EdgeInsets.fromLTRB(12, 8, 12, 24),
              itemCount: filtered.length + headerSlots,
              itemBuilder: (context, i) {
                if (i == 0) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _searchCtrl,
                            decoration: InputDecoration(
                              hintText: l.tripListSearchHint,
                              prefixIcon: const Icon(Icons.search),
                            ),
                            onChanged: (_) => setState(() {}),
                          ),
                        ),
                        const SizedBox(width: 8),
                        PopupMenuButton<_TripSort>(
                          tooltip: l.tripListSortLabel,
                          onSelected: (v) => setState(() => _tripSort = v),
                          itemBuilder: (context) => [
                            PopupMenuItem(
                              value: _TripSort.recentlyUpdated,
                              child: Text(l.tripListSortRecentlyUpdated),
                            ),
                            PopupMenuItem(
                              value: _TripSort.startDate,
                              child: Text(l.tripListSortStartDate),
                            ),
                            PopupMenuItem(
                              value: _TripSort.budgetRisk,
                              child: Text(l.tripListSortBudgetRisk),
                            ),
                          ],
                          child: const Padding(
                            padding: EdgeInsets.all(8),
                            child: Icon(Icons.sort),
                          ),
                        ),
                      ],
                    ),
                  );
                }
                if (ongoingList.isNotEmpty && i == 1) {
                  return _OngoingTripsCarousel(trips: ongoingList);
                }
                final t = filtered[i - headerSlots];
                return _TripCard(
                      trip: t,
                      selectionMode: _selectMode,
                      selected: _selectedIds.contains(t.id),
                      onToggleSelect: _toggleSelect,
                    )
                    .animate()
                    .fade(delay: (40 * (i - headerSlots)).ms)
                    .slideY(begin: 0.04);
              },
            );
          },
        ),
        bottomNavigationBar: _selectMode
            ? null
            : LineBottomAction(
                onPressed: _newTrip,
                icon: const NewTripLineIcon(size: 22),
                label: l.newTripButtonLabel,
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

class _OngoingTripsCarousel extends StatefulWidget {
  const _OngoingTripsCarousel({required this.trips});

  final List<Trip> trips;

  @override
  State<_OngoingTripsCarousel> createState() => _OngoingTripsCarouselState();
}

class _OngoingTripsCarouselState extends State<_OngoingTripsCarousel> {
  late final PageController _pageController;
  int _page = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final trips = widget.trips;
    if (trips.length == 1) {
      return _OngoingTripCard(trip: trips.first);
    }
    final primary = Theme.of(context).colorScheme.primary;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Semantics(
          label: l.homeOngoingCarouselSemantic,
          child: SizedBox(
            height: 218,
            child: PageView.builder(
              controller: _pageController,
              itemCount: trips.length,
              onPageChanged: (i) => setState(() => _page = i),
              itemBuilder: (context, i) => Padding(
                padding: const EdgeInsets.symmetric(horizontal: 2),
                child: _OngoingTripCard(trip: trips[i]),
              ),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(trips.length, (i) {
            final on = i == _page;
            return AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              margin: const EdgeInsets.symmetric(horizontal: 3),
              width: on ? 18 : 7,
              height: 7,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(4),
                color: primary.withValues(alpha: on ? 0.88 : 0.28),
              ),
            );
          }),
        ),
      ],
    );
  }
}

class _OngoingTripCard extends ConsumerWidget {
  const _OngoingTripCard({required this.trip});

  final Trip trip;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final spent = ref.watch(tripSpentProvider(trip.id));
    final budget = trip.totalBudgetMinor;
    final spentLabel = formatMoneyFromMinor(spent, trip.currency);
    final summary = budget != null
        ? l.activeTripCardSpentLine(
            spentLabel,
            formatMoneyFromMinor(budget, trip.currency),
          )
        : l.activeTripCardSpentLineNoBudget(spentLabel);

    final accent = theme.colorScheme.primary;
    return Card(
      margin: const EdgeInsets.only(bottom: 6),
      elevation: 0,
      color: theme.colorScheme.primaryContainer.withValues(alpha: 0.22),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
        side: BorderSide(color: accent.withValues(alpha: 0.28)),
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        clipBehavior: Clip.hardEdge,
        children: [
          Positioned(
            left: 0,
            top: 0,
            bottom: 0,
            child: ColoredBox(
              color: accent.withValues(alpha: 0.45),
              child: const SizedBox(width: 3),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(13, 8, 10, 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l.activeTripCardBadge,
                      style: theme.textTheme.labelSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: accent.withValues(alpha: 0.95),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        trip.name,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.12,
                          height: 1.25,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  summary,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                    height: 1.35,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 6),
                          visualDensity: VisualDensity.compact,
                        ),
                        onPressed: () => context.push('/trip/${trip.id}'),
                        child: Text(l.activeTripCardOpenTrip),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: FilledButton.tonal(
                        style: FilledButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 6),
                          visualDensity: VisualDensity.compact,
                        ),
                        onPressed: () =>
                            context.push('/trip/${trip.id}/expense/new'),
                        child: Text(l.activeTripCardRecordExpense),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TripCard extends ConsumerStatefulWidget {
  const _TripCard({
    required this.trip,
    required this.selectionMode,
    required this.selected,
    required this.onToggleSelect,
  });

  final Trip trip;
  final bool selectionMode;
  final bool selected;
  final void Function(int tripId) onToggleSelect;

  @override
  ConsumerState<_TripCard> createState() => _TripCardState();
}

class _TripCardState extends ConsumerState<_TripCard> {
  bool _expandMembers = false;
  _MemberSort _memberSort = _MemberSort.amountDesc;

  @override
  Widget build(BuildContext context) {
    final trip = widget.trip;
    final selectionMode = widget.selectionMode;
    final selected = widget.selected;
    final onToggleSelect = widget.onToggleSelect;
    final theme = Theme.of(context);
    final l = AppLocalizations.of(context)!;
    final start = DateTime.fromMillisecondsSinceEpoch(trip.startDateMillis);
    final end = DateTime.fromMillisecondsSinceEpoch(trip.endDateMillis);
    final spent = ref.watch(tripSpentProvider(trip.id));
    final persons =
        ref.watch(personsStreamProvider(trip.id)).valueOrNull ??
        const <Person>[];
    final byPerson =
        ref.watch(sumByPersonProvider(trip.id)).valueOrNull ??
        const <int, int>{};
    final expenses =
        ref.watch(expensesStreamProvider(trip.id)).valueOrNull ??
        const <Expense>[];
    final personsCount = persons.length;
    final perMember = personsCount > 0 ? spent ~/ personsCount : 0;
    final budget = trip.totalBudgetMinor;
    final progress = budget != null && budget > 0
        ? (spent / budget).clamp(0.0, 1.0)
        : 0.0;
    final over = budget != null && spent > budget;
    final progressRaw = budget != null && budget > 0 ? (spent / budget) : 0.0;
    final progressColor = progressRaw <= 0.7
        ? Colors.green.shade600
        : progressRaw <= 1.0
        ? Colors.orange.shade700
        : theme.colorScheme.error;
    final memberRows = persons
        .map(
          (p) => _MemberSpentRow(
            personId: p.id,
            name: p.name,
            amountMinor: byPerson[p.id] ?? 0,
          ),
        )
        .toList();
    if (_memberSort == _MemberSort.amountDesc) {
      memberRows.sort((a, b) => b.amountMinor.compareTo(a.amountMinor));
    } else {
      memberRows.sort(
        (a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()),
      );
    }
    const previewCount = 3;
    final hasMoreMembers = memberRows.length > previewCount;
    final shownMembers = !_expandMembers && hasMoreMembers
        ? memberRows.take(previewCount).toList()
        : memberRows;
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final remainingDays = tripDaysRemaining(start, end, today);
    final dailyRemaining = budget != null && remainingDays > 0
        ? (budget - spent) ~/ remainingDays
        : null;
    final elapsedDays =
        (today.difference(DateTime(start.year, start.month, start.day)).inDays +
                1)
            .clamp(0, tripDayCount(start, end));
    final timeProgress = tripDayCount(start, end) > 0
        ? elapsedDays / tripDayCount(start, end)
        : 0.0;
    const paceWarningThreshold = 0.15;
    final showPaceWarning =
        budget != null && progressRaw > (timeProgress + paceWarningThreshold);
    final riskLabel = progressRaw <= 0.7
        ? l.tripCardRiskLow
        : progressRaw <= 1.0
        ? l.tripCardRiskMedium
        : l.tripCardRiskHigh;

    return Card(
      margin: const EdgeInsets.only(bottom: 6),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () {
          if (selectionMode) {
            onToggleSelect(trip.id);
          } else {
            context.push('/trip/${trip.id}');
          }
        },
        child: Padding(
          padding: const EdgeInsets.fromLTRB(12, 10, 10, 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (selectionMode) ...[
                    Padding(
                      padding: const EdgeInsets.only(right: 8, top: 2),
                      child: Icon(
                        selected ? Icons.check_circle : Icons.circle_outlined,
                        color: selected
                            ? theme.colorScheme.primary
                            : theme.colorScheme.outline,
                      ),
                    ),
                  ],
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          trip.name,
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                            letterSpacing: 0.15,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          formatTripCardLine(context, start, end),
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                            height: 1.4,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (!selectionMode)
                    PopupMenuButton<String>(
                      child: Icon(
                        Icons.more_horiz,
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                      onSelected: (v) async {
                        if (v == 'delete') {
                          final ok = await showDialog<bool>(
                            context: context,
                            builder: (c) => AlertDialog(
                              title: Text(l.deleteTripDialogTitle),
                              content: Text(l.deleteTripDialogContent),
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
                          if (ok == true && context.mounted) {
                            await ref
                                .read(tripRepositoryProvider)
                                .softDeleteTrip(
                                  trip.id,
                                  ref.read(expenseRepositoryProvider),
                                );
                          }
                        }
                      },
                      itemBuilder: (context) => [
                        PopupMenuItem(
                          value: 'delete',
                          child: Text(l.deleteButton),
                        ),
                      ],
                    ),
                ],
              ),
              const SizedBox(height: 8),
              if (showPaceWarning) ...[
                Chip(
                  visualDensity: VisualDensity.compact,
                  backgroundColor: Colors.orange.withValues(alpha: 0.15),
                  side: BorderSide(color: Colors.orange.shade700),
                  label: Text(
                    l.tripCardOverSpeedBadge,
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: Colors.orange.shade900,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
              ],
              if (budget != null) ...[
                ClipRRect(
                  borderRadius: BorderRadius.circular(2),
                  child: LinearProgressIndicator(
                    value: progress.toDouble(),
                    minHeight: 4,
                    backgroundColor: theme.colorScheme.outlineVariant,
                    color: over ? theme.colorScheme.error : progressColor,
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      l.tripCardUsedLabel(
                        formatMoneyFromMinor(spent, trip.currency),
                      ),
                      style: theme.textTheme.bodySmall?.copyWith(
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      l.tripCardBudgetLabel(
                        formatMoneyFromMinor(budget, trip.currency),
                      ),
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  l.tripCardRiskLabel(riskLabel),
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: progressColor,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  l.tripCardPerMemberLabel(
                    formatMoneyFromMinor(perMember, trip.currency),
                  ),
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
                if (dailyRemaining != null) ...[
                  const SizedBox(height: 4),
                  Text(
                    l.tripCardDailyRemainingBudgetLabel(
                      formatMoneyFromMinor(dailyRemaining, trip.currency),
                    ),
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: dailyRemaining >= 0
                          ? theme.colorScheme.onSurfaceVariant
                          : theme.colorScheme.error,
                    ),
                  ),
                ],
              ] else
                Text(
                  l.tripCardRecordedLabel(
                    formatMoneyFromMinor(spent, trip.currency),
                  ),
                  style: theme.textTheme.bodySmall?.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
                ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      l.tripCardMemberActualSpendTitle,
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                  PopupMenuButton<_MemberSort>(
                    tooltip: l.tripCardSortMenuTooltip,
                    onSelected: (v) => setState(() => _memberSort = v),
                    itemBuilder: (context) => [
                      PopupMenuItem(
                        value: _MemberSort.amountDesc,
                        child: Text(l.tripCardSortByAmount),
                      ),
                      PopupMenuItem(
                        value: _MemberSort.nameAsc,
                        child: Text(l.tripCardSortByName),
                      ),
                    ],
                    child: Padding(
                      padding: const EdgeInsets.all(4),
                      child: Icon(
                        Icons.sort,
                        size: 18,
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              if (shownMembers.isNotEmpty)
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: shownMembers.map((m) {
                    final personExpenses =
                        expenses
                            .where((e) => e.payerPersonId == m.personId)
                            .toList()
                          ..sort(
                            (a, b) =>
                                b.createdAtMillis.compareTo(a.createdAtMillis),
                          );
                    return GestureDetector(
                      onLongPress: () {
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
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    l.tripCardMemberSummaryTitle(m.name),
                                    style: theme.textTheme.titleMedium
                                        ?.copyWith(fontWeight: FontWeight.w700),
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    l.tripCardMemberSummaryPaidLabel(
                                      formatMoneyFromMinor(
                                        personExpenses.fold<int>(
                                          0,
                                          (sum, e) => sum + e.amountMinor,
                                        ),
                                        trip.currency,
                                      ),
                                    ),
                                    style: theme.textTheme.bodyMedium?.copyWith(
                                      color: theme.colorScheme.onSurfaceVariant,
                                    ),
                                  ),
                                  const SizedBox(height: 10),
                                  if (personExpenses.isEmpty)
                                    Text(l.tripCardMemberSummaryEmpty)
                                  else
                                    ...personExpenses
                                        .take(5)
                                        .map(
                                          (e) => Padding(
                                            padding: const EdgeInsets.symmetric(
                                              vertical: 5,
                                            ),
                                            child: InkWell(
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                              onTap: () {
                                                Navigator.pop(c);
                                                context.push(
                                                  '/trip/${trip.id}/expense/${e.id}',
                                                );
                                              },
                                              child: Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                      horizontal: 8,
                                                      vertical: 8,
                                                    ),
                                                child: Row(
                                                  children: [
                                                    Expanded(
                                                      child: Text(e.title),
                                                    ),
                                                    Text(
                                                      formatMoneyFromMinor(
                                                        e.amountMinor,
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
                                          ),
                                        ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                      child: ActionChip(
                        visualDensity: VisualDensity.compact,
                        label: Text(
                          '${m.name} ${formatMoneyFromMinor(m.amountMinor, trip.currency)}',
                          style: theme.textTheme.labelSmall,
                        ),
                        onPressed: () {
                          context.push(
                            '/trip/${trip.id}?tab=person&personId=${m.personId}',
                          );
                        },
                      ),
                    );
                  }).toList(),
                ),
              if (hasMoreMembers)
                Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: TextButton(
                    onPressed: () =>
                        setState(() => _expandMembers = !_expandMembers),
                    child: Text(
                      _expandMembers
                          ? l.tripCardCollapseMembersButton
                          : l.tripCardMoreMembersHint(
                              memberRows.length - previewCount,
                            ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MemberSpentRow {
  const _MemberSpentRow({
    required this.personId,
    required this.name,
    required this.amountMinor,
  });
  final int personId;
  final String name;
  final int amountMinor;
}

enum _MemberSort { amountDesc, nameAsc }

enum _TripSort { recentlyUpdated, startDate, budgetRisk }
