import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/utils/app_colors.dart';
import '../../domain/entities/chat_message_entity.dart';
import '../controller/message_controller.dart';

class ChatBubbleWidget extends StatelessWidget {
  final ChatMessageEntity message;
  final MessageController controller;

  const ChatBubbleWidget({
    super.key,
    required this.message,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    final isDoctor = message.isFromDoctor;

    return Align(
      alignment: isDoctor ? Alignment.centerLeft : Alignment.centerRight,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: 0.72.sw),
        child: Container(
          margin: EdgeInsets.only(bottom: 10.h),
          padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.h),
          decoration: BoxDecoration(
            color: isDoctor ? Colors.white : AppColors.lightBlue,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(16.r),
              topRight: Radius.circular(16.r),
              bottomLeft: isDoctor ? Radius.zero : Radius.circular(16.r),
              bottomRight: isDoctor ? Radius.circular(16.r) : Radius.zero,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                message.content,
                style: TextStyle(
                  fontFamily: 'Helvetica',
                  fontSize: 13.sp,
                  color: isDoctor ? AppColors.textPrimary : Colors.white,
                  height: 1.5,
                ),
              ),
              SizedBox(height: 4.h),
              Text(
                controller.formatTime(message.timestamp),
                style: TextStyle(
                  fontFamily: 'Helvetica',
                  fontSize: 10.sp,
                  color: isDoctor
                      ? AppColors.textSecondary
                      : Colors.white.withValues(alpha: 0.7),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
