import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/utils/app_colors.dart';

class AttachmentUploadCardWidget extends StatelessWidget {
  final String? fileName;
  final VoidCallback onTap;

  const AttachmentUploadCardWidget({
    super.key,
    required this.onTap,
    this.fileName,
  });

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
          child: fileName != null
              ? Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.insert_drive_file_outlined,
                      size: 20.sp,
                      color: AppColors.primary,
                    ),
                    SizedBox(width: 6.w),
                    Flexible(
                      child: Text(
                        fileName!,
                        style: TextStyle(
                          fontFamily: 'Helvetica',
                          fontSize: 13.sp,
                          color: AppColors.textPrimary,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                )
              : Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.attach_file_rounded,
                      size: 18.sp,
                      color: AppColors.primary,
                    ),
                    SizedBox(width: 6.w),
                    Text(
                      'Attachment',
                      style: TextStyle(
                        fontFamily: 'Helvetica',
                        fontSize: 14.sp,
                        color: AppColors.primary,
                      ),
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}
