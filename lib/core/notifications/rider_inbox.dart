import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../features/support/data/support_repository.dart';

/// Which part of the app an inbox notice belongs to (and which badge it
/// lights up).
enum InboxArea { payouts, cash, documents, support, account }

/// One notice the rider was sent (payout, cash settlement, document review,
/// support reply, account change).
class InboxItem {
  InboxItem({
    required this.id,
    required this.type,
    required this.at,
    required this.area,
    this.title,
    this.body,
    this.read = false,
    this.data = const {},
  });

  final String id;
  final String type;
  final DateTime at;
  final InboxArea area;
  final String? title;
  final String? body;
  bool read;

  /// The push data (strings), for routing a tap.
  final Map<String, String> data;

  int? get ticketId => int.tryParse(data['ticket_id'] ?? '');

  Map<String, dynamic> toJson() => {
        'id': id,
        'type': type,
        'at': at.toUtc().toIso8601String(),
        'area': area.name,
        if (title != null) 'title': title,
        if (body != null) 'body': body,
        'read': read,
        'data': data,
      };

  static InboxItem? fromJson(Object? json) {
    if (json is! Map) return null;
    final at = DateTime.tryParse(json['at']?.toString() ?? '');
    final area =
        InboxArea.values.firstWhereOrNull((a) => a.name == json['area']);
    final id = json['id']?.toString();
    final type = json['type']?.toString();
    if (at == null || area == null || id == null || type == null) return null;
    final data = json['data'];
    return InboxItem(
      id: id,
      type: type,
      at: at,
      area: area,
      title: json['title']?.toString(),
      body: json['body']?.toString(),
      read: json['read'] == true,
      data: data is Map
          ? data.map((k, v) => MapEntry(k.toString(), v.toString()))
          : const {},
    );
  }
}

/// The rider's notices, kept on the phone.
///
/// Rider notices are push-only on the server (no rows in
/// `/api/notifications`), so the app keeps its own short list: every
/// payout / cash / document / support / account push is recorded — by the
/// foreground handler, or by the background isolate when the app is closed —
/// and drives the unread hints (Profile → Notifications, the Help dot, the
/// Earnings / Profile tab dots). Support replies also use the server's
/// unread ticket count, which is the source of truth for that badge.
class RiderInbox extends GetxService {
  RiderInbox({SupportRepository? support}) : _support = support;

  final SupportRepository? _support;

  static const _key = 'rider.inbox.v1';
  static const maxItems = 60;

  final items = <InboxItem>[].obs;

  /// Unread support replies according to the server.
  final supportUnread = 0.obs;

  static RiderInbox? get maybe =>
      Get.isRegistered<RiderInbox>() ? Get.find<RiderInbox>() : null;

  /// The area a push belongs to, or null when it isn't an inbox notice
  /// (job offers, chat, …).
  static InboxArea? areaFor(String? type, String? action) {
    final t = type ?? '';
    if (t.startsWith('rider_payout')) return InboxArea.payouts;
    if (t == 'rider_cash_settled') return InboxArea.cash;
    if (t.startsWith('rider_document')) return InboxArea.documents;
    if (t.startsWith('support_ticket')) return InboxArea.support;
    if (t == 'rider_status_changed' || t.startsWith('account_deletion')) {
      return InboxArea.account;
    }
    if (t == 'rider_profile_changed') return InboxArea.account;
    return switch (action) {
      'earnings' => InboxArea.payouts,
      'cash' => InboxArea.cash,
      'documents' => InboxArea.documents,
      'ticket' => InboxArea.support,
      'account' => InboxArea.account,
      _ => null,
    };
  }

  /// Records a push in the stored list (any isolate). Returns the item, or
  /// null when the push isn't an inbox notice.
  static Future<InboxItem?> recordPush(Map<String, dynamic> data,
      {String? title,
      String? body,
      SharedPreferences? prefs,
      DateTime? now}) async {
    final strings = data.map((k, v) => MapEntry(k, v?.toString() ?? ''));
    final type = strings['type'] ?? strings['kind'];
    final area = areaFor(type, strings['target_action']);
    if (area == null || type == null) return null;
    final at = now ?? DateTime.now();
    final item = InboxItem(
      id: strings['notification_id']?.isNotEmpty == true
          ? strings['notification_id']!
          : '${at.microsecondsSinceEpoch}-${type.hashCode & 0xffff}',
      type: type,
      at: at,
      area: area,
      title: title,
      body: body,
      data: strings,
    );
    try {
      final p = prefs ?? await SharedPreferences.getInstance();
      await p.reload();
      final list = _decode(p.getString(_key));
      if (list.any((i) => i.id == item.id)) return null;
      list.insert(0, item);
      await p.setString(_key, _encode(list.take(maxItems).toList()));
    } catch (error) {
      debugPrint('inbox record: $error');
    }
    return item;
  }

  /// Re-reads the stored list (after the background isolate wrote to it).
  Future<void> load({SharedPreferences? prefs}) async {
    try {
      final p = prefs ?? await SharedPreferences.getInstance();
      await p.reload();
      items.assignAll(_decode(p.getString(_key)));
    } catch (_) {}
  }

  /// Records a foreground push and shows it straight away.
  Future<void> record(Map<String, dynamic> data,
      {String? title, String? body}) async {
    final item = await recordPush(data, title: title, body: body);
    if (item == null) return;
    await load();
    if (item.area == InboxArea.support) unawaited(refreshSupportUnread());
  }

  int unread(InboxArea area) =>
      items.where((i) => !i.read && i.area == area).length;

  int get unreadTotal => items.where((i) => !i.read).length;

  /// Support badge: the server's count when known, else unread notices.
  int get supportBadge => supportUnread.value > 0
      ? supportUnread.value
      : unread(InboxArea.support);

  /// The rider opened that area's screen: its notices count as read.
  Future<void> markAreaRead(InboxArea area) =>
      _update((i) => i.area == area && !i.read);

  Future<void> markRead(String id) => _update((i) => i.id == id && !i.read);

  Future<void> markAllRead() => _update((i) => !i.read);

  Future<void> clear() async {
    items.clear();
    supportUnread.value = 0;
    try {
      final p = await SharedPreferences.getInstance();
      await p.remove(_key);
    } catch (_) {}
  }

  Future<void> refreshSupportUnread() async {
    try {
      supportUnread.value =
          await (_support ?? SupportRepository()).unreadCount();
    } catch (_) {
      // Keep the last count.
    }
  }

  Future<void> _update(bool Function(InboxItem item) test) async {
    var changed = false;
    for (final item in items) {
      if (test(item)) {
        item.read = true;
        changed = true;
      }
    }
    if (!changed) return;
    items.refresh();
    try {
      final p = await SharedPreferences.getInstance();
      await p.reload();
      // Merge with anything the background isolate added meanwhile.
      final stored = _decode(p.getString(_key));
      final readIds = {
        for (final i in items)
          if (i.read) i.id
      };
      for (final i in stored) {
        if (readIds.contains(i.id)) i.read = true;
      }
      await p.setString(_key, _encode(stored));
      items.assignAll(stored);
    } catch (_) {}
  }

  static List<InboxItem> _decode(String? raw) {
    if (raw == null || raw.isEmpty) return [];
    try {
      final decoded = jsonDecode(raw);
      if (decoded is! List) return [];
      return decoded.map(InboxItem.fromJson).whereType<InboxItem>().toList();
    } catch (_) {
      return [];
    }
  }

  static String _encode(List<InboxItem> items) =>
      jsonEncode(items.map((i) => i.toJson()).toList());
}
