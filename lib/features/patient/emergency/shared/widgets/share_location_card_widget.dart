import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/utils/app_colors.dart';

class ShareLocationCardWidget extends StatelessWidget {
  final bool isShared;
  final VoidCallback onShare;

  const ShareLocationCardWidget({
    super.key,
    required this.isShared,
    required this.onShare,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
      decoration: BoxDecoration(
        color: AppColors.primary50,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: AppColors.primary, width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.location_on_outlined, size: 22.sp, color: AppColors.textPrimary),
              SizedBox(width: 10.w),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Share Your Location',
                    style: TextStyle(
                      fontFamily: 'Helvetica',
                      fontSize: 16.sp,
                      color: AppColors.neutral1000,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(height: 6.h),
                  Text(
                    'Help emergency services find you ',
                    style: TextStyle(
                      fontFamily: 'Helvetica',
                      fontSize: 12.sp,
                      color: AppColors.neutral800,

                    ),

                  ), Text(
                    'faster by sharing your location',
                    style: TextStyle(
                      fontFamily: 'Helvetica',
                      fontSize: 12.sp,
                      color: AppColors.neutral800,

                    ),

                  ),
                  SizedBox(height: 14.h),
                  GestureDetector(
                    onTap: isShared ? null : onShare,
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
                      decoration: BoxDecoration(
                        color: isShared ? AppColors.primary.withValues(alpha: 0.6) : AppColors.primary,
                        borderRadius: BorderRadius.circular(20.r),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            isShared ? Icons.check : Icons.send,
                            size: 14.sp,
                            color: Colors.white,
                          ),
                          SizedBox(width: 6.w),
                          Text(
                            isShared ? 'Location Shared' : 'Share Location',
                            style: TextStyle(
                              fontFamily: 'Helvetica',
                              fontSize: 12.sp,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),

            ],
          ),



        ],
      ),
    );
  }
}
