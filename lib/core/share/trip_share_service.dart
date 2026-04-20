import 'dart:math';

import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:travel_budget_app/core/sync/sync_prefs.dart';
import 'package:travel_budget_app/core/vip/vip_service.dart';
import 'package:travel_budget_app/data/drift/database.dart';
import 'package:travel_budget_app/data/repositories/trip_repository.dart';

class TripShareErrorCode {
  static const loginRequired = 'trip_share.login_required';
  static const inviteNotFound = 'trip_share.invite_not_found';
  static const invalidInviteData = 'trip_share.invalid_invite_data';
  static const vipRequired = 'trip_share.vip_required';
  static const inviteAlreadyUsed = 'trip_share.invite_already_used';
  static const inviteExpired = 'trip_share.invite_expired';
  static const alreadyMember = 'trip_share.already_member';
}

class TripShareService {
  TripShareService(this._tripRepository);

  final TripRepository _tripRepository;

  SupabaseClient get _client => Supabase.instance.client;

  static const _alphabet = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';

  String _randomCode([int length = 8]) {
    final r = Random.secure();
    return List.generate(length, (_) => _alphabet[r.nextInt(_alphabet.length)])
        .join();
  }

  Future<String> createInviteCodeForTrip(Trip trip) async {
    final user = _client.auth.currentUser;
    if (user == null) {
      throw StateError(TripShareErrorCode.loginRequired);
    }
    if (!await VipService(_client).isVipActive()) {
      throw StateError(TripShareErrorCode.vipRequired);
    }
    final syncId = await _tripRepository.ensureTripSyncId(trip.id);
    final code = _randomCode();
    await _client.from('trip_invites').insert({
      'invite_code': code,
      'trip_sync_id': syncId,
      'inviter_user_id': user.id,
      'expires_at': DateTime.now().add(const Duration(days: 7)).toUtc().toIso8601String(),
    });
    return code;
  }

  Future<void> acceptInviteCode(String code) async {
    final user = _client.auth.currentUser;
    if (user == null) {
      throw StateError(TripShareErrorCode.loginRequired);
    }
    if (!await VipService(_client).isVipActive()) {
      throw StateError(TripShareErrorCode.vipRequired);
    }
    try {
      final raw = await _client.rpc<dynamic>(
        'accept_trip_invite',
        params: {'p_code': code.trim()},
      );
      final tripSyncId = raw?.toString().trim();
      if (tripSyncId == null || tripSyncId.isEmpty) {
        throw StateError(TripShareErrorCode.invalidInviteData);
      }
      await SyncPrefs.addPendingJoinedTripSyncId(user.id, tripSyncId);
    } on PostgrestException catch (e) {
      throw StateError(_tripShareCodeFromPostgrest(e));
    }
  }

  /// Maps Postgres `raise exception 'trip_share.*'` (and PostgREST wrapper text) to [TripShareErrorCode].
  static String _tripShareCodeFromPostgrest(PostgrestException e) {
    final blob = [
      e.message,
      if (e.details != null) e.details.toString(),
      if (e.hint != null) e.hint.toString(),
    ].join(' ');
    if (blob.contains(TripShareErrorCode.alreadyMember)) {
      return TripShareErrorCode.alreadyMember;
    }
    if (blob.contains(TripShareErrorCode.inviteAlreadyUsed)) {
      return TripShareErrorCode.inviteAlreadyUsed;
    }
    if (blob.contains(TripShareErrorCode.inviteExpired)) {
      return TripShareErrorCode.inviteExpired;
    }
    if (blob.contains(TripShareErrorCode.inviteNotFound)) {
      return TripShareErrorCode.inviteNotFound;
    }
    return TripShareErrorCode.invalidInviteData;
  }
}

