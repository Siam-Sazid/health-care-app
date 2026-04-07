import 'package:country_code_picker/country_code_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../core/utils/app_colors.dart';
import '../../../../shared/widgets/primary_button.dart';
import '../controller/onboarding_controller.dart';

class LanguageSelectionScreen extends GetView<OnboardingController> {
  const LanguageSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 12.h),
              _buildTopBar(),
              SizedBox(height: 32.h),
              Text(
                'Select Your Language',
                style: TextStyle(
                  fontFamily: 'Helvetica',
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w400,
                  color: AppColors.textPrimary,
                ),
              ),
              SizedBox(height: 12.h),
              _buildLanguagePicker(),
              const Spacer(),
              PrimaryButton(
                text: 'Continue',
                onPressed: controller.continueFromLanguage,
              ),
              SizedBox(height: 24.h),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTopBar() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // GestureDetector(
        //   onTap: () => Get.back(),
        //   child: Icon(
        //     Icons.arrow_back_ios,
        //     size: 20.sp,
        //     color: AppColors.textPrimary,
        //   ),
        // ),
        IconButton(
          onPressed:  () => Get.back(),
            icon:  Icon(
              Icons.arrow_back_ios,
              size: 20.sp,
              color: AppColors.textPrimary,
            ),
        ),
        GestureDetector(
          onTap: () => Get.back(),
          child: Icon(
            Icons.close,
            size: 22.sp,
            color: AppColors.textPrimary,
          ),
        ),
      ],
    );
  }

  Widget _buildLanguagePicker() {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.divider),
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Row(
        children: [
          Expanded(
            child: CountryCodePicker(
              onChanged: (CountryCode code) {
                controller.setLanguage(
                  code.code ?? 'GB',
                  code.name ?? 'United Kingdom',
                );
              },
              initialSelection: 'GB',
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
    );
  }
}
