import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:travel_budget_app/app_providers.dart';
import 'package:travel_budget_app/core/auth/auth_service.dart';
import 'package:travel_budget_app/core/auth/friendly_auth_message.dart';
import 'package:travel_budget_app/core/auth/auth_session_signal.dart';
import 'package:travel_budget_app/core/sync/sync_prefs.dart';
import 'package:travel_budget_app/data/drift/app_database_factory.dart';
import 'package:travel_budget_app/widgets/logout_flow.dart';
import 'package:travel_budget_app/core/vip/vip_service.dart';
import 'package:travel_budget_app/l10n/app_localizations.dart';
import 'package:travel_budget_app/widgets/page_shell.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ProfileScreen extends ConsumerStatefulWidget {
  const ProfileScreen({super.key});

  @override
  ConsumerState<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends ConsumerState<ProfileScreen> {
  final _nameCtrl = TextEditingController();
  bool _loadingName = false;

  @override
  void dispose() {
    _nameCtrl.dispose();
    super.dispose();
  }

  Future<void> _loadDisplayName() async {
    if (!AuthService.isConfigured) return;
    if (Supabase.instance.client.auth.currentUser == null) return;
    try {
      final n = await VipService(Supabase.instance.client).fetchDisplayName();
      if (mounted) _nameCtrl.text = n ?? '';
    } catch (_) {
      // Keep previous text; rely on a later auth emission to retry.
    }
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final s = ref.read(authStateProvider);
      if (s.valueOrNull?.session?.user.id != null) {
        _loadDisplayName();
      }
    });
  }

  Future<void> _saveDisplayName() async {
    final l = AppLocalizations.of(context)!;
    if (!AuthService.isConfigured) return;
    setState(() => _loadingName = true);
    try {
      await VipService(
        Supabase.instance.client,
      ).updateDisplayName(_nameCtrl.text);
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(l.profileDisplayNameSaved)));
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(friendlyAuthMessage(l, e))),
        );
      }
    } finally {
      if (mounted) setState(() => _loadingName = false);
    }
  }

  Future<void> _logout() async {
    final l = AppLocalizations.of(context)!;
    final choice = await showLogoutConfirmDialog(context, l);
    if (choice == null || !choice.confirmed) return;

    final userId = ref.read(authServiceProvider).currentUser?.id;
    AuthSessionSignal.markExplicitLogout();
    try {
      await ref.read(authServiceProvider).signOut();
      if (choice.deleteLocalData && userId != null) {
        await deleteLocalAppDatabaseFile(userId);
        await SyncPrefs.clearForUser(userId);
      }
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l.loggedOutToast)));
      context.go('/');
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(
        SnackBar(content: Text(l.logoutFailed(userFacingErrorDetail(l, e)))),
      );
    }
  }

  Future<void> _changePasswordDialog() async {
    final l = AppLocalizations.of(context)!;
    final p1 = TextEditingController();
    final p2 = TextEditingController();
    final ok = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: Text(l.profileChangePasswordTitle),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: p1,
              obscureText: true,
              decoration: InputDecoration(labelText: l.profileNewPasswordLabel),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: p2,
              obscureText: true,
              decoration: InputDecoration(
                labelText: l.profileConfirmPasswordLabel,
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(c, false),
            child: Text(l.cancelButton),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(c, true),
            child: Text(MaterialLocalizations.of(c).okButtonLabel),
          ),
        ],
      ),
    );
    if (ok != true || !mounted) return;
    if (p1.text.length < 6 || p1.text != p2.text) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            p1.text != p2.text
                ? l.profilePasswordMismatch
                : l.authPasswordLabel,
          ),
        ),
      );
      return;
    }
    try {
      await ref.read(authServiceProvider).updatePassword(p1.text);
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(l.profilePasswordUpdated)));
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(friendlyAuthMessage(l, e))),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    // Rebuild when Supabase session is restored / user signs in or out.
    final authAsync = ref.watch(authStateProvider);
    ref.listen<AsyncValue<AuthState?>>(authStateProvider, (prev, next) {
      if (!AuthService.isConfigured) return;
      if (next.isLoading) return;
      final uid = next.valueOrNull?.session?.user.id;
      if (uid == null) {
        if (mounted) _nameCtrl.text = '';
        return;
      }
      final prevUid = prev?.valueOrNull?.session?.user.id;
      final sessionJustReady = prev?.isLoading == true;
      if (prevUid != uid || sessionJustReady) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) _loadDisplayName();
        });
      }
    });
    final auth = ref.watch(authServiceProvider);
    final vipUntilAsync = ref.watch(vipUntilProvider);
    // Use latest session for email / signed-in UI when stream has caught up.
    final sessionUser = authAsync.valueOrNull?.session?.user;
    final isSignedIn = sessionUser != null;
    final email = sessionUser?.email ?? auth.currentUser?.email ?? '';
    final emailVerified = sessionUser?.emailConfirmedAt != null;

    return PageShell(
      child: Scaffold(
        appBar: AppBar(title: Text(l.profilePageTitle)),
        body: ListView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
          children: [
            if (!AuthService.isConfigured)
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Text(l.authConfigMissingHint),
                ),
              )
            else if (!isSignedIn)
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(l.loginRequired),
                      const SizedBox(height: 12),
                      FilledButton(
                        onPressed: () => context.push('/auth'),
                        child: Text(l.loginRegisterMenuItem),
                      ),
                    ],
                  ),
                ),
              )
            else ...[
              Text(
                l.profileSectionAccount,
                style: theme.textTheme.titleSmall?.copyWith(
                  color: theme.colorScheme.primary,
                ),
              ),
              const SizedBox(height: 8),
              ListTile(
                title: Text(l.profileEmailLabel),
                subtitle: Text(email),
                trailing: Text(
                  emailVerified
                      ? l.profileEmailVerifiedLabel
                      : l.profileEmailUnverifiedLabel,
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: emailVerified
                        ? theme.colorScheme.primary
                        : theme.colorScheme.error,
                  ),
                ),
              ),
              TextField(
                controller: _nameCtrl,
                decoration: InputDecoration(
                  labelText: l.profileDisplayNameLabel,
                  border: const OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 8),
              Align(
                alignment: Alignment.centerRight,
                child: FilledButton.tonal(
                  onPressed: _loadingName ? null : _saveDisplayName,
                  child: _loadingName
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : Text(l.profileSaveDisplayName),
                ),
              ),
              ListTile(
                title: Text(l.profileChangePasswordTile),
                trailing: const Icon(Icons.chevron_right),
                onTap: _changePasswordDialog,
              ),
              const SizedBox(height: 20),
              Card(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(14, 14, 14, 14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(
                            Icons.cloud_outlined,
                            size: 22,
                            color: theme.colorScheme.primary,
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              l.profileCloudFeaturesTitle,
                              style: theme.textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Text(
                        l.profileCloudFeaturesBody,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                          height: 1.55,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const Divider(height: 32),
              Text(
                l.profileSectionVip,
                style: theme.textTheme.titleSmall?.copyWith(
                  color: theme.colorScheme.primary,
                ),
              ),
              const SizedBox(height: 8),
              vipUntilAsync.when(
                loading: () => const ListTile(
                  title: LinearProgressIndicator(),
                ),
                error: (e, _) => ListTile(
                  title: Text(l.errorCenterText(userFacingErrorDetail(l, e))),
                ),
                data: (until) {
                  final now = DateTime.now().toUtc();
                  final u = until;
                  final active = u != null && u.isAfter(now);
                  final loc = Localizations.localeOf(context).toString();
                  final df = DateFormat.yMMMd(loc).add_Hm();
                  return ListTile(
                    title: Text(
                      active
                          ? l.profileVipActiveUntil(df.format(u.toLocal()))
                          : l.profileVipInactive,
                    ),
                  );
                },
              ),
              ListTile(
                leading: const Icon(Icons.verified_user_outlined),
                title: Text(l.profileActivationTile),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => context.push('/profile/activation'),
              ),
              const SizedBox(height: 8),
              ListTile(
                leading: Icon(
                  Icons.logout,
                  color: theme.colorScheme.error,
                ),
                title: Text(
                  l.logoutMenuItem,
                  style: TextStyle(color: theme.colorScheme.error),
                ),
                onTap: _logout,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
