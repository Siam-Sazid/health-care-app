import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../core/utils/app_colors.dart';
import '../../../../shared/widgets/auth_divider.dart';
import '../../../../shared/widgets/google_sign_in_button.dart';
import '../../../../shared/widgets/phone_input_field.dart';
import '../../../../shared/widgets/primary_button.dart';
import '../controller/auth_controller.dart';

class SignUpScreen extends GetView<AuthController> {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: _buildAppBar(),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 16.h),
            Text(
              'Create an account',
              style: TextStyle(
                fontFamily: 'Helvetica',
                fontSize: 22.sp,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
              ),
            ),
            SizedBox(height: 6.h),
            Text(
              'Continue with Phone Number',
              style: TextStyle(
                fontFamily: 'Helvetica',
                fontSize: 13.sp,
                color: AppColors.textSecondary,
              ),
            ),
            SizedBox(height: 24.h),
            PhoneInputField(
              controller: controller.phoneController,
              onCountryChanged: (code) =>
                  controller.selectedDialCode.value = code,
            ),
            SizedBox(height: 16.h),
            _buildTermsCheckbox(),
            SizedBox(height: 24.h),
            PrimaryButton(
              text: 'Get OTP',
              onPressed: controller.onGetOtpSignUp,
            ),
            SizedBox(height: 20.h),
            const AuthDivider(),
            SizedBox(height: 16.h),
            GoogleSignInButton(onPressed: controller.onLoginWithGoogle),
            SizedBox(height: 24.h),
            Center(
              child: RichText(
                text: TextSpan(
                  text: 'Already have an account?  ',
                  style: TextStyle(
                    fontFamily: 'Helvetica',
                    fontSize: 13.sp,
                    color: AppColors.textSecondary,
                  ),
                  children: [
                    TextSpan(
                      text: 'Log in',
                      style: TextStyle(
                        fontFamily: 'Helvetica',
                        fontSize: 13.sp,
                        color: AppColors.primary,
                        fontWeight: FontWeight.w600,
                      ),
                      recognizer: TapGestureRecognizer()
                        ..onTap = controller.goToLogin,
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 24.h),
          ],
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      leading: GestureDetector(
        onTap: () => Get.back(),
        child: Icon(Icons.arrow_back_ios,
            size: 20.sp, color: AppColors.textPrimary),
      ),
      actions: [
        GestureDetector(
          onTap: () => Get.back(),
          child: Padding(
            padding: EdgeInsets.only(right: 16.w),
            child: Icon(Icons.close,
                size: 22.sp, color: AppColors.textPrimary),
          ),
        ),
      ],
    );
  }

  Widget _buildTermsCheckbox() {
    return Obx(() => Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            GestureDetector(
              onTap: controller.toggleAgreement,
              child: Container(
                width: 20.w,
                height: 20.w,
                margin: EdgeInsets.only(top: 1.h),
                decoration: BoxDecoration(
                  color: controller.isAgreedToTerms.value
                      ? AppColors.primary
                      : Colors.white,
                  border: Border.all(
                    color: controller.isAgreedToTerms.value
                        ? AppColors.primary
                        : AppColors.divider,
                  ),
                  borderRadius: BorderRadius.circular(4.r),
                ),
                child: controller.isAgreedToTerms.value
                    ? Icon(Icons.check,
                        size: 14.sp, color: Colors.white)
                    : null,
              ),
            ),
            SizedBox(width: 10.w),
            Expanded(
              child: RichText(
                text: TextSpan(
                  text: 'I agree to the ',
                  style: TextStyle(
                    fontFamily: 'Helvetica',
                    fontSize: 13.sp,
                    color: AppColors.textSecondary,
                  ),
                  children: [
                    TextSpan(
                      text: 'Terms of Service',
                      style: TextStyle(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w500,
                      ),
                      recognizer: TapGestureRecognizer()..onTap = () {},
                    ),
                    const TextSpan(text: ' and '),
                    TextSpan(
                      text: 'Privacy Policy',
                      style: TextStyle(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w500,
                      ),
                      recognizer: TapGestureRecognizer()..onTap = () {},
                    ),
                  ],
                ),
              ),
            ),
          ],
        ));
  }
}
