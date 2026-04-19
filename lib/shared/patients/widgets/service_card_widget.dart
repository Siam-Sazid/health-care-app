import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/utils/app_colors.dart';

class ServiceCardLarge extends StatelessWidget {
  final String label;
  final String imagePath;
  final VoidCallback onTap;

  const ServiceCardLarge({
    super.key,
    required this.label,
    required this.imagePath,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.primary50,
          borderRadius: BorderRadius.circular(14.r),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Expanded(
              child: Padding(
                padding: EdgeInsets.all(10.w),
                child: ClipOval(
                  child: Image.asset(imagePath, fit: BoxFit.cover),
                ),
              ),
            ),
            Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(vertical: 8.h),
              decoration: BoxDecoration(
                color: AppColors.primary50,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(14.r),
                  bottomRight: Radius.circular(14.r),
                ),
              ),
              child: Text(
                label,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: 'Helvetica',
                  fontSize: 11.sp,
                  color: AppColors.primary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ServiceCardSmall extends StatelessWidget {
  final String label;
  final String imagePath;
  final VoidCallback onTap;
  final Color color;
  final bool showUploadBadge;

  const ServiceCardSmall({
    super.key,
    required this.label,
    required this.imagePath,
    required this.onTap,
    this.color = AppColors.secondary50,
    this.showUploadBadge = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(6.r),
        ),
        child: showUploadBadge
            ? Stack(
                children: [
                  // Label at bottom-left, image on right
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Expanded(
                        child: Padding(
                          padding: EdgeInsets.only(left: 10.w,),
                          child: Text(
                            label,
                            style: TextStyle(
                              fontFamily: 'Helvetica',
                              fontSize: 12.sp,
                              color: AppColors.textPrimary,
                            ),
                          ),
                        ),
                      ),
                      Image.asset(imagePath, width: 60.w, height: 45.h, fit: BoxFit.contain),
                    ],
                  ),
                  // Upload badge at top-left
                  Positioned(
                    top: 7.h,
                    left: 8.w,
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 3.h),
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(20.r),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 14.w,
                            height: 14.w,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                            ),
                            child: Icon(Icons.add, size: 10.sp, color: AppColors.primary),
                          ),
                          SizedBox(width: 4.w),
                          Text(
                            'Upload',
                            style: TextStyle(
                              fontFamily: 'Helvetica',
                              fontSize: 10.sp,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              )
            : Row(
                children: [
                  SizedBox(width: 10.w),
                  Expanded(
                    child: Text(
                      label,
                      style: TextStyle(
                        fontFamily: 'Helvetica',
                        fontSize: 12.sp,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ),
                  Image.asset(imagePath, width: 60.w, height: 45.h, fit: BoxFit.contain),
                ],
              ),
      ),
    );
  }
}
