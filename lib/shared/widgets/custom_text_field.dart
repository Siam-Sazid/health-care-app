import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../core/utils/app_colors.dart';

class CustomTextField extends StatelessWidget {
  final String? label;
  final bool isRequired;
  final TextEditingController? controller;
  final String? hintText;
  final TextInputType keyboardType;
  final bool isPassword;
  final bool isPasswordVisible;
  final VoidCallback? onToggleVisibility;
  final int maxLines;
  final Widget? prefixIcon;

  const CustomTextField({
    super.key,
    this.label,
    this.isRequired = false,
    this.controller,
    this.hintText,
    this.keyboardType = TextInputType.text,
    this.isPassword = false,
    this.isPasswordVisible = false,
    this.onToggleVisibility,
    this.maxLines = 1,
    this.prefixIcon,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label != null) ...[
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
                  TextSpan(
                    text: '*',
                    style: TextStyle(color: AppColors.error),
                  ),
              ],
            ),
          ),
          SizedBox(height: 6.h),
        ],
        TextField(
          controller: controller,
          keyboardType: keyboardType,
          obscureText: isPassword && !isPasswordVisible,
          maxLines: isPassword ? 1 : maxLines,
          cursorColor: Colors.black,
          style: TextStyle(
            fontFamily: 'Helvetica',
            fontSize: 14.sp,
            color: AppColors.textPrimary,
          ),
          decoration: InputDecoration(
            prefixIcon: prefixIcon,
            hintText: hintText,
            hintStyle: TextStyle(
              fontFamily: 'Helvetica',
              fontSize: 14.sp,
              color: AppColors.textHint,
            ),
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
            suffixIcon: isPassword
                ? GestureDetector(
                    onTap: onToggleVisibility,
                    child: Icon(
                      isPasswordVisible
                          ? Icons.visibility_outlined
                          : Icons.visibility_off_outlined,
                      size: 20.sp,
                      color: AppColors.textPrimary,
                    ),
                  )
                : null,
          ),
        ),
      ],
    );
  }
}
