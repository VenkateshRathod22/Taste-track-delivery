/// The rider ↔ customer conversation for one order
/// (`ChatConversationResource`).
class RiderChat {
  const RiderChat({
    required this.id,
    this.orderNumber,
    this.counterpartName,
    this.messages = const [],
  });

  final int id;
  final String? orderNumber;
  final String? counterpartName;
  final List<RiderChatMessage> messages;

  factory RiderChat.fromJson(Map<String, dynamic> json) {
    final counterpart =
        Map<String, dynamic>.from(json['counterpart'] as Map? ?? const {});
    return RiderChat(
      id: (json['id'] as num).toInt(),
      orderNumber: json['order_number'] as String?,
      counterpartName: counterpart['name'] as String?,
      messages: (json['messages'] as List? ?? const [])
          .map((e) =>
              RiderChatMessage.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList(growable: false),
    );
  }
}

class RiderChatMessage {
  const RiderChatMessage({
    required this.id,
    required this.body,
    required this.mine,
    this.createdAt,
    this.pending = false,
  });

  final int id;
  final String body;
  final bool mine;
  final DateTime? createdAt;

  /// Sent from this device and not yet confirmed by the server.
  final bool pending;

  factory RiderChatMessage.fromJson(Map<String, dynamic> json) =>
      RiderChatMessage(
        id: (json['id'] as num).toInt(),
        body: json['body'] as String? ?? '',
        mine: json['mine'] as bool? ?? false,
        createdAt:
            DateTime.tryParse(json['created_at'] as String? ?? '')?.toLocal(),
      );
}
