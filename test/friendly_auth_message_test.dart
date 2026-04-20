import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:travel_budget_app/core/auth/friendly_auth_message.dart';
import 'package:travel_budget_app/l10n/app_localizations.dart';

void main() {
  testWidgets('friendlyAuthMessage maps invalid_credentials', (tester) async {
    late AppLocalizations l;
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        locale: const Locale('en'),
        home: Builder(
          builder: (context) {
            l = AppLocalizations.of(context)!;
            return const SizedBox.shrink();
          },
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(
      friendlyAuthMessage(
        l,
        Exception(
          'AuthApiException(message: Invalid login credentials, statusCode: 400, code: invalid_credentials)',
        ),
      ),
      l.authInvalidCredentials,
    );
  });

  testWidgets('userFacingErrorDetail maps SocketException to network copy', (
    tester,
  ) async {
    late AppLocalizations l;
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        locale: const Locale('en'),
        home: Builder(
          builder: (context) {
            l = AppLocalizations.of(context)!;
            return const SizedBox.shrink();
          },
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(
      userFacingErrorDetail(l, Exception('SocketException: connection refused')),
      l.userFacingNetworkError,
    );
  });

  testWidgets('userFacingErrorDetail truncates very long unknown errors', (
    tester,
  ) async {
    late AppLocalizations l;
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        locale: const Locale('en'),
        home: Builder(
          builder: (context) {
            l = AppLocalizations.of(context)!;
            return const SizedBox.shrink();
          },
        ),
      ),
    );
    await tester.pumpAndSettle();

    final long = 'x' * 200;
    final out = userFacingErrorDetail(l, Exception(long));
    expect(out.length, lessThanOrEqualTo(160));
    expect(out.endsWith('...'), isTrue);
  });
}
