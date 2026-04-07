import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../core/utils/app_colors.dart';
import '../../../../shared/widgets/country_picker_field.dart';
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
                  color: AppColors.textPrimary,
                ),
              ),
              SizedBox(height: 12.h),
              CountryPickerField(
                initialSelection: 'GB',
                onChanged: (code) => controller.setLanguage(
                  code.code ?? 'GB',
                  code.name ?? 'United Kingdom',
                ),
              ),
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

}
