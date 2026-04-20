import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:drift/drift.dart' show Value;
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart';
import 'package:uuid/uuid.dart';
import 'package:travel_budget_app/app_providers.dart';
import 'package:travel_budget_app/core/auth/friendly_auth_message.dart';
import 'package:travel_budget_app/core/plan_inline_image.dart';
import 'package:travel_budget_app/core/notification_service.dart';
import 'package:travel_budget_app/core/plan_travel_modes.dart';
import 'package:travel_budget_app/data/drift/database.dart';
import 'package:travel_budget_app/l10n/app_localizations.dart';

void _showPlanImageZoomDialog(
  BuildContext context, {
  File? file,
  Uint8List? memory,
}) {
  assert(file != null || memory != null);
  showDialog<void>(
    context: context,
    barrierDismissible: true,
    builder: (dialogContext) {
      return Dialog(
        insetPadding: const EdgeInsets.all(20),
        clipBehavior: Clip.antiAlias,
        child: InteractiveViewer(
          minScale: 0.5,
          maxScale: 4,
          child: GestureDetector(
            onTap: () => Navigator.of(dialogContext).pop(),
            behavior: HitTestBehavior.opaque,
            child: file != null
                ? Image.file(file, fit: BoxFit.contain)
                : Image.memory(memory!, fit: BoxFit.contain),
          ),
        ),
      );
    },
  );
}

/// Resolve a stored plan image reference to an on-disk file.
///
/// We intentionally store **only the file name** in DB/markdown (not an absolute
/// path), because app sandbox base paths can change across rebuilds/updates.
/// If we still encounter an absolute path (from older data), we fall back to
/// searching by basename under the current documents directory.
Future<File?> _resolvePlanImageFile(String stored) async {
  final s = stored.trim();
  if (s.isEmpty) return null;
  if (isPlanInlineImage(s)) return null;
  final direct = File(s);
  if (path.isAbsolute(s) && direct.existsSync()) return direct;

  final baseDir = await getApplicationDocumentsDirectory();
  final candidate = File(path.join(baseDir.path, 'plan_images', path.basename(s)));
  if (candidate.existsSync()) return candidate;
  return null;
}

class PlanTab extends ConsumerStatefulWidget {
  const PlanTab({super.key, required this.trip});

  final Trip trip;

  @override
  ConsumerState<PlanTab> createState() => _PlanTabState();
}

