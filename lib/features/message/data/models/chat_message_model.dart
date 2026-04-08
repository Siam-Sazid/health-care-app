import '../../domain/entities/chat_message_entity.dart';

class ChatMessageModel extends ChatMessageEntity {
  const ChatMessageModel({
    required super.id,
    required super.content,
    required super.isFromDoctor,
    required super.type,
    required super.timestamp,
    super.feeAmount,
    super.feeCurrency,
  });
}
