import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../core/utils/app_colors.dart';
import '../widgets/auth_divider.dart';
import '../../../../shared/widgets/custom_text_field.dart';
import '../../../../shared/widgets/google_sign_in_button.dart';
import '../../../../shared/widgets/phone_input_field.dart';
import '../../../../shared/widgets/primary_button.dart';
import '../controller/auth_controller.dart';

class LoginScreen extends GetView<AuthController> {
  const LoginScreen({super.key});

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
              'Log in',
              style: TextStyle(
                fontFamily: 'Helvetica',
                fontSize: 20.sp,
                color: AppColors.textPrimary,
              ),
            ),
            SizedBox(height: 6.h),
            Text(
              'Create an account or Log in to explore our app',
              style: TextStyle(
                fontFamily: 'Helvetica',
                fontSize: 12.sp,
                color: AppColors.textSecondary,
              ),
            ),
            SizedBox(height: 24.h),
            PhoneInputField(
              controller: controller.phoneController,
              onCountryChanged: (code) =>
                  controller.selectedDialCode.value = code,
            ),
            SizedBox(height: 14.h),
            Obx(() => CustomTextField(
                  hintText: '••••••••••••',
                  controller: controller.passwordController,
                  isPassword: true,
                  isPasswordVisible: controller.isPasswordVisible.value,
                  onToggleVisibility: controller.togglePasswordVisibility,
                )),
            SizedBox(height: 8.h),
            Align(
              alignment: Alignment.centerLeft,
              child: RichText(
                text: TextSpan(
                  text: 'Forgot password?  ',
                  style: TextStyle(
                    fontFamily: 'Helvetica',
                    fontSize: 13.sp,
                    color: AppColors.neutral800,
                  ),
                  children: [
                    TextSpan(
                      text: 'Reset Now',
                      style: TextStyle(
                        fontFamily: 'Helvetica',
                        fontSize: 13.sp,
                        color: AppColors.primary,
                      ),
                      recognizer: TapGestureRecognizer()
                        ..onTap = controller.onForgotPassword,
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 24.h),
            PrimaryButton(text: 'Log in', onPressed: controller.onLogin),
            SizedBox(height: 20.h),
            const AuthDivider(),
            SizedBox(height: 16.h),
            GoogleSignInButton(onPressed: controller.onLoginWithGoogle),
            SizedBox(height: 24.h),
            Center(
              child: RichText(
                text: TextSpan(
                  text: "Don't have an account?  ",
                  style: TextStyle(
                    fontFamily: 'Helvetica',
                    fontSize: 13.sp,
                    color: AppColors.neutral800,
                  ),
                  children: [
                    TextSpan(
                      text: 'Sign Up',
                      style: TextStyle(
                        fontFamily: 'Helvetica',
                        fontSize: 13.sp,
                        color: AppColors.primary,
                      ),
                      recognizer: TapGestureRecognizer()
                        ..onTap = controller.goToSignUp,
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
      leading: IconButton(
        onPressed: () => Get.back(),
        icon: Icon(Icons.arrow_back_ios,
            size: 20.sp, color: AppColors.textPrimary),
      ),
      actions: [
        IconButton(
          onPressed: () => Get.back(),
          icon: Icon(Icons.close,
              size: 22.sp, color: AppColors.textPrimary),
        ),
      ],
    );
  }
}