class _PlanTabState extends ConsumerState<PlanTab> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await NotificationService.instance.requestPermissions();
    });
  }

  @override
  Widget build(BuildContext context) {
    final trip = widget.trip;
    final l = AppLocalizations.of(context)!;
    final packingAsync = ref.watch(packingItemsStreamProvider(trip.id));
    final checklistAsync = ref.watch(checklistItemsStreamProvider(trip.id));
    final _ = ref.watch(planDaysStreamProvider(trip.id));
    final settingsAsync = ref.watch(planSettingsStreamProvider(trip.id));
    final packingCount = packingAsync.valueOrNull?.length ?? 0;
    final checklistCount = checklistAsync.valueOrNull?.length ?? 0;
    final tripLive = ref.watch(tripStreamProvider(trip.id)).valueOrNull ?? trip;

    return ListView(
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 96),
      children: [
        Wrap(
          spacing: 6,
          runSpacing: 6,
          children: [
            _planCountChip(
              context,
              icon: Icons.backpack_outlined,
              label: l.planPackingCountLabel(packingCount),
            ),
            _planCountChip(
              context,
              icon: Icons.checklist_outlined,
              label: l.planChecklistCountLabel(checklistCount),
            ),
          ],
        ),
        const SizedBox(height: 6),
        _UnifiedPlanCard(trip: trip),
        const SizedBox(height: 6),
        _SectionCard(
          title: l.planTravelGlobalSectionTitle,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _travelLegCompactCard(
                context,
                title: l.planTravelOutboundTitle,
                modeValue: tripLive.planOutboundTravelMode,
                dateTimeMillis: tripLive.planOutboundAtMillis,
                onModeChanged: (v) async {
                  await ref
                      .read(tripRepositoryProvider)
                      .patchTripPlanTransport(
                        tripId: trip.id,
                        planOutboundTravelMode: Value(v),
                      );
                },
                onPickDateTime: () async {
                  final picked = await _pickTripTransportDateTime(
                    context,
                    initialMillis: tripLive.planOutboundAtMillis,
                  );
                  if (picked == null) return;
                  await ref
                      .read(tripRepositoryProvider)
                      .patchTripPlanTransport(
                        tripId: trip.id,
                        planOutboundAtMillis: Value(picked),
                      );
                },
                onClearDateTime: () async {
                  await ref
                      .read(tripRepositoryProvider)
                      .patchTripPlanTransport(
                        tripId: trip.id,
                        planOutboundAtMillis: const Value(null),
                      );
                },
              ),
              const SizedBox(height: 6),
              _travelLegCompactCard(
                context,
                title: l.planTravelReturnTitle,
                modeValue: tripLive.planReturnTravelMode,
                dateTimeMillis: tripLive.planReturnAtMillis,
                onModeChanged: (v) async {
                  await ref
                      .read(tripRepositoryProvider)
                      .patchTripPlanTransport(
                        tripId: trip.id,
                        planReturnTravelMode: Value(v),
                      );
                },
                onPickDateTime: () async {
                  final picked = await _pickTripTransportDateTime(
                    context,
                    initialMillis: tripLive.planReturnAtMillis,
                  );
                  if (picked == null) return;
                  await ref
                      .read(tripRepositoryProvider)
                      .patchTripPlanTransport(
                        tripId: trip.id,
                        planReturnAtMillis: Value(picked),
                      );
                },
                onClearDateTime: () async {
                  await ref
                      .read(tripRepositoryProvider)
                      .patchTripPlanTransport(
                        tripId: trip.id,
                        planReturnAtMillis: const Value(null),
                      );
                },
              ),
            ],
          ),
        ),
        const SizedBox(height: 6),
        _SectionCard(
          title: l.planPackingTitle,
          headerActions: [
            IconButton(
              tooltip: l.planAddPacking,
              onPressed: () async {
                await _showPackingEditor(context, trip.id);
                await ref
                    .read(tripPlanRepositoryProvider)
                    .generateChecklistFromPackingItems(trip.id);
              },
              icon: const Icon(Icons.add_circle_outline),
            ),
            IconButton(
              tooltip: l.planBatchAddPacking,
              onPressed: () => _showPackingBatchEditor(context, trip.id),
              icon: const Icon(Icons.playlist_add),
            ),
          ],
          child: packingAsync.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, _) => Text(l.errorCenterText(userFacingErrorDetail(l, e))),
            data: (items) {
              if (items.isEmpty) return Text(l.planPackingEmpty);
              return Column(
                children: items.map((i) {
                  return ListTile(
                    dense: true,
                    visualDensity: VisualDensity.compact,
                    contentPadding: const EdgeInsets.symmetric(vertical: 2),
                    leading: Icon(
                      i.isRequired
                          ? Icons.verified_rounded
                          : Icons.circle_outlined,
                      size: 20,
                    ),
                    title: Text(i.name),
                    subtitle: i.note == null ? null : Text(i.note!),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          constraints: const BoxConstraints(
                            minWidth: 36,
                            minHeight: 36,
                          ),
                          padding: EdgeInsets.zero,
                          icon: const Icon(Icons.edit_outlined, size: 20),
                          onPressed: () async {
                            await _showPackingEditor(context, trip.id, item: i);
                            await ref
                                .read(tripPlanRepositoryProvider)
                                .generateChecklistFromPackingItems(trip.id);
                          },
                        ),
                        IconButton(
                          constraints: const BoxConstraints(
                            minWidth: 36,
                            minHeight: 36,
                          ),
                          padding: EdgeInsets.zero,
                          icon: const Icon(Icons.delete_outline, size: 20),
                          onPressed: () async {
                            await ref
                                .read(tripPlanRepositoryProvider)
                                .deletePackingItem(i.id);
                            await ref
                                .read(tripPlanRepositoryProvider)
                                .generateChecklistFromPackingItems(trip.id);
                          },
                        ),
                      ],
                    ),
                  );
                }).toList(),
              );
            },
          ),
        ),
        const SizedBox(height: 6),
        _SectionCard(
          title: l.planChecklistTitle,
          headerActions: [
            IconButton(
              onPressed: () async {
                await ref
                    .read(tripPlanRepositoryProvider)
                    .generateChecklistFromPackingItems(trip.id);
              },
              icon: const Icon(Icons.sync),
            ),
          ],
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              settingsAsync.when(
                loading: () => const SizedBox.shrink(),
                error: (_, _) => const SizedBox.shrink(),
                data: (settings) => _globalReminderTile(
                  context,
                  trip: trip,
                  settings: settings,
                ),
              ),
              checklistAsync.when(
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (e, _) => Text(l.errorCenterText(userFacingErrorDetail(l, e))),
                data: (items) {
                  final requiredItems =
                      packingAsync.valueOrNull
                          ?.where((e) => e.isRequired)
                          .toList() ??
                      const <TripPackingItem>[];
                  final optionalCount =
                      (packingAsync.valueOrNull?.length ?? 0) -
                      requiredItems.length;
                  if (items.isEmpty) {
                    return Align(
                      alignment: Alignment.centerLeft,
                      child: Text(l.planChecklistEmpty),
                    );
                  }
                  final checklistTiles = <Widget>[];
                  for (final item in items) {
                    checklistTiles.add(
                      CheckboxListTile(
                        dense: true,
                        visualDensity: VisualDensity.compact,
                        contentPadding: const EdgeInsets.symmetric(vertical: 2),
                        value: item.isChecked,
                        title: Text(item.title),
                        secondary: PopupMenuButton<String>(
                          onSelected: (v) async {
                            if (v == 'delete') {
                              await ref
                                  .read(tripPlanRepositoryProvider)
                                  .deleteChecklistItem(item.id);
                            }
                          },
                          itemBuilder: (context) => [
                            PopupMenuItem(
                              value: 'delete',
                              child: Text(l.deleteButton),
                            ),
                          ],
                        ),
                        onChanged: (v) async {
                          await ref
                              .read(tripPlanRepositoryProvider)
                              .updateChecklistItem(
                                id: item.id,
                                isChecked: v ?? false,
                              );
                        },
                      ),
                    );
                  }
                  if (optionalCount > 0) {
                    checklistTiles.add(
                      ListTile(
                        contentPadding: EdgeInsets.zero,
                        dense: true,
                        leading: const Icon(Icons.info_outline, size: 18),
                        title: Text(l.planOptionalItemsHint(optionalCount)),
                      ),
                    );
                  }
                  return Column(children: checklistTiles);
                },
              ),
            ],
          ),
        ),
      ],
    );
  }

  Future<void> _showPackingEditor(
    BuildContext context,
    int tripId, {
    TripPackingItem? item,
  }) async {
    final l = AppLocalizations.of(context)!;
    final nameCtrl = TextEditingController(text: item?.name ?? '');
    final noteCtrl = TextEditingController(text: item?.note ?? '');
    var required = item?.isRequired ?? false;
    await showDialog<void>(
      context: context,
      builder: (c) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: Text(item == null ? l.planAddPacking : l.planEditPacking),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameCtrl,
                decoration: InputDecoration(labelText: l.memberNameFieldLabel),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: noteCtrl,
                decoration: InputDecoration(labelText: l.planPackingNote),
              ),
              const SizedBox(height: 8),
              CheckboxListTile(
                value: required,
                onChanged: (v) => setState(() => required = v ?? false),
                title: Text(l.planPackingRequired),
                contentPadding: EdgeInsets.zero,
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(c),
              child: Text(l.cancelButton),
            ),
            FilledButton(
              onPressed: () async {
                if (nameCtrl.text.trim().isEmpty) return;
                if (item == null) {
                  await ref
                      .read(tripPlanRepositoryProvider)
                      .addPackingItem(
                        tripId: tripId,
                        name: nameCtrl.text,
                        note: noteCtrl.text,
                        isRequired: required,
                      );
                } else {
                  await ref
                      .read(tripPlanRepositoryProvider)
                      .updatePackingItem(
                        id: item.id,
                        name: nameCtrl.text,
                        note: noteCtrl.text,
                        isRequired: required,
                      );
                }
                if (context.mounted) Navigator.pop(c);
              },
              child: Text(l.saveTripButtonEditLabel),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _showPackingBatchEditor(BuildContext context, int tripId) async {
    final l = AppLocalizations.of(context)!;
    final rows = <({TextEditingController name, bool required})>[
      (name: TextEditingController(), required: true),
      (name: TextEditingController(), required: false),
      (name: TextEditingController(), required: false),
    ];
    await showDialog<void>(
      context: context,
      builder: (c) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          titlePadding: const EdgeInsets.fromLTRB(16, 12, 12, 4),
          contentPadding: const EdgeInsets.fromLTRB(16, 0, 16, 4),
          title: Text(
            l.planBatchAddPacking,
            style: Theme.of(
              context,
            ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
          ),
          content: SizedBox(
            width: 320,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: TextButton.icon(
                      style: TextButton.styleFrom(
                        visualDensity: VisualDensity.compact,
                        padding: const EdgeInsets.symmetric(horizontal: 4),
                      ),
                      onPressed: () {
                        rows.add((
                          name: TextEditingController(),
                          required: false,
                        ));
                        setState(() {});
                      },
                      icon: const Icon(Icons.add, size: 18),
                      label: Text(l.addMemberDialogAddButtonLabel),
                    ),
                  ),
                  const SizedBox(height: 4),
                  ...List.generate(rows.length, (idx) {
                    final row = rows[idx];
                    return Container(
                      margin: const EdgeInsets.only(bottom: 6),
                      padding: const EdgeInsets.fromLTRB(8, 6, 8, 6),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: Theme.of(
                            context,
                          ).colorScheme.outlineVariant.withValues(alpha: 0.65),
                        ),
                      ),
                      child: Column(
                        children: [
                          TextField(
                            controller: row.name,
                            decoration: InputDecoration(
                              isDense: true,
                              labelText: l.planPackingNameField(idx + 1),
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 8,
                              ),
                            ),
                          ),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              Icon(
                                Icons.verified_rounded,
                                size: 16,
                                color: Theme.of(context).colorScheme.onSurface,
                              ),
                              const SizedBox(width: 6),
                              Expanded(
                                child: Text(
                                  l.planPackingRequired,
                                  style: Theme.of(
                                    context,
                                  ).textTheme.labelMedium,
                                ),
                              ),
                              Switch(
                                materialTapTargetSize:
                                    MaterialTapTargetSize.shrinkWrap,
                                value: row.required,
                                onChanged: (v) {
                                  rows[idx] = (name: row.name, required: v);
                                  setState(() {});
                                },
                              ),
                            ],
                          ),
                        ],
                      ),
                    );
                  }),
                ],
              ),
            ),
          ),
          actionsPadding: const EdgeInsets.fromLTRB(8, 0, 8, 6),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(c),
              child: Text(l.cancelButton),
            ),
            FilledButton(
              onPressed: () async {
                final payload = <({String name, bool isRequired})>[];
                for (final r in rows) {
                  final name = r.name.text.trim();
                  if (name.isEmpty) continue;
                  payload.add((name: name, isRequired: r.required));
                }
                if (payload.isEmpty) return;
                await ref
                    .read(tripPlanRepositoryProvider)
                    .addPackingItemsBatch(tripId: tripId, items: payload);
                await ref
                    .read(tripPlanRepositoryProvider)
                    .generateChecklistFromPackingItems(tripId);
                if (context.mounted) Navigator.pop(c);
              },
              child: Text(l.saveTripButtonEditLabel),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _pickDefaultReminderTime(
    BuildContext context,
    int tripId, {
    required bool enabled,
    required TripPlanSetting? existing,
  }) async {
    final reminderBody = AppLocalizations.of(context)!.planChecklistTitle;
    if (!enabled) {
      final fallback = _defaultReminderDateTime(
        tripStartMillis: widget.trip.startDateMillis,
        existing: existing,
      );
      await ref
          .read(tripPlanRepositoryProvider)
          .upsertPlanSettings(
            tripId: tripId,
            defaultReminderEnabled: false,
            defaultReminderHour: fallback.hour,
            defaultReminderMinute: fallback.minute,
          );
      await _applyGlobalChecklistReminder(
        trip: widget.trip,
        when: fallback,
        enabled: false,
        reminderBody: reminderBody,
      );
      return;
    }
    final selected = await _pickDateTime(
      context: context,
      initial: _defaultReminderDateTime(
        tripStartMillis: widget.trip.startDateMillis,
        existing: existing,
      ),
    );
    if (selected == null) return;
    await ref
        .read(tripPlanRepositoryProvider)
        .upsertPlanSettings(
          tripId: tripId,
          defaultReminderEnabled: enabled,
          defaultReminderHour: selected.hour,
          defaultReminderMinute: selected.minute,
        );
    await _applyGlobalChecklistReminder(
      trip: widget.trip,
      when: selected,
      enabled: enabled,
      reminderBody: reminderBody,
    );
  }

  Future<DateTime?> _pickDateTime({
    required BuildContext context,
    required DateTime initial,
  }) async {
    final date = await showDatePicker(
      context: context,
      firstDate: DateTime.now().subtract(const Duration(days: 1)),
      lastDate: DateTime.now().add(const Duration(days: 3650)),
      initialDate: initial,
    );
    if (date == null) return null;
    if (!context.mounted) return null;
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(initial),
    );
    if (time == null) return null;
    return DateTime(date.year, date.month, date.day, time.hour, time.minute);
  }

  DateTime _defaultReminderDateTime({
    required int tripStartMillis,
    required TripPlanSetting? existing,
  }) {
    final start = DateTime.fromMillisecondsSinceEpoch(tripStartMillis);
    return DateTime(start.year, start.month, start.day)
        .subtract(const Duration(days: 1))
        .add(
          Duration(
            hours: existing?.defaultReminderHour ?? 20,
            minutes: existing?.defaultReminderMinute ?? 0,
          ),
        );
  }

  Future<void> _applyGlobalChecklistReminder({
    required Trip trip,
    required DateTime when,
    required bool enabled,
    required String reminderBody,
  }) async {
    final reminderId = 90000000 + trip.id;
    final items = await ref
        .read(tripPlanRepositoryProvider)
        .watchChecklistItems(trip.id)
        .first;
    if (!enabled) {
      await NotificationService.instance.cancelReminder(reminderId);
      for (final item in items) {
        await ref
            .read(tripPlanRepositoryProvider)
            .updateChecklistItem(
              id: item.id,
              remindAtMillis: null,
              useDefaultReminder: false,
            );
      }
      return;
    }
    for (final item in items) {
      await ref
          .read(tripPlanRepositoryProvider)
          .updateChecklistItem(
            id: item.id,
            remindAtMillis: when.millisecondsSinceEpoch,
            useDefaultReminder: true,
          );
    }
    await NotificationService.instance.cancelReminder(reminderId);
    await NotificationService.instance.scheduleChecklistReminder(
      reminderId: reminderId,
      title: trip.name,
      body: reminderBody,
      when: when,
    );
  }

  String _formatReminderDateTime(BuildContext context, DateTime dateTime) {
    final localizations = MaterialLocalizations.of(context);
    final dateText = localizations.formatFullDate(dateTime);
    final timeText = localizations.formatTimeOfDay(
      TimeOfDay.fromDateTime(dateTime),
      alwaysUse24HourFormat: MediaQuery.of(context).alwaysUse24HourFormat,
    );
    return '$dateText $timeText';
  }

  Future<int?> _pickTripTransportDateTime(
    BuildContext context, {
    int? initialMillis,
  }) async {
    final now = DateTime.now();
    final initial = initialMillis == null
        ? now
        : DateTime.fromMillisecondsSinceEpoch(initialMillis);
    final date = await showDatePicker(
      context: context,
      firstDate: DateTime(now.year - 2, 1, 1),
      lastDate: DateTime(now.year + 5, 12, 31),
      initialDate: initial,
    );
    if (date == null || !context.mounted) return null;
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(initial),
    );
    if (time == null) return null;
    return DateTime(
      date.year,
      date.month,
      date.day,
      time.hour,
      time.minute,
    ).millisecondsSinceEpoch;
  }

  Widget _travelDateTimeCompactRow(
    BuildContext context, {
    required int? valueMillis,
    required Future<void> Function() onPick,
    required Future<void> Function() onClear,
  }) {
    final l = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final text = valueMillis == null
        ? l.planTravelDateTimeNotSet
        : _formatReminderDateTime(
            context,
            DateTime.fromMillisecondsSinceEpoch(valueMillis),
          );
    return Row(
      children: [
        Icon(
          Icons.event_outlined,
          size: 15,
          color: theme.colorScheme.onSurfaceVariant,
        ),
        const SizedBox(width: 4),
        Expanded(
          child: Text(
            text,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.labelSmall?.copyWith(
              color: theme.colorScheme.onSurface,
            ),
          ),
        ),
        IconButton(
          visualDensity: VisualDensity.compact,
          padding: EdgeInsets.zero,
          constraints: const BoxConstraints(minWidth: 30, minHeight: 30),
          tooltip: l.planTravelPickDateTime,
          onPressed: onPick,
          icon: const Icon(Icons.edit_calendar_outlined, size: 16),
        ),
        if (valueMillis != null)
          IconButton(
            visualDensity: VisualDensity.compact,
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(minWidth: 30, minHeight: 30),
            tooltip: l.planTravelClearDateTime,
            onPressed: onClear,
            icon: const Icon(Icons.close, size: 16),
          ),
      ],
    );
  }

  Widget _travelLegCompactCard(
    BuildContext context, {
    required String title,
    required String? modeValue,
    required int? dateTimeMillis,
    required Future<void> Function(String?) onModeChanged,
    required Future<void> Function() onPickDateTime,
    required Future<void> Function() onClearDateTime,
  }) {
    return Container(
      padding: const EdgeInsets.fromLTRB(6, 4, 6, 4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: Theme.of(context).colorScheme.surfaceContainerLowest,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
              fontWeight: FontWeight.w700,
              letterSpacing: 0.2,
            ),
          ),
          const SizedBox(height: 4),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                flex: 5,
                child: _planTravelModeDropdown(
                  context,
                  value: modeValue,
                  onChanged: onModeChanged,
                ),
              ),
              const SizedBox(width: 6),
              Expanded(
                flex: 6,
                child: _travelDateTimeCompactRow(
                  context,
                  valueMillis: dateTimeMillis,
                  onPick: onPickDateTime,
                  onClear: onClearDateTime,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _globalReminderTile(
    BuildContext context, {
    required Trip trip,
    required TripPlanSetting? settings,
  }) {
    final l = AppLocalizations.of(context)!;
    final enabled = settings?.defaultReminderEnabled ?? false;
    final defaultTime = _defaultReminderDateTime(
      tripStartMillis: trip.startDateMillis,
      existing: settings,
    );
    return ListTile(
      dense: true,
      visualDensity: VisualDensity.compact,
      contentPadding: EdgeInsets.zero,
      title: Text(l.planDefaultReminderEnabled),
      subtitle: Text(
        l.planDefaultReminderAt(_formatReminderDateTime(context, defaultTime)),
      ),
      leading: Switch(
        value: enabled,
        onChanged: (v) => _pickDefaultReminderTime(
          context,
          trip.id,
          enabled: v,
          existing: settings,
        ),
      ),
      trailing: IconButton(
        visualDensity: VisualDensity.compact,
        tooltip: l.planTravelPickDateTime,
        onPressed: () => _pickDefaultReminderTime(
          context,
          trip.id,
          enabled: true,
          existing: settings,
        ),
        icon: const Icon(Icons.event_outlined, size: 18),
      ),
    );
  }

  Widget _planCountChip(
    BuildContext context, {
    required IconData icon,
    required String label,
  }) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest.withValues(
          alpha: 0.45,
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: theme.colorScheme.outlineVariant.withValues(alpha: 0.75),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 15, color: theme.colorScheme.onSurfaceVariant),
          const SizedBox(width: 6),
          Text(label, style: theme.textTheme.labelMedium),
        ],
      ),
    );
  }
}

