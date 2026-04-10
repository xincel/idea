import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

class AuditEntry {
  const AuditEntry({
    required this.atMillis,
    required this.action,
    required this.detail,
  });

  final int atMillis;
  final String action;
  final String detail;

  Map<String, dynamic> toJson() => {
    'atMillis': atMillis,
    'action': action,
    'detail': detail,
  };

  static AuditEntry fromJson(Map<String, dynamic> json) => AuditEntry(
    atMillis: (json['atMillis'] as num?)?.toInt() ?? 0,
    action: (json['action'] as String?) ?? '',
    detail: (json['detail'] as String?) ?? '',
  );
}

class TrashItem {
  const TrashItem({
    required this.id,
    required this.type,
    required this.title,
    required this.deletedAtMillis,
    required this.payloadJson,
  });

  final String id;
  final String type; // trip | expense
  final String title;
  final int deletedAtMillis;
  final String payloadJson;

  Map<String, dynamic> toJson() => {
    'id': id,
    'type': type,
    'title': title,
    'deletedAtMillis': deletedAtMillis,
    'payloadJson': payloadJson,
  };

  static TrashItem fromJson(Map<String, dynamic> json) => TrashItem(
    id: (json['id'] as String?) ?? '',
    type: (json['type'] as String?) ?? '',
    title: (json['title'] as String?) ?? '',
    deletedAtMillis: (json['deletedAtMillis'] as num?)?.toInt() ?? 0,
    payloadJson: (json['payloadJson'] as String?) ?? '{}',
  );
}

class LocalOpsStore {
  static const _kAudit = 'ops_audit_entries_v1';
  static const _kTrash = 'ops_trash_items_v1';
  static const _kUiCounters = 'ops_ui_counters_v1';

  static Future<void> addAudit(String action, String detail) async {
    final prefs = await SharedPreferences.getInstance();
    final list = await loadAudit();
    final next = [
      AuditEntry(
        atMillis: DateTime.now().millisecondsSinceEpoch,
        action: action,
        detail: detail,
      ),
      ...list,
    ].take(300).toList();
    await prefs.setString(
      _kAudit,
      jsonEncode(next.map((e) => e.toJson()).toList()),
    );
  }

  static Future<List<AuditEntry>> loadAudit() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_kAudit);
    if (raw == null || raw.isEmpty) return const [];
    final decoded = jsonDecode(raw);
    if (decoded is! List) return const [];
    return decoded
        .whereType<Map>()
        .map((e) => AuditEntry.fromJson(Map<String, dynamic>.from(e)))
        .toList();
  }

  static Future<List<TrashItem>> loadTrash() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_kTrash);
    if (raw == null || raw.isEmpty) return const [];
    final decoded = jsonDecode(raw);
    if (decoded is! List) return const [];
    final now = DateTime.now().millisecondsSinceEpoch;
    final items = decoded
        .whereType<Map>()
        .map((e) => TrashItem.fromJson(Map<String, dynamic>.from(e)))
        .where(
          (e) =>
              now - e.deletedAtMillis <= const Duration(days: 7).inMilliseconds,
        )
        .toList();
    return items;
  }

  static Future<void> putTrash(TrashItem item) async {
    final prefs = await SharedPreferences.getInstance();
    final list = await loadTrash();
    final next = [item, ...list.where((e) => e.id != item.id)]
      ..sort((a, b) => b.deletedAtMillis.compareTo(a.deletedAtMillis));
    await prefs.setString(
      _kTrash,
      jsonEncode(next.map((e) => e.toJson()).toList()),
    );
  }

  static Future<void> removeTrash(String id) async {
    final prefs = await SharedPreferences.getInstance();
    final list = await loadTrash();
    final next = list.where((e) => e.id != id).toList();
    await prefs.setString(
      _kTrash,
      jsonEncode(next.map((e) => e.toJson()).toList()),
    );
  }

  static Future<Map<String, int>> loadUiCounters() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_kUiCounters);
    if (raw == null || raw.isEmpty) return {};
    final decoded = jsonDecode(raw);
    if (decoded is! Map) return {};
    return {
      for (final e in decoded.entries)
        e.key.toString(): (e.value as num?)?.toInt() ?? 0,
    };
  }

  static Future<void> bumpCounter(String key) async {
    final prefs = await SharedPreferences.getInstance();
    final map = await loadUiCounters();
    map[key] = (map[key] ?? 0) + 1;
    await prefs.setString(_kUiCounters, jsonEncode(map));
  }
}
