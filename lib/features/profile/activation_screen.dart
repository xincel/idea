import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:travel_budget_app/app_providers.dart';
import 'package:travel_budget_app/core/auth/auth_service.dart';
import 'package:travel_budget_app/core/vip/vip_service.dart';
import 'package:travel_budget_app/l10n/app_localizations.dart';
import 'package:travel_budget_app/widgets/page_shell.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

String _localeTagForUi(BuildContext context) {
  final locale = Localizations.localeOf(context);
  if (locale.languageCode == 'zh') {
    if (locale.scriptCode == 'Hant') return 'zh_Hant';
    return 'zh_Hans';
  }
  if (locale.languageCode == 'ja') return 'ja';
  return 'en';
}

class ActivationScreen extends ConsumerStatefulWidget {
  const ActivationScreen({super.key});

  @override
  ConsumerState<ActivationScreen> createState() => _ActivationScreenState();
}

class _ActivationScreenState extends ConsumerState<ActivationScreen> {
  final _codeCtrl = TextEditingController();
  bool _loading = false;
  String? _helpBody;
  bool _helpLoading = true;

  @override
  void dispose() {
    _codeCtrl.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _loadHelp());
  }

  Future<void> _loadHelp() async {
    final l = AppLocalizations.of(context)!;
    if (!AuthService.isConfigured) {
      setState(() {
        _helpBody = null;
        _helpLoading = false;
      });
      return;
    }
    setState(() => _helpLoading = true);
    try {
      final tag = _localeTagForUi(context);
      final body = await VipService(
        Supabase.instance.client,
      ).fetchActivationHelpBody(tag);
      if (mounted) {
        setState(() {
          _helpBody = body ?? l.activationHelpFallback;
          _helpLoading = false;
        });
      }
    } catch (_) {
      if (mounted) {
        setState(() {
          _helpBody = l.activationHelpFallback;
          _helpLoading = false;
        });
      }
    }
  }

  String _mapRedeemError(AppLocalizations l, Object e) {
    final s = e.toString();
    if (s.contains('activation_code_not_found')) return l.activationErrorNotFound;
    if (s.contains('activation_code_already_used')) {
      return l.activationErrorUsed;
    }
    if (s.contains('activation_code_expired')) return l.activationErrorExpired;
    if (s.contains('activation_code_empty')) return l.activationCodeEmpty;
    return l.errorCenterText(s);
  }

  Future<void> _redeem() async {
    final l = AppLocalizations.of(context)!;
    final code = _codeCtrl.text.trim();
    if (code.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l.activationCodeEmpty)));
      return;
    }
    setState(() => _loading = true);
    try {
      await VipService(Supabase.instance.client).redeemActivationCode(code);
      ref.invalidate(vipActiveProvider);
      ref.invalidate(vipUntilProvider);
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(l.activationRedeemSuccess)));
        context.pop();
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(_mapRedeemError(l, e))),
        );
      }
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return PageShell(
      child: Scaffold(
        appBar: AppBar(title: Text(l.activationPageTitle)),
        body: RefreshIndicator(
          onRefresh: _loadHelp,
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
            physics: const AlwaysScrollableScrollPhysics(),
            children: [
              if (!AuthService.isConfigured)
                Text(l.authConfigMissingHint)
              else ...[
                if (_helpLoading)
                  const Padding(
                    padding: EdgeInsets.all(24),
                    child: Center(child: CircularProgressIndicator()),
                  )
                else
                  Text(
                    _helpBody ?? l.activationHelpFallback,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                const SizedBox(height: 24),
                TextField(
                  controller: _codeCtrl,
                  textCapitalization: TextCapitalization.characters,
                  decoration: InputDecoration(
                    labelText: l.activationCodeLabel,
                    border: const OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 16),
                FilledButton(
                  onPressed: _loading ? null : _redeem,
                  child: _loading
                      ? const SizedBox(
                          width: 22,
                          height: 22,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : Text(l.activationRedeemButton),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
