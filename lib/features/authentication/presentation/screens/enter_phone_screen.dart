import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../core/utils/app_colors.dart';
import '../../../../shared/widgets/custom_app_bar.dart';
import '../../../../shared/widgets/phone_input_field.dart';
import '../../../../shared/widgets/primary_button.dart';
import '../controller/auth_controller.dart';

class EnterPhoneScreen extends GetView<AuthController> {
  const EnterPhoneScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const CustomAppBar(),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 16.h),
            Text(
              'Enter Phone Number',
              style: TextStyle(
                fontFamily: 'Helvetica',
                fontSize: 22.sp,
                color: AppColors.textPrimary,
              ),
            ),
            SizedBox(height: 24.h),
            PhoneInputField(
              controller: controller.forgotPhoneController,
              onCountryChanged: (code) =>
                  controller.forgotSelectedDialCode.value = code,
            ),
            SizedBox(height: 24.h),
            PrimaryButton(
              text: 'Get OTP',
              onPressed: controller.onGetOtpForgotPassword,
            ),
          ],
        ),
      ),
    );
  }
}
