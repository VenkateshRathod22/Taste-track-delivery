import 'dart:io';

import '../../../core/network/api_client.dart';
import '../models/support_ticket.dart';

/// `/api/support/*` for riders: categories, tickets, replies, close / reopen.
/// Photos go through the private upload (`support-attachments`).
class SupportRepository {
  SupportRepository({ApiClient? api}) : _api = api ?? ApiClient();

  final ApiClient _api;

  SupportTicket _ticket(Map<String, dynamic> response) =>
      SupportTicket.fromJson(
          Map<String, dynamic>.from(response['data'] as Map));

  Future<List<SupportCategory>> categories() async =>
      ((await _api.get('/api/support/categories'))['data'] as List? ?? const [])
          .whereType<Map>()
          .map((c) => SupportCategory.fromJson(Map<String, dynamic>.from(c)))
          .toList(growable: false);

  Future<SupportTicketPage> tickets({int page = 1}) async =>
      SupportTicketPage.fromJson(
          await _api.get('/api/support/tickets', query: {'page': '$page'}),
          page: page);

  Future<int> unreadCount() async =>
      (((await _api.get('/api/support/tickets/unread-count'))['data']
              as Map?)?['count'] as num?)
          ?.toInt() ??
      0;

  Future<SupportTicket> ticket(int id) async =>
      _ticket(await _api.get('/api/support/tickets/$id'));

  Future<SupportTicket> open({
    required String category,
    required String message,
    int? orderId,
    int? parcelId,
    List<String> attachments = const [],
  }) async =>
      _ticket(await _api.post('/api/support/tickets', body: {
        'category': category,
        'message': message,
        if (orderId != null) 'order_id': orderId,
        if (parcelId != null) 'parcel_request_id': parcelId,
        if (attachments.isNotEmpty) 'attachments': attachments,
      }));

  Future<SupportTicket> reply(int id, String body,
          {List<String> attachments = const []}) async =>
      _ticket(await _api.post('/api/support/tickets/$id/messages', body: {
        'body': body,
        if (attachments.isNotEmpty) 'attachments': attachments,
      }));

  Future<SupportTicket> close(int id) async =>
      _ticket(await _api.post('/api/support/tickets/$id/close'));

  Future<SupportTicket> reopen(int id) async =>
      _ticket(await _api.post('/api/support/tickets/$id/reopen'));

  /// Uploads a photo privately; the returned (signed) URL is accepted back.
  Future<String> uploadPhoto(File file) =>
      _api.upload(file, folder: 'support-attachments');
}
