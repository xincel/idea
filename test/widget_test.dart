import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:travel_budget_app/app_providers.dart';
import 'package:travel_budget_app/data/drift/app_database_factory.dart';
import 'package:travel_budget_app/data/drift/database.dart';
import 'package:travel_budget_app/travel_app.dart';

void main() {
  late AppDatabase db;

  setUp(() {
    db = openMemoryDatabase();
  });

  tearDown(() async {
    await db.close();
  });

  testWidgets('App loads home', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          databaseProvider.overrideWithValue(db),
        ],
        child: const TravelBudgetApp(),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('旅行预算'), findsOneWidget);

    // Drain Drift stream / timer cleanup before test binding verifies no pending timers.
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 300));
  });

  testWidgets('smoke: home menu opens', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [databaseProvider.overrideWithValue(db)],
        child: const TravelBudgetApp(),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byType(AppBar), findsOneWidget);
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 300));
  });
}
