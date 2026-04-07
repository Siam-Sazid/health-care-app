import 'package:country_code_picker/country_code_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../core/utils/app_colors.dart';

class PhoneInputField extends StatelessWidget {
  final TextEditingController? controller;
  final Function(String dialCode)? onCountryChanged;
  final String initialCountryCode;

  const PhoneInputField({
    super.key,
    this.controller,
    this.onCountryChanged,
    this.initialCountryCode = 'ZA',
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.divider),
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Row(
        children: [
          CountryCodePicker(
            onChanged: (code) =>
                onCountryChanged?.call(code.dialCode ?? '+27'),
            initialSelection: initialCountryCode,
            showFlag: true,
            showCountryOnly: false,
            showOnlyCountryWhenClosed: false,
            alignLeft: false,
            padding:
                EdgeInsets.symmetric(horizontal: 8.w, vertical: 0),
            textStyle: TextStyle(
              fontFamily: 'Helvetica',
              fontSize: 14.sp,
              color: AppColors.textPrimary,
            ),
          ),
          Container(
            width: 1,
            height: 24.h,
            color: AppColors.divider,
          ),
          Expanded(
            child: TextField(
              controller: controller,
              keyboardType: TextInputType.phone,
              style: TextStyle(
                fontFamily: 'Helvetica',
                fontSize: 14.sp,
                color: AppColors.textPrimary,
              ),
              decoration: InputDecoration(
                border: InputBorder.none,
                hintText: 'Enter Phone Number',
                hintStyle: TextStyle(
                  fontFamily: 'Helvetica',
                  fontSize: 14.sp,
                  color: AppColors.textTertiary,
                ),
                contentPadding: EdgeInsets.symmetric(
                    horizontal: 12.w, vertical: 14.h),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
