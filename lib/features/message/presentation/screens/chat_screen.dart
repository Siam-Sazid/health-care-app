import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../../core/utils/app_colors.dart';
import '../../domain/entities/chat_message_entity.dart';
import '../controller/message_controller.dart';
import '../widgets/chat_bubble_widget.dart';
import '../widgets/chat_input_bar_widget.dart';
import '../widgets/consultation_fee_card_widget.dart';
import '../widgets/online_badge_widget.dart';

class ChatScreen extends GetView<MessageController> {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: _buildAppBar(),
      body: Column(
        children: [
          Expanded(
            child: Obx(() => ListView.builder(
              physics: BouncingScrollPhysics(),
                  controller: controller.scrollController,
                  padding:
                      EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                  itemCount: controller.messages.length,
                  itemBuilder: (_, index) {
                    final msg = controller.messages[index];
                    if (msg.type == MessageType.fee) {
                      return ConsultationFeeCardWidget(message: msg);
                    }
                    return ChatBubbleWidget(
                      message: msg,
                      controller: controller,
                    );
                  },
                )),
          ),
          ChatInputBarWidget(controller: controller),
          SizedBox(height: MediaQuery.of(context).viewInsets.bottom > 0 ? 0 : 8.h),
        ],
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: AppColors.primary800,
      elevation: 0,
      leadingWidth: 40.w,
      leading: IconButton(
        onPressed: () => Get.back(),
        icon: Icon(
          Icons.arrow_back,
          size: 20.sp,
          color: AppColors.white,
        ),
      ),
      title: Row(
        children: [
          CircleAvatar(
            radius: 20.r,
            backgroundImage: AssetImage(controller.doctor.imagePath),
          ),
          SizedBox(width: 10.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  controller.doctor.name,
                  style: TextStyle(
                    fontFamily: 'Helvetica',
                    fontSize: 18.sp,
                    color: AppColors.white,
                  ),
                ),
                Text(
                  controller.doctor.specialty,
                  style: TextStyle(
                    fontFamily: 'Helvetica',
                    fontSize: 14.sp,
                    color: AppColors.white,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      actions: [
        Obx(() => controller.isOnline.value
            ? const OnlineBadgeWidget()
            : const SizedBox.shrink()),
        SizedBox(width: 16.w),
      ],
    );
  }
}
