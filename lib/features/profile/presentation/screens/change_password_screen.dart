import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../core/utils/app_colors.dart';
import '../../../../shared/widgets/custom_app_bar.dart';
import '../../../../shared/widgets/custom_text_field.dart';
import '../../../../shared/widgets/primary_button.dart';
import '../controller/change_password_controller.dart';

class ChangePasswordScreen extends GetView<ChangePasswordController> {
  const ChangePasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const CustomAppBar(title: 'Change Password'),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 24.h),
            Obx(() => CustomTextField(
                  hintText: 'Enter Your Old Password',
                  controller: controller.oldPasswordController,
                  isPassword: true,
                  isPasswordVisible: controller.isOldPasswordVisible.value,
                  onToggleVisibility: controller.toggleOldPasswordVisibility,
                  prefixIcon: Icon(Icons.lock_outline,
                      size: 20.sp, color: AppColors.textSecondary),
                )),
            SizedBox(height: 14.h),
            Obx(() => CustomTextField(
                  hintText: 'Enter Your New Password',
                  controller: controller.newPasswordController,
                  isPassword: true,
                  isPasswordVisible: controller.isNewPasswordVisible.value,
                  onToggleVisibility: controller.toggleNewPasswordVisibility,
                  prefixIcon: Icon(Icons.lock_outline,
                      size: 20.sp, color: AppColors.textSecondary),
                )),
            SizedBox(height: 14.h),
            Obx(() => CustomTextField(
                  hintText: 'Re-type Your New Password',
                  controller: controller.confirmPasswordController,
                  isPassword: true,
                  isPasswordVisible: controller.isConfirmPasswordVisible.value,
                  onToggleVisibility:
                      controller.toggleConfirmPasswordVisibility,
                  prefixIcon: Icon(Icons.lock_outline,
                      size: 20.sp, color: AppColors.textSecondary),
                )),
            SizedBox(height: 28.h),
            PrimaryButton(
              text: 'Change Password',
              onPressed: controller.onChangePassword,
            ),
            SizedBox(height: 16.h),
            Center(
              child: GestureDetector(
                onTap: controller.onForgotPassword,
                child: RichText(
                  text: TextSpan(
                    text: 'Forgot Password ?  ',
                    style: TextStyle(
                      fontFamily: 'Helvetica',
                      fontSize: 13.sp,
                      color: AppColors.textSecondary,
                    ),
                    children: [
                      TextSpan(
                        text: 'Reset Now',
                        style: TextStyle(
                          fontFamily: 'Helvetica',
                          fontSize: 13.sp,
                          color: AppColors.primary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
