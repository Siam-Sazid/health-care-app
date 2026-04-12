import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../features/patient/doctor_detail/domain/entities/doctor_entity.dart';
import '../../data/models/chat_message_model.dart';
import '../../domain/entities/chat_message_entity.dart';

class MessageController extends GetxController {
  late DoctorEntity doctor;

  final messages = <ChatMessageEntity>[].obs;
  final textController = TextEditingController();
  final scrollController = ScrollController();
  final isOnline = true.obs;

  @override
  void onInit() {
    super.onInit();
    if (Get.arguments is DoctorEntity) {
      doctor = Get.arguments as DoctorEntity;
    } else {
      doctor = const DoctorEntity(
        id: '',
        name: 'Patient',
        specialty: 'Consultation',
        rating: 0,
        reviewCount: 0,
        price: 0,
        imagePath: '',
        experienceYears: 0,
        patientsCount: '',
        workingTime: '',
        biography: '',
      );
    }
    _loadMockMessages();
  }

  void _loadMockMessages() {
    final now = DateTime.now();
    messages.assignAll([
      ChatMessageModel(
        id: '1',
        content:
            "Hello! I'm Dr. ${doctor.name.replaceFirst('Dr. ', '')}. How can I help you today?",
        isFromDoctor: true,
        type: MessageType.text,
        timestamp: now.subtract(const Duration(minutes: 10)),
      ),
      ChatMessageModel(
        id: '2',
        content: 'ok',
        isFromDoctor: false,
        type: MessageType.text,
        timestamp: now.subtract(const Duration(minutes: 9)),
      ),
      ChatMessageModel(
        id: '3',
        content:
            'I understand your concern. Let me help you with that. Would you like to schedule a video consultation?',
        isFromDoctor: true,
        type: MessageType.text,
        timestamp: now.subtract(const Duration(minutes: 8)),
      ),
      ChatMessageModel(
        id: '4',
        content: 'consultation fee ?',
        isFromDoctor: false,
        type: MessageType.text,
        timestamp: now.subtract(const Duration(minutes: 7)),
      ),
      ChatMessageModel(
        id: '5',
        content:
            'I understand your concern. Let me help you with that. Would you like to schedule a video consultation?',
        isFromDoctor: true,
        type: MessageType.text,
        timestamp: now.subtract(const Duration(minutes: 6)),
      ),
      ChatMessageModel(
        id: '6',
        content:
            "I've set the consultation fee at 12 XAF for a 30-minute video consultation. This includes follow-up messages for 24 hours.",
        isFromDoctor: true,
        type: MessageType.text,
        timestamp: now.subtract(const Duration(minutes: 5)),
      ),
      ChatMessageModel(
        id: '7',
        content: '',
        isFromDoctor: true,
        type: MessageType.fee,
        timestamp: now.subtract(const Duration(minutes: 5)),
        feeAmount: 12,
        feeCurrency: 'XAF',
      ),
    ]);
  }

  void sendMessage() {
    final text = textController.text.trim();
    if (text.isEmpty) return;
    messages.add(ChatMessageModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      content: text,
      isFromDoctor: false,
      type: MessageType.text,
      timestamp: DateTime.now(),
    ));
    textController.clear();
    _scrollToBottom();
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (scrollController.hasClients) {
        scrollController.animateTo(
          scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  String formatTime(DateTime dt) {
    final hour = dt.hour % 12 == 0 ? 12 : dt.hour % 12;
    final minute = dt.minute.toString().padLeft(2, '0');
    final period = dt.hour >= 12 ? 'PM' : 'AM';
    return '$hour:$minute $period';
  }

  @override
  void onClose() {
    textController.dispose();
    scrollController.dispose();
    super.onClose();
  }
}
