import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../core/utils/app_colors.dart';

class CameraCaptureCardWidget extends StatelessWidget {
  final VoidCallback onTap;

  const CameraCaptureCardWidget({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        height: 90.h,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10.r),
          border: Border.all(
            color: AppColors.divider,
            width: 1.2,
          ),
        ),
        child: Center(
          child: Icon(
            Icons.camera_alt_outlined,
            size: 28.sp,
            color: AppColors.primary,
          ),
        ),
      ),
    );
  }
}
