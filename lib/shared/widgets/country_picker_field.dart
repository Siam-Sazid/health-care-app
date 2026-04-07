import 'package:country_code_picker/country_code_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../core/utils/app_colors.dart';

class CountryPickerField extends StatelessWidget {
  final String? label;
  final String initialSelection;
  final Function(CountryCode) onChanged;

  const CountryPickerField({
    super.key,
    this.label,
    required this.initialSelection,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label != null) ...[
          Text(
            label!,
            style: TextStyle(
              fontFamily: 'Helvetica',
              fontSize: 13.sp,
              color: AppColors.textPrimary,
            ),
          ),
          SizedBox(height: 6.h),
        ],
        Container(
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.divider),
            borderRadius: BorderRadius.circular(8.r),
          ),
          child: Row(
            children: [
              Expanded(
                child: CountryCodePicker(
                  onChanged: onChanged,
                  initialSelection: initialSelection,
                  showCountryOnly: true,
                  showOnlyCountryWhenClosed: true,
                  showFlag: true,
                  alignLeft: true,
                  padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 14.h),
                  textStyle: TextStyle(
                    fontFamily: 'Helvetica',
                    fontSize: 14.sp,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.only(right: 12.w),
                child: Icon(
                  Icons.keyboard_arrow_down,
                  size: 22.sp,
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
