enum MessageType { text, fee }

class ChatMessageEntity {
  final String id;
  final String content;
  final bool isFromDoctor;
  final MessageType type;
  final DateTime timestamp;
  final double? feeAmount;
  final String? feeCurrency;

  const ChatMessageEntity({
    required this.id,
    required this.content,
    required this.isFromDoctor,
    required this.type,
    required this.timestamp,
    this.feeAmount,
    this.feeCurrency,
  });
}
