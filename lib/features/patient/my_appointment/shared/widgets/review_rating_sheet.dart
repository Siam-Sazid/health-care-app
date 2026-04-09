import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../../core/utils/app_colors.dart';
import '../../../../../shared/widgets/primary_button.dart';

void showReviewBottomSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    backgroundColor: Colors.white,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
    ),
    builder: (_) => const _ReviewRatingSheet(),
  );
}

class _ReviewRatingSheet extends StatefulWidget {
  const _ReviewRatingSheet();

  @override
  State<_ReviewRatingSheet> createState() => _ReviewRatingSheetState();
}

class _ReviewRatingSheetState extends State<_ReviewRatingSheet> {
  int _rating = 0;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(20.w, 12.h, 20.w, 24.h),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Close button
          Align(
            alignment: Alignment.centerRight,
            child: GestureDetector(
              onTap: () => Get.back(),
              child: Icon(Icons.close, size: 22.sp, color: AppColors.textPrimary),
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            'How was Your Experience?',
            style: TextStyle(
              fontFamily: 'Helvetica',
              fontSize: 16.sp,
              color: AppColors.neutral1000,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: 20.h),
          // Star rating row
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(5, (i) {
              return GestureDetector(
                onTap: () => setState(() => _rating = i + 1),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 4.w),
                  child: Icon(
                    i < _rating ? Icons.star : Icons.star_border,
                    size: 36.sp,
                    color: Colors.amber,
                  ),
                ),
              );
            }),
          ),
          SizedBox(height: 28.h),
          PrimaryButton(
            text: 'Submit Review',
            onPressed: () => Get.back(),
          ),
        ],
      ),
    );
  }
}
