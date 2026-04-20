import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:travel_budget_app/features/expenses/expense_form_screen.dart';
import 'package:travel_budget_app/features/expenses/expense_list_screen.dart';
import 'package:travel_budget_app/features/import/import_diagnostics_screen.dart';
import 'package:travel_budget_app/features/import/import_diagnostics.dart';
import 'package:travel_budget_app/features/ops/ops_screens.dart';
import 'package:travel_budget_app/features/auth/auth_screen.dart';
import 'package:travel_budget_app/features/profile/profile_screen.dart';
import 'package:travel_budget_app/features/profile/activation_screen.dart';
import 'package:travel_budget_app/features/trips/trip_detail_screen.dart';
import 'package:travel_budget_app/features/trips/trip_form_screen.dart';
import 'package:travel_budget_app/features/trips/trip_list_screen.dart';
import 'package:travel_budget_app/features/trips/trip_members_screen.dart';
import 'package:travel_budget_app/data/repositories/trip_repository.dart';

final rootNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'root');

GoRouter createRouter() {
  return GoRouter(
    navigatorKey: rootNavigatorKey,
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        name: 'home',
        builder: (context, state) => const TripListScreen(),
      ),
      GoRoute(
        path: '/auth',
        name: 'auth',
        builder: (context, state) => const AuthScreen(),
      ),
      GoRoute(
        path: '/profile',
        name: 'profile',
        builder: (context, state) => const ProfileScreen(),
        routes: [
          GoRoute(
            path: 'activation',
            name: 'profileActivation',
            builder: (context, state) => const ActivationScreen(),
          ),
        ],
      ),
      GoRoute(
        path: '/trip/new',
        name: 'tripNew',
        builder: (context, state) => const TripFormScreen(),
      ),
      GoRoute(
        path: '/import/diagnostics',
        name: 'importDiagnostics',
        builder: (context, state) {
          final extra = state.extra as Map<String, dynamic>?;
          final report = extra?['report'] as ImportDiagnosticsResult?;
          final repository = extra?['repository'] as TripRepository?;
          if (report == null || repository == null) {
            return const TripListScreen();
          }
          return ImportDiagnosticsScreen(
            report: report,
            repository: repository,
          );
        },
      ),
      GoRoute(
        path: '/ops/trash',
        name: 'opsTrash',
        builder: (context, state) => const TrashScreen(),
      ),
      GoRoute(
        path: '/ops/audit',
        name: 'opsAudit',
        builder: (context, state) => const AuditScreen(),
      ),
      GoRoute(
        path: '/ops/settings',
        name: 'opsSettings',
        builder: (context, state) => const OpsSettingsScreen(),
      ),
      GoRoute(
        path: '/trip/:tripId',
        name: 'trip',
        builder: (context, state) {
          final id = int.parse(state.pathParameters['tripId']!);
          final focusPersonId = int.tryParse(
            state.uri.queryParameters['personId'] ?? '',
          );
          final initialTab = state.uri.queryParameters['tab'];
          return TripDetailScreen(
            tripId: id,
            focusPersonId: focusPersonId,
            initialTab: initialTab,
          );
        },
        routes: [
          GoRoute(
            path: 'edit',
            name: 'tripEdit',
            builder: (context, state) {
              final id = int.parse(state.pathParameters['tripId']!);
              return TripFormScreen(existingTripId: id);
            },
          ),
          GoRoute(
            path: 'members',
            name: 'tripMembers',
            builder: (context, state) {
              final id = int.parse(state.pathParameters['tripId']!);
              return TripMembersScreen(tripId: id);
            },
          ),
          GoRoute(
            path: 'ledger',
            name: 'tripLedger',
            builder: (context, state) {
              final id = int.parse(state.pathParameters['tripId']!);
              return ExpenseListScreenStateful(tripId: id);
            },
          ),
          GoRoute(
            path: 'expense/new',
            name: 'expenseNew',
            builder: (context, state) {
              final id = int.parse(state.pathParameters['tripId']!);
              return ExpenseFormScreen(tripId: id);
            },
          ),
          GoRoute(
            path: 'expense/:expenseId',
            name: 'expenseEdit',
            builder: (context, state) {
              final id = int.parse(state.pathParameters['tripId']!);
              final eid = int.parse(state.pathParameters['expenseId']!);
              return ExpenseFormScreen(tripId: id, expenseId: eid);
            },
          ),
        ],
      ),
    ],
  );
}
