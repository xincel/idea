import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:travel_budget_app/app_providers.dart';
import 'package:travel_budget_app/core/auth/friendly_auth_message.dart';
import 'package:travel_budget_app/core/person_palette.dart';
import 'package:travel_budget_app/l10n/app_localizations.dart';
import 'package:travel_budget_app/widgets/page_shell.dart';
import 'package:travel_budget_app/widgets/line_bottom_action.dart';
import 'package:travel_budget_app/widgets/travel_line_icons.dart';

Color _contrastTextColorForArgb(int colorArgb) {
  // Use relative luminance to choose black/white text for readability.
  final c = Color(colorArgb);
  // c.r/c.g/c.b are in 0..1 range; convert to 0..255 for the luminance formula.
  final r = (c.r * 255.0).round();
  final g = (c.g * 255.0).round();
  final b = (c.b * 255.0).round();
  final luminance = (0.2126 * r + 0.7152 * g + 0.0722 * b) / 255.0;
  return luminance > 0.55 ? Colors.black : Colors.white;
}

class TripMembersScreen extends ConsumerWidget {
  const TripMembersScreen({super.key, required this.tripId});

  final int tripId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(personsStreamProvider(tripId));
    final l = AppLocalizations.of(context)!;

    return PageShell(
      child: Scaffold(
        appBar: AppBar(title: Text(l.tripMembersTitle)),
        body: async.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, _) => Center(
                child: Text(l.errorCenterText(userFacingErrorDetail(l, e))),
              ),
          data: (persons) {
            return ListView.builder(
              padding: const EdgeInsets.fromLTRB(12, 8, 12, 24),
              itemCount: persons.length,
              itemBuilder: (context, i) {
                final p = persons[i];
                final personColor = Color(p.colorArgb);
                final labelColor = _contrastTextColorForArgb(p.colorArgb);
                return Card(
                  margin: const EdgeInsets.only(bottom: 6),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: personColor,
                      child: Text(
                        p.name.isEmpty ? '?' : p.name[0],
                        style: TextStyle(
                          color: labelColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    title: Text(
                      p.name,
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        color: Theme.of(context).colorScheme.onSurface,
                      ),
                    ),
                    trailing: IconButton(
                      icon: Icon(
                        Icons.delete_outline,
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                      onPressed: () async {
                        final repo = ref.read(tripRepositoryProvider);
                        if (!await repo.canRemovePerson(tripId, p.id)) {
                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  l.cannotRemoveMemberReferencedContent,
                                ),
                              ),
                            );
                          }
                          return;
                        }
                        if (persons.length <= 1) {
                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  l.tripMustKeepAtLeastOneMemberError,
                                ),
                              ),
                            );
                          }
                          return;
                        }
                        if (!context.mounted) return;
                        final ok = await showDialog<bool>(
                          context: context,
                          builder: (c) => AlertDialog(
                            title: Text(l.removeMemberDialogTitle),
                            content: Text(l.confirmRemoveMemberContent(p.name)),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(c, false),
                                child: Text(l.cancelButton),
                              ),
                              FilledButton(
                                onPressed: () => Navigator.pop(c, true),
                                child: Text(l.removeMemberButtonLabel),
                              ),
                            ],
                          ),
                        );
                        if (ok == true && context.mounted) {
                          await repo.deletePerson(p.id);
                        }
                      },
                    ),
                  ),
                );
              },
            );
          },
        ),
        bottomNavigationBar: LineBottomAction(
          onPressed: () => _addDialog(context, ref),
          icon: PersonAddLineIcon(
            size: 22,
            color: Theme.of(context).colorScheme.onSurface,
          ),
          label: l.addMemberBottomNavLabel,
        ),
      ),
    );
  }

  Future<void> _addDialog(BuildContext context, WidgetRef ref) async {
    final l = AppLocalizations.of(context)!;
    var value = '';
    final name = await showDialog<String?>(
      context: context,
      builder: (c) => StatefulBuilder(
        builder: (c, setState) => AlertDialog(
          title: Text(l.addMemberDialogTitle),
          content: TextField(
            autofocus: true,
            decoration: InputDecoration(
              labelText: l.memberNameFieldLabel,
              hintText: l.memberNameFieldHint,
            ),
            textInputAction: TextInputAction.done,
            onChanged: (v) => setState(() => value = v),
            onSubmitted: (_) => Navigator.pop(c, value),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(c),
              child: Text(l.cancelButton),
            ),
            FilledButton(
              onPressed: value.trim().isEmpty
                  ? null
                  : () => Navigator.pop(c, value),
              child: Text(l.addMemberDialogAddButtonLabel),
            ),
          ],
        ),
      ),
    );
    final trimmed = name?.trim() ?? '';
    if (trimmed.isEmpty || !context.mounted) return;
    try {
      final repo = ref.read(tripRepositoryProvider);
      final count = (await repo.personsOnce(tripId)).length;
      await repo.addPerson(
        tripId: tripId,
        name: trimmed,
        colorArgb: colorForPersonIndex(count),
      );
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l.addMemberFailedSnack(userFacingErrorDetail(l, e))),
          ),
        );
      }
    }
  }
}
