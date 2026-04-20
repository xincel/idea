import 'package:travel_budget_app/l10n/app_localizations.dart';

/// Maps common Supabase Auth errors to localized copy.
/// Anything else uses [AppLocalizations.authFailed] with the original text.
String friendlyAuthMessage(AppLocalizations l, Object error) {
  final raw = error.toString();
  final lower = raw.toLowerCase();

  if (lower.contains('invalid_credentials') ||
      lower.contains('invalid login credentials')) {
    return l.authInvalidCredentials;
  }
  if (lower.contains('email_not_confirmed') ||
      lower.contains('email not confirmed')) {
    return l.emailVerifyRequired;
  }
  if (lower.contains('over_email_send_rate_limit') ||
      lower.contains('email rate limit exceeded')) {
    return l.authRateLimitExceeded;
  }
  if (lower.contains('supabase_not_initialized')) {
    return l.authConfigMissingHint;
  }

  return l.authFailed(raw);
}

/// Short text for SnackBars and [AppLocalizations.errorCenterText] placeholders.
/// Avoids dumping full exception strings when we can classify the failure.
String userFacingErrorDetail(AppLocalizations l, Object error) {
  final raw = error.toString();
  final lower = raw.toLowerCase();

  if (lower.contains('invalid_credentials') ||
      lower.contains('invalid login credentials')) {
    return l.authInvalidCredentials;
  }
  if (lower.contains('email_not_confirmed') ||
      lower.contains('email not confirmed')) {
    return l.emailVerifyRequired;
  }
  if (lower.contains('over_email_send_rate_limit') ||
      lower.contains('email rate limit exceeded')) {
    return l.authRateLimitExceeded;
  }
  if (lower.contains('supabase_not_initialized')) {
    return l.authConfigMissingHint;
  }
  if (lower.contains('socketexception') ||
      lower.contains('failed host lookup') ||
      lower.contains('connection refused') ||
      lower.contains('connection reset') ||
      lower.contains('connection timed out') ||
      lower.contains('network is unreachable') ||
      lower.contains('clientexception')) {
    return l.userFacingNetworkError;
  }

  if (raw.length > 160) {
    return '${raw.substring(0, 157)}...';
  }
  return raw;
}
