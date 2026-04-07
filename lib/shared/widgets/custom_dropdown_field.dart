import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../core/utils/app_colors.dart';

class CustomDropdownField<T> extends StatelessWidget {
  final String label;
  final bool isRequired;
  final T? value;
  final String hintText;
  final List<DropdownMenuItem<T>> items;
  final ValueChanged<T?> onChanged;

  const CustomDropdownField({
    super.key,
    required this.label,
    this.isRequired = false,
    required this.value,
    required this.hintText,
    required this.items,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RichText(
          text: TextSpan(
            text: label,
            style: TextStyle(
              fontFamily: 'Helvetica',
              fontSize: 13.sp,
              color: AppColors.textPrimary,
            ),
            children: [
              if (isRequired)
                TextSpan(text: ' *', style: TextStyle(color: AppColors.error)),
            ],
          ),
        ),
        SizedBox(height: 6.h),
        DropdownButtonFormField<T>(
          value: value,
          hint: Text(
            hintText,
            style: TextStyle(
              fontFamily: 'Helvetica',
              fontSize: 14.sp,
              color: AppColors.textHint,
            ),
          ),
          decoration: InputDecoration(
            contentPadding:
                EdgeInsets.symmetric(horizontal: 14.w, vertical: 14.h),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.r),
              borderSide: BorderSide(color: AppColors.divider),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.r),
              borderSide: BorderSide(color: AppColors.divider),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.r),
              borderSide: BorderSide(color: AppColors.primary, width: 1.5),
            ),
          ),
          items: items,
          onChanged: onChanged,
          style: TextStyle(
            fontFamily: 'Helvetica',
            fontSize: 14.sp,
            color: AppColors.textPrimary,
          ),
          icon: Icon(Icons.keyboard_arrow_down_rounded,
              color: AppColors.textSecondary),
          dropdownColor: Colors.white,
          borderRadius: BorderRadius.circular(8.r),
        ),
      ],
    );
  }
}
