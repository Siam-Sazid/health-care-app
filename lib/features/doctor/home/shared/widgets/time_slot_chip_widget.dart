import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/utils/app_colors.dart';

class TimeSlotChipWidget extends StatelessWidget {
  final String slot;
  final VoidCallback onDelete;

  const TimeSlotChipWidget({
    super.key,
    required this.slot,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(6.r),
        border: Border.all(color: AppColors.divider),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            slot,
            style: TextStyle(
              fontFamily: 'Helvetica',
              fontSize: 13.sp,
              color: AppColors.green,
            ),
          ),
          SizedBox(width: 6.w),
          GestureDetector(
            onTap: onDelete,
            child: Icon(
              Icons.delete_outline,
              size: 16.sp,
              color: AppColors.green,
            ),
          ),
        ],
      ),
    );
  }
}
