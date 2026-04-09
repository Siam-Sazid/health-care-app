import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../../core/utils/app_colors.dart';

/// Bottom input bar shown in state 3 (chat overlay).
/// The chat bubbles are rendered directly on the video screen.
class InCallChatInputBar extends StatefulWidget {
  final VoidCallback onClose;

  const InCallChatInputBar({super.key, required this.onClose});

  @override
  State<InCallChatInputBar> createState() => _InCallChatInputBarState();
}

class _InCallChatInputBarState extends State<InCallChatInputBar> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _send() {
    if (_controller.text.trim().isEmpty) return;
    _controller.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 28.h),
      child: Row(
        children: [
          // Input field
          Expanded(
            child: Container(
              height: 48.h,
              decoration: BoxDecoration(
                color: const Color(0xFF1A1A2E),
                borderRadius: BorderRadius.circular(24.r),
              ),
              child: TextField(
                controller: _controller,
                style: TextStyle(fontFamily: 'Helvetica', fontSize: 13.sp, color: Colors.white),
                decoration: InputDecoration(
                  hintText: 'Write your Comment',
                  hintStyle: TextStyle(
                    fontFamily: 'Helvetica',
                    fontSize: 13.sp,
                    color: Colors.white54,
                  ),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 12.h),
                ),
                onSubmitted: (_) => _send(),
              ),
            ),
          ),
          SizedBox(width: 8.w),
          // Send button
          GestureDetector(
            onTap: _send,
            child: Container(
              height: 48.h,
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(24.r),
              ),
              child: Center(
                child: Text(
                  'Send',
                  style: TextStyle(
                    fontFamily: 'Helvetica',
                    fontSize: 14.sp,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
          SizedBox(width: 8.w),
          // Close button
          GestureDetector(
            onTap: widget.onClose,
            child: Container(
              width: 48.w,
              height: 48.w,
              decoration: BoxDecoration(
                color: AppColors.neutral200,
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.close, color: AppColors.neutral1000, size: 20.sp),
            ),
          ),
        ],
      ),
    );
  }
}
