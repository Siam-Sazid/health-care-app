import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../../core/utils/app_colors.dart';
import '../../../../../core/utils/app_images.dart';
import '../../shared/widgets/call_control_button_widget.dart';
import '../../shared/widgets/in_call_chat_widget.dart';
import '../controller/video_call_controller.dart';

class VideoCallScreen extends GetView<VideoCallController> {
  const VideoCallScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Obx(() => Column(
              children: [
                // ── Video / feed area (takes remaining space) ──
                Expanded(child: _buildVideoArea()),

                // ── Bottom panel ──
                _buildBottomPanel(),
              ],
            )),
      ),
    );
  }

  // ─────────────────────────────────────────────────────────────
  // VIDEO AREA
  // ─────────────────────────────────────────────────────────────

  Widget _buildVideoArea() {
    if (!controller.isCameraOn.value) {
      // State 1: camera off — light-blue card placeholder
      return Padding(
        padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 0),
        child: Stack(
          children: [
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: const Color(0xFFD6EEF8),
                borderRadius: BorderRadius.circular(16.r),
              ),
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.videocam_outlined, size: 48.sp, color: AppColors.primary),
                    SizedBox(height: 10.h),
                    Text(
                      "Doctor's video feed",
                      style: TextStyle(
                        fontFamily: 'Helvetica',
                        fontSize: 14.sp,
                        color: AppColors.primary800,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // Good Connection badge — top-left of card
            Positioned(
              top: 12.h,
              left: 12.w,
              child: _buildConnectionBadge(),
            ),
          ],
        ),
      );
    }

    // State 2 / 3: camera on — full-screen doctor image
    return Stack(
      fit: StackFit.expand,
      children: [
        Image.asset(AppImages.mockMessageUser1, fit: BoxFit.cover),

        // "You" inset — bottom right
        Positioned(
          right: 16.w,
          bottom: 16.h,
          child: _buildYouInset(),
        ),

        // Chat bubbles overlay (state 3 only)
        if (controller.isChatVisible.value)
          Positioned.fill(
            child: _buildChatBubblesOverlay(),
          ),
      ],
    );
  }

  Widget _buildConnectionBadge() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: AppColors.green,
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.wifi, size: 12.sp, color: Colors.white),
          SizedBox(width: 4.w),
          Text(
            'Good Connection',
            style: TextStyle(fontFamily: 'Helvetica', fontSize: 11.sp, color: Colors.white),
          ),
        ],
      ),
    );
  }

  Widget _buildYouInset() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12.r),
      child: Container(
        width: 90.w,
        height: 116.h,
        color: const Color(0xFFD6EEF8),
        child: Image.asset(AppImages.mockMessageUser2, fit: BoxFit.cover),
      ),
    );
  }

  // ─────────────────────────────────────────────────────────────
  // CHAT BUBBLES OVERLAY (state 3 — over video)
  // ─────────────────────────────────────────────────────────────

  Widget _buildChatBubblesOverlay() {
    final bubbles = [
      _BubbleData(text: 'Please provide me dose guideline', isMe: false),
      _BubbleData(text: 'Ok, I sent you', isMe: true),
    ];

    return Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: bubbles
              .map((b) => Padding(
                    padding: EdgeInsets.only(bottom: 10.h),
                    child: _buildChatBubble(b),
                  ))
              .toList(),
        ),
      ),
    );
  }

  Widget _buildChatBubble(_BubbleData bubble) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // Avatar
        ClipOval(
          child: Container(
            width: 32.w,
            height: 32.w,
            color: AppColors.primary200,
            child: Image.asset(
              bubble.isMe ? AppImages.mockMessageUser2 : AppImages.mockMessageUser1,
              fit: BoxFit.cover,
            ),
          ),
        ),
        SizedBox(width: 8.w),
        // Bubble
        Container(
          constraints: BoxConstraints(maxWidth: 220.w),
          padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.h),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.92),
            borderRadius: BorderRadius.circular(20.r),
          ),
          child: Text(
            bubble.text,
            style: TextStyle(
              fontFamily: 'Helvetica',
              fontSize: 13.sp,
              color: AppColors.neutral1000,
            ),
          ),
        ),
      ],
    );
  }

  // ─────────────────────────────────────────────────────────────
  // BOTTOM PANEL
  // ─────────────────────────────────────────────────────────────

  Widget _buildBottomPanel() {
    // State 3: chat input bar replaces normal bottom panel
    if (controller.isChatVisible.value) {
      return _buildChatInputBar();
    }

    return Container(
      color: Colors.white,
      padding: EdgeInsets.fromLTRB(24.w, 16.h, 24.w, 28.h),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Doctor name + "You" box (only when camera is off)
          if (!controller.isCameraOn.value) ...[
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      controller.doctor.name,
                      style: TextStyle(
                        fontFamily: 'Helvetica',
                        fontSize: 16.sp,
                        color: AppColors.neutral1000,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 2.h),
                    Text(
                      controller.doctor.specialty,
                      style: TextStyle(
                        fontFamily: 'Helvetica',
                        fontSize: 13.sp,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
                // "You" box
                ClipRRect(
                  borderRadius: BorderRadius.circular(12.r),
                  child: Container(
                    width: 80.w,
                    height: 90.h,
                    color: const Color(0xFFD6EEF8),
                    child: Center(
                      child: Text(
                        'You',
                        style: TextStyle(
                          fontFamily: 'Helvetica',
                          fontSize: 14.sp,
                          color: AppColors.primary800,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 16.h),
          ],

          // Call duration
          Obx(() => Column(
                children: [
                  Text(
                    controller.formattedDuration,
                    style: TextStyle(
                      fontFamily: 'Helvetica',
                      fontSize: 26.sp,
                      color: AppColors.neutral1000,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 2.h),
                  Text(
                    'Call Duration',
                    style: TextStyle(
                      fontFamily: 'Helvetica',
                      fontSize: 12.sp,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              )),

          SizedBox(height: 20.h),

          // Control buttons
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Obx(() => CallControlButton(
                    icon: controller.isMicOn.value ? Icons.mic_outlined : Icons.mic_off_outlined,
                    backgroundColor: AppColors.neutral200,
                    iconColor: AppColors.neutral1000,
                    onPressed: controller.toggleMic,
                  )),
              Obx(() => CallControlButton(
                    icon: controller.isCameraOn.value ? Icons.videocam_outlined : Icons.videocam_off_outlined,
                    backgroundColor: AppColors.neutral200,
                    iconColor: AppColors.neutral1000,
                    onPressed: controller.toggleCamera,
                  )),
              CallControlButton(
                icon: Icons.call_end,
                backgroundColor: AppColors.red200,
                iconColor: Colors.white,
                onPressed: controller.hangUp,
              ),
              CallControlButton(
                icon: Icons.chat_bubble_outline,
                backgroundColor: AppColors.neutral200,
                iconColor: AppColors.neutral1000,
                onPressed: controller.toggleChat,
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ─────────────────────────────────────────────────────────────
  // CHAT INPUT BAR (state 3 bottom)
  // ─────────────────────────────────────────────────────────────

  Widget _buildChatInputBar() {
    return InCallChatInputBar(onClose: controller.toggleChat);
  }
}

// ─────────────────────────────────────────────────────────────
// Helpers
// ─────────────────────────────────────────────────────────────

class _BubbleData {
  final String text;
  final bool isMe;
  _BubbleData({required this.text, required this.isMe});
}
