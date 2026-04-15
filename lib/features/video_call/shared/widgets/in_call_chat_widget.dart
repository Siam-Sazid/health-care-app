import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/utils/app_colors.dart';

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
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A1A),
        borderRadius: BorderRadius.circular(100.r),
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _controller,
              style: TextStyle(fontFamily: 'Helvetica', fontSize: 13.sp, color: Colors.white),
              decoration: InputDecoration(
                hintText: 'Write your Comment',
                hintStyle: TextStyle(
                  fontFamily: 'Helvetica',
                  fontSize: 13.sp,
                  color: Colors.white38,
                ),
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 12.h),
              ),
              onSubmitted: (_) => _send(),
            ),
          ),
          SizedBox(width: 12.w),
          GestureDetector(
            onTap: _send,
            child: Container(
              height: 44.h,
              padding: EdgeInsets.symmetric(horizontal: 22.w),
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
          SizedBox(width: 10.w),
          GestureDetector(
            onTap: widget.onClose,
            child: Container(
              width: 44.w,
              height: 44.w,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.15),
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.close, color: Colors.white, size: 20.sp),
            ),
          ),
        ],
      ),
    );
  }
}
