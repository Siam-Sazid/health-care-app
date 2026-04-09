import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../../core/utils/app_colors.dart';
import '../../domain/entities/emergency_service_entity.dart';

class EmergencyServiceCardWidget extends StatelessWidget {
  final EmergencyServiceEntity service;
  final VoidCallback onTap;

  const EmergencyServiceCardWidget({
    super.key,
    required this.service,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 14.h),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(color: AppColors.divider),
        ),
        child: Row(
          children: [
            SvgPicture.asset(
              service.iconPath,
              width: 48.w,
              height: 48.w,
            ),
            SizedBox(width: 14.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    service.title,
                    style: TextStyle(
                      fontFamily: 'Helvetica',
                      fontSize: 16.sp,
                      color: AppColors.neutral1000,

                    ),
                  ),
                  SizedBox(height: 3.h),
                  Text(
                    service.subtitle,
                    style: TextStyle(
                      fontFamily: 'Helvetica',
                      fontSize: 12.sp,
                      color: AppColors.neutral800,
                    ),
                  ),
                ],
              ),
            ),
            Icon(Icons.arrow_forward_outlined, size: 14.sp, color: AppColors.textSecondary),
          ],
        ),
      ),
    );
  }
}
