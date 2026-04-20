import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:travel_budget_app/travel_app.dart';
import 'package:travel_budget_app/core/sync/supabase_sync_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  debugPrint(
    '[sync] define check url='
    '${const String.fromEnvironment('SUPABASE_URL').isNotEmpty} '
    'anonKey=${const String.fromEnvironment('SUPABASE_ANON_KEY').isNotEmpty}',
  );
  if (SupabaseSyncService.isConfigured) {
    await Supabase.initialize(
      url: const String.fromEnvironment('SUPABASE_URL'),
      anonKey: const String.fromEnvironment('SUPABASE_ANON_KEY'),
    );
  }
  runApp(const ProviderScope(child: TravelBudgetApp()));
}