Widget _planTravelModeDropdown(
  BuildContext context, {
  required String? value,
  required Future<void> Function(String?) onChanged,
}) {
  final theme = Theme.of(context);
  final l = AppLocalizations.of(context)!;
  return DropdownButtonFormField<String?>(
    key: ValueKey<String?>(value),
    initialValue: value,
    isExpanded: true,
    decoration: InputDecoration(
      isDense: true,
      contentPadding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
      border: InputBorder.none,
      enabledBorder: InputBorder.none,
      focusedBorder: InputBorder.none,
    ),
    selectedItemBuilder: (context) {
      return [
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: Text(l.planTravelModeNotSet),
        ),
        ...kPlanTravelModeKeys.map(
          (k) => Align(
            alignment: AlignmentDirectional.centerStart,
            child: Row(
              children: [
                Icon(
                  planTravelModeIcon(k),
                  size: 16,
                  color: theme.colorScheme.onSurface,
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    planTravelModeLabel(context, k),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
        ),
      ];
    },
    items: [
      DropdownMenuItem<String?>(
        value: null,
        child: Text(l.planTravelModeNotSet),
      ),
      ...kPlanTravelModeKeys.map(
        (k) => DropdownMenuItem<String?>(
          value: k,
          child: Row(
            children: [
              Icon(
                planTravelModeIcon(k),
                size: 16,
                color: theme.colorScheme.onSurface,
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  planTravelModeLabel(context, k),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ),
    ],
    onChanged: (v) => onChanged(v),
  );
}

class _UnifiedPlanCard extends ConsumerWidget {
  const _UnifiedPlanCard({required this.trip});

  final Trip trip;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context)!;
    final planDays =
        ref.watch(planDaysStreamProvider(trip.id)).valueOrNull ??
        const <TripPlanDay>[];
    TripPlanDay? row;
    for (final d in planDays) {
      if (d.dayIndex == 0) {
        row = d;
        break;
      }
    }
    return Card(
      margin: EdgeInsets.zero,
      child: ExpansionTile(
        tilePadding: const EdgeInsets.fromLTRB(12, 4, 12, 4),
        childrenPadding: const EdgeInsets.fromLTRB(12, 0, 12, 10),
        expandedAlignment: Alignment.centerLeft,
        expandedCrossAxisAlignment: CrossAxisAlignment.start,
        title: Text(
          l.planMasterTitle,
          textAlign: TextAlign.start,
          style: Theme.of(
            context,
          ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800),
        ),
        subtitle: Text(
          _planSummaryText(row?.planText, l),
          textAlign: TextAlign.start,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: TextButton.icon(
              onPressed: () => _editUnifiedPlan(context, row?.planText ?? ''),
              icon: const Icon(Icons.edit_note),
              label: Text(l.planEditDayText),
            ),
          ),
          const SizedBox(height: 8),
          if ((row?.planText ?? '').trim().isNotEmpty)
            _ReadOnlyRichContent(content: row!.planText!)
          else
            Align(alignment: Alignment.centerLeft, child: Text(l.planDayEmpty)),
        ],
      ),
    );
  }

  Future<void> _editUnifiedPlan(BuildContext context, String initial) async {
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => _DayPlanRichEditorScreen(
          trip: trip,
          dayIndex: 0,
          dayLabel: AppLocalizations.of(context)!.planMasterTitle,
          initialContent: initial,
        ),
      ),
    );
  }
}

String _planSummaryText(String? raw, AppLocalizations l) {
  final text = (raw ?? '').trim();
  if (text.isEmpty) return l.planDayEmpty;
  final lines = text.split('\n').where((e) => e.trim().isNotEmpty).toList();
  final nonImage = lines.where((e) => !_isMarkdownImageLine(e)).toList();
  if (nonImage.isNotEmpty) {
    return nonImage.join(' ').replaceAll(RegExp(r'[#*_`>]'), '').trim();
  }
  final imageCount = lines.where(_isMarkdownImageLine).length;
  if (imageCount > 0) return l.planImagesOnlySummary(imageCount);
  return text;
}

bool _isMarkdownImageLine(String line) {
  final t = line.trim();
  return RegExp(r'^!\[[^\]]*\]\(([^)]+)\)$').hasMatch(t);
}

String? _parseMarkdownImagePath(String line) {
  final match = RegExp(r'^!\[[^\]]*\]\(([^)]+)\)$').firstMatch(line.trim());
  return match?.group(1);
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({
    required this.title,
    required this.child,
    this.headerActions = const [],
  });

  final String title;
  final Widget child;
  final List<Widget> headerActions;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(10, 8, 8, 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    title,
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                ...headerActions,
              ],
            ),
            const SizedBox(height: 6),
            child,
          ],
        ),
      ),
    );
  }
}

class _ReadOnlyRichContent extends StatelessWidget {
  const _ReadOnlyRichContent({required this.content});

  final String content;

  @override
  Widget build(BuildContext context) {
    final lines = content.split('\n');
    final theme = Theme.of(context);
    final blocks = <Widget>[];
    final textBuffer = <String>[];

    void flushText() {
      if (textBuffer.isEmpty) return;
      final text = textBuffer.join('\n').trim();
      textBuffer.clear();
      if (text.isEmpty) return;
      blocks.add(
        Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: SelectableText(
            text,
            style: theme.textTheme.bodyLarge?.copyWith(height: 1.45),
          ),
        ),
      );
    }

    for (final raw in lines) {
      final imagePath = _parseMarkdownImagePath(raw);
      if (imagePath != null) {
        flushText();
        blocks.add(
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: _InlinePlanImage(path: imagePath),
          ),
        );
      } else {
        textBuffer.add(raw);
      }
    }
    flushText();

    if (blocks.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: blocks,
    );
  }
}

class _EditorPlanImageTile extends StatelessWidget {
  const _EditorPlanImageTile({
    required this.stored,
    required this.theme,
    required this.l,
    required this.onRemove,
  });

  final String stored;
  final ThemeData theme;
  final AppLocalizations l;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final mem = decodePlanInlineImageBytes(stored);
    Widget imageBody({required bool loading, File? file}) {
      if (loading) {
        return Center(
          child: SizedBox(
            width: 14,
            height: 14,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        );
      }
      if (file != null) {
        return Image.file(file, fit: BoxFit.cover);
      }
      return Center(
        child: Icon(
          Icons.broken_image_outlined,
          size: 20,
          color: theme.colorScheme.outline,
        ),
      );
    }

    if (mem != null) {
      return SizedBox(
        width: 72,
        height: 72,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Positioned.fill(
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  borderRadius: BorderRadius.circular(8),
                  onTap: () =>
                      _showPlanImageZoomDialog(context, memory: mem),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: ColoredBox(
                      color: theme.colorScheme.surfaceContainerHighest,
                      child: Image.memory(mem, fit: BoxFit.cover),
                    ),
                  ),
                ),
              ),
            ),
            Positioned(
              top: -2,
              right: -2,
              child: Tooltip(
                message: l.planRemoveImage,
                child: Material(
                  elevation: 1,
                  color: theme.colorScheme.surface.withValues(alpha: 0.94),
                  shape: const CircleBorder(),
                  child: InkWell(
                    customBorder: const CircleBorder(),
                    onTap: onRemove,
                    child: Padding(
                      padding: const EdgeInsets.all(5),
                      child: Icon(
                        Icons.close,
                        size: 16,
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      );
    }

    return FutureBuilder<File?>(
      future: _resolvePlanImageFile(stored),
      builder: (context, snap) {
        final f = snap.data;
        final exists = f != null;
        return SizedBox(
          width: 72,
          height: 72,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Positioned.fill(
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    borderRadius: BorderRadius.circular(8),
                    onTap: () {
                      if (!exists) return;
                      _showPlanImageZoomDialog(context, file: f);
                    },
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: ColoredBox(
                        color: theme.colorScheme.surfaceContainerHighest,
                        child: imageBody(
                          loading:
                              snap.connectionState != ConnectionState.done,
                          file: exists ? f : null,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              Positioned(
                top: -2,
                right: -2,
                child: Tooltip(
                  message: l.planRemoveImage,
                  child: Material(
                    elevation: 1,
                    color: theme.colorScheme.surface.withValues(alpha: 0.94),
                    shape: const CircleBorder(),
                    child: InkWell(
                      customBorder: const CircleBorder(),
                      onTap: onRemove,
                      child: Padding(
                        padding: const EdgeInsets.all(5),
                        child: Icon(
                          Icons.close,
                          size: 16,
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _InlinePlanImage extends StatelessWidget {
  const _InlinePlanImage({required this.path});

  final String path;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l = AppLocalizations.of(context)!;
    final mem = decodePlanInlineImageBytes(path);
    if (mem != null) {
      return InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: () => _showPlanImageZoomDialog(context, memory: mem),
        child: Container(
          width: 128,
          height: 128,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: theme.colorScheme.outlineVariant),
            color: theme.colorScheme.surfaceContainerHighest,
          ),
          clipBehavior: Clip.antiAlias,
          child: Image.memory(mem, fit: BoxFit.cover),
        ),
      );
    }
    return FutureBuilder<File?>(
      future: _resolvePlanImageFile(path),
      builder: (context, snap) {
        final file = snap.data;
        final exists = file != null;
        return InkWell(
          borderRadius: BorderRadius.circular(10),
          onTap: exists
              ? () => _showPlanImageZoomDialog(context, file: file)
              : null,
          child: Container(
            width: 128,
            height: 128,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: theme.colorScheme.outlineVariant),
              color: theme.colorScheme.surfaceContainerHighest,
            ),
            clipBehavior: Clip.antiAlias,
            child: snap.connectionState != ConnectionState.done
                ? Center(
                    child: SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  )
                : exists
                    ? Image.file(file, fit: BoxFit.cover)
                    : Center(
                        child: Text(
                          l.planImageMissing,
                          textAlign: TextAlign.center,
                        ),
                      ),
          ),
        );
      },
    );
  }
}

class _DayPlanRichEditorScreen extends ConsumerStatefulWidget {
  const _DayPlanRichEditorScreen({
    required this.trip,
    required this.dayIndex,
    required this.dayLabel,
    required this.initialContent,
  });

  final Trip trip;
  final int dayIndex;
  final String dayLabel;
  final String initialContent;

  @override
  ConsumerState<_DayPlanRichEditorScreen> createState() =>
      _DayPlanRichEditorScreenState();
}

class _DayPlanRichEditorScreenState
    extends ConsumerState<_DayPlanRichEditorScreen> {
  final List<_PlanEditorNode> _nodes = [];
  bool _isSaving = false;
  bool _dirty = false;
  bool _removingImage = false;
  int _activeTextNode = 0;

  @override
  void initState() {
    super.initState();
    _nodes
      ..clear()
      ..addAll(_parseNodes(widget.initialContent));
    if (_nodes.isEmpty || _nodes.first.type != _PlanEditorNodeType.text) {
      _nodes.insert(0, _PlanEditorNode.text(''));
    }
    for (final n in _nodes) {
      _attachPlanTextListener(n);
    }
  }

  Future<void> _savePlanText() async {
    if (_isSaving) return;
    _isSaving = true;
    final images = await ref
        .read(tripPlanRepositoryProvider)
        .watchDayImages(widget.trip.id, widget.dayIndex)
        .first;
    await ref
        .read(tripPlanRepositoryProvider)
        .upsertPlanDayText(
          tripId: widget.trip.id,
          dayIndex: widget.dayIndex,
          planText: _composeFromNodes(_nodes, images),
        );
    if (mounted) {
      setState(() => _dirty = false);
    }
    _isSaving = false;
  }

  Future<String> _copyAndRegisterImage(String sourcePath) async {
    final baseDir = await getApplicationDocumentsDirectory();
    final destDir = Directory(path.join(baseDir.path, 'plan_images'));
    await destDir.create(recursive: true);
    final ext = path.extension(sourcePath);
    final safeExt = ext.isEmpty ? '.jpg' : ext;
    final fileName = '${const Uuid().v4()}$safeExt';
    final destPath = path.join(destDir.path, fileName);
    await File(sourcePath).copy(destPath);
    await ref
        .read(tripPlanRepositoryProvider)
        .addDayImage(
          tripId: widget.trip.id,
          dayIndex: widget.dayIndex,
          localPath: fileName,
        );
    return fileName;
  }

  Future<void> _deleteImageByPath(String localPath) async {
    final imgs = await ref
        .read(tripPlanRepositoryProvider)
        .watchDayImages(widget.trip.id, widget.dayIndex)
        .first;
    for (final img in imgs.where((e) => e.localPath == localPath)) {
      await ref.read(tripPlanRepositoryProvider).deleteDayImage(img.id);
    }
    if (isPlanInlineImage(localPath)) return;
    final f = await _resolvePlanImageFile(localPath);
    if (f != null && f.existsSync()) {
      try {
        await f.delete();
      } catch (_) {}
    }
  }

  Future<void> _pickImages() async {
    final picker = ImagePicker();
    final files = await picker.pickMultiImage(imageQuality: 85);
    if (files.isEmpty) return;
    const maxBytes = 4 * 1024 * 1024;
    for (final x in files) {
      if (kIsWeb) {
        final bytes = await x.readAsBytes();
        if (bytes.length > maxBytes) continue;
        final encoded = encodePlanInlineImage(bytes);
        await ref.read(tripPlanRepositoryProvider).addDayImage(
              tripId: widget.trip.id,
              dayIndex: widget.dayIndex,
              localPath: encoded,
            );
        _insertImageNodeAtCursor(encoded);
      } else {
        final localPath = await _copyAndRegisterImage(x.path);
        _insertImageNodeAtCursor(localPath);
      }
    }
    if (mounted) setState(() {});
  }

  void _insertImageNodeAtCursor(String localPath) {
    final idx = _activeTextNode.clamp(0, _nodes.length - 1);
    final node = _nodes[idx];
    if (node.type != _PlanEditorNodeType.text || node.controller == null) {
      _nodes.add(_PlanEditorNode.image(localPath));
      final tail = _PlanEditorNode.text('');
      _nodes.add(tail);
      _attachPlanTextListener(tail);
      _activeTextNode = _nodes.length - 1;
      setState(() => _dirty = true);
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        tail.focusNode?.requestFocus();
        tail.controller?.selection = const TextSelection.collapsed(offset: 0);
      });
      return;
    }
    final c = node.controller!;
    final selection = c.selection;
    final start = selection.start < 0 ? c.text.length : selection.start;
    final end = selection.end < 0 ? c.text.length : selection.end;
    final before = c.text.substring(0, start);
    final after = c.text.substring(end);
    c.text = before;
    final inserted = [
      _PlanEditorNode.image(localPath),
      _PlanEditorNode.text(after),
    ];
    _attachPlanTextListener(inserted.last);
    _nodes.insertAll(idx + 1, inserted);
    _activeTextNode = idx + 2;
    setState(() => _dirty = true);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      inserted.last.focusNode?.requestFocus();
      inserted.last.controller?.selection = TextSelection.collapsed(
        offset: after.length,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    return PopScope(
      onPopInvokedWithResult: (didPop, _) async {
        if (didPop) {
          await _savePlanText();
        }
      },
      child: Scaffold(
        backgroundColor: theme.colorScheme.surface,
        appBar: AppBar(
          backgroundColor: theme.colorScheme.surface,
          surfaceTintColor: Colors.transparent,
          title: Text(widget.dayLabel),
          actions: [
            IconButton(
              tooltip: l.deleteButton,
              onPressed: () async {
                await ref
                    .read(tripPlanRepositoryProvider)
                    .clearPlanDayText(
                      tripId: widget.trip.id,
                      dayIndex: widget.dayIndex,
                    );
                final imgs = await ref
                    .read(tripPlanRepositoryProvider)
                    .watchDayImages(widget.trip.id, widget.dayIndex)
                    .first;
                for (final img in imgs) {
                  await ref
                      .read(tripPlanRepositoryProvider)
                      .deleteDayImage(img.id);
                }
                if (context.mounted) Navigator.pop(context);
              },
              icon: const Icon(Icons.delete_outline),
            ),
            TextButton(
              onPressed: () async {
                await _savePlanText();
                if (context.mounted) Navigator.pop(context);
              },
              child: Text(l.saveTripButtonEditLabel),
            ),
          ],
        ),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 6, 20, 0),
              child: Text(
                _dirty ? l.planEditingStatusEditing : l.planEditingStatusSaved,
                style: theme.textTheme.labelSmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
                itemCount: _nodes.length,
                itemBuilder: (context, i) {
                  final node = _nodes[i];
                  if (node.type == _PlanEditorNodeType.image &&
                      node.imagePath != null) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: _EditorPlanImageTile(
                          stored: node.imagePath!,
                          theme: theme,
                          l: l,
                          onRemove: () => unawaited(_removeImageNodeAt(i)),
                        ),
                      ),
                    );
                  }
                  final raw = node.controller?.text ?? '';
                  final visibleEmpty = raw.replaceAll('\u200B', '').isEmpty;
                  return TextField(
                    controller: node.controller,
                    focusNode: node.focusNode,
                    maxLines: null,
                    minLines: 1,
                    keyboardType: TextInputType.multiline,
                    textInputAction: TextInputAction.newline,
                    style: theme.textTheme.bodyLarge?.copyWith(
                      fontSize: 17,
                      height: 1.35,
                    ),
                    strutStyle: StrutStyle(
                      fontSize: 17,
                      height: 1.35,
                      leading: 0,
                      forceStrutHeight: true,
                    ),
                    onTap: () => _activeTextNode = i,
                    decoration: InputDecoration(
                      filled: false,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      disabledBorder: InputBorder.none,
                      errorBorder: InputBorder.none,
                      focusedErrorBorder: InputBorder.none,
                      border: InputBorder.none,
                      isDense: true,
                      isCollapsed: true,
                      contentPadding: EdgeInsets.zero,
                      hintText: i == 0 && visibleEmpty ? l.planDayHint : null,
                      hintStyle: TextStyle(
                        color: theme.colorScheme.onSurfaceVariant.withValues(
                          alpha: 0.65,
                        ),
                        fontSize: 17,
                        height: 1.35,
                      ),
                    ),
                  );
                },
              ),
            ),
            _EditorBottomBar(
              photoCount: _imageCount(_nodes),
              onAddImage: _pickImages,
            ),
          ],
        ),
      ),
    );
  }

  void _attachPlanTextListener(_PlanEditorNode n) {
    if (n.type != _PlanEditorNodeType.text ||
        n.controller == null ||
        n.hasDirtyListener) {
      return;
    }
    n.hasDirtyListener = true;
    n.controller!.addListener(() {
      if (!mounted || _removingImage) return;
      final i = _nodes.indexOf(n);
      if (!_dirty && mounted) {
        setState(() => _dirty = true);
      }
      if (i >= 0) {
        _activeTextNode = i;
      }
    });
  }

  void _mergeAdjacentTextNodes() {
    var i = 0;
    while (i < _nodes.length - 1) {
      final a = _nodes[i];
      final b = _nodes[i + 1];
      if (a.type == _PlanEditorNodeType.text &&
          b.type == _PlanEditorNodeType.text &&
          a.controller != null &&
          b.controller != null) {
        final ca = a.controller!;
        final cb = b.controller!;
        final beforeLen = ca.text.length;
        final bCursor = cb.selection.start;
        ca.text = ca.text + cb.text;
        ca.selection = TextSelection.collapsed(
          offset: (beforeLen + bCursor).clamp(0, ca.text.length),
        );
        cb.dispose();
        b.focusNode?.dispose();
        _nodes.removeAt(i + 1);
      } else {
        i++;
      }
    }
  }

  void _ensureBookendsText() {
    if (_nodes.isEmpty) {
      final n = _PlanEditorNode.text('');
      _nodes.add(n);
      _attachPlanTextListener(n);
      return;
    }
    if (_nodes.first.type == _PlanEditorNodeType.image) {
      final n = _PlanEditorNode.text('');
      _nodes.insert(0, n);
      _attachPlanTextListener(n);
    }
    if (_nodes.last.type == _PlanEditorNodeType.image) {
      final n = _PlanEditorNode.text('');
      _nodes.add(n);
      _attachPlanTextListener(n);
    }
  }

  void _ensureTextBetweenImages() {
    for (var i = 0; i < _nodes.length - 1; i++) {
      if (_nodes[i].type == _PlanEditorNodeType.image &&
          _nodes[i + 1].type == _PlanEditorNodeType.image) {
        final n = _PlanEditorNode.text('');
        _nodes.insert(i + 1, n);
        _attachPlanTextListener(n);
        i++;
      }
    }
  }

  Future<void> _removeImageNodeAt(int imgIdx) async {
    if (_removingImage) return;
    if (imgIdx < 0 || imgIdx >= _nodes.length) return;
    if (_nodes[imgIdx].type != _PlanEditorNodeType.image) return;
    final path = _nodes[imgIdx].imagePath!;
    await _deleteImageByPath(path);
    if (!mounted) return;
    _removingImage = true;
    try {
      setState(() {
        _nodes.removeAt(imgIdx);
        _mergeAdjacentTextNodes();
        _ensureBookendsText();
        _ensureTextBetweenImages();
        _mergeAdjacentTextNodes();
        if (_nodes.isEmpty) {
          final n = _PlanEditorNode.text('');
          _nodes.add(n);
          _attachPlanTextListener(n);
        }
        var textIdx = _nodes.indexWhere(
          (n) => n.type == _PlanEditorNodeType.text,
        );
        if (textIdx < 0) {
          final n = _PlanEditorNode.text('');
          _nodes.add(n);
          _attachPlanTextListener(n);
          textIdx = _nodes.length - 1;
        }
        _activeTextNode = textIdx;
        _dirty = true;
      });
    } finally {
      _removingImage = false;
    }
  }

  @override
  void dispose() {
    for (final n in _nodes) {
      n.controller?.dispose();
      n.focusNode?.dispose();
    }
    super.dispose();
  }
}

class _EditorBottomBar extends StatelessWidget {
  const _EditorBottomBar({required this.photoCount, required this.onAddImage});

  final int photoCount;
  final VoidCallback onAddImage;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    return SafeArea(
      top: false,
      child: Container(
        padding: const EdgeInsets.fromLTRB(10, 6, 10, 10),
        decoration: BoxDecoration(
          color: theme.colorScheme.surfaceContainerLow,
          border: Border(
            top: BorderSide(
              color: theme.colorScheme.outlineVariant.withValues(alpha: 0.55),
            ),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                IconButton(
                  tooltip: l.planAddImage,
                  onPressed: onAddImage,
                  icon: const Icon(Icons.photo_library_outlined),
                ),
                Expanded(
                  child: Text(
                    photoCount == 0
                        ? l.planNoImages
                        : l.planImagesOnlySummary(photoCount),
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 0, 10, 0),
              child: Text(
                l.planImageNoCloudHint,
                style: theme.textTheme.labelSmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant.withValues(
                    alpha: 0.88,
                  ),
                  height: 1.35,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

enum _PlanEditorNodeType { text, image }

class _PlanEditorNode {
  _PlanEditorNode.text(String text)
    : type = _PlanEditorNodeType.text,
      imagePath = null,
      controller = TextEditingController(text: text),
      focusNode = FocusNode();
  _PlanEditorNode.image(this.imagePath)
    : type = _PlanEditorNodeType.image,
      controller = null,
      focusNode = null;

  final _PlanEditorNodeType type;
  final String? imagePath;
  final TextEditingController? controller;
  final FocusNode? focusNode;
  bool hasDirtyListener = false;
}

List<_PlanEditorNode> _parseNodes(String raw) {
  final nodes = <_PlanEditorNode>[];
  final lines = raw.split('\n');
  final buf = <String>[];
  void flush() {
    nodes.add(_PlanEditorNode.text(buf.join('\n')));
    buf.clear();
  }

  for (final line in lines) {
    final path = _parseMarkdownImagePath(line);
    if (path != null) {
      flush();
      nodes.add(_PlanEditorNode.image(path));
      nodes.add(_PlanEditorNode.text(''));
    } else {
      buf.add(line);
    }
  }
  flush();
  return nodes;
}

String _composeFromNodes(
  List<_PlanEditorNode> nodes,
  List<TripPlanDayImage> images,
) {
  final existing = images.map((e) => e.localPath).toSet();
  final lines = <String>[];
  for (final n in nodes) {
    if (n.type == _PlanEditorNodeType.text) {
      final t = (n.controller?.text ?? '')
          .replaceAll('\u200B', '')
          .trimRight();
      if (t.isNotEmpty) lines.add(t);
    } else if (n.imagePath != null && existing.contains(n.imagePath)) {
      lines.add('![](${n.imagePath})');
    }
  }
  return lines.join('\n\n').trim();
}

int _imageCount(List<_PlanEditorNode> nodes) =>
    nodes.where((e) => e.type == _PlanEditorNodeType.image).length;
