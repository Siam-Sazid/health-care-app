import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../core/utils/app_colors.dart';
import '../../../../shared/widgets/auth_text_field.dart';
import '../../../../shared/widgets/primary_button.dart';
import '../controller/auth_controller.dart';

class NewPasswordScreen extends GetView<AuthController> {
  const NewPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: GestureDetector(
          onTap: () => Get.back(),
          child: Icon(Icons.arrow_back_ios,
              size: 20.sp, color: AppColors.textPrimary),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 16.h),
            Text(
              'Enter New Password',
              style: TextStyle(
                fontFamily: 'Helvetica',
                fontSize: 22.sp,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
              ),
            ),
            SizedBox(height: 24.h),
            Obx(() => AuthTextField(
                  hintText: '••••••••••••',
                  controller: controller.newPasswordController,
                  isPassword: true,
                  isPasswordVisible: controller.isNewPasswordVisible.value,
                  onToggleVisibility:
                      controller.toggleNewPasswordVisibility,
                )),
            SizedBox(height: 14.h),
            Obx(() => AuthTextField(
                  hintText: '••••••••••••',
                  controller: controller.confirmNewPasswordController,
                  isPassword: true,
                  isPasswordVisible:
                      controller.isConfirmNewPasswordVisible.value,
                  onToggleVisibility:
                      controller.toggleConfirmNewPasswordVisibility,
                )),
            SizedBox(height: 28.h),
            PrimaryButton(
              text: 'Reset Password',
              onPressed: controller.onResetPassword,
            ),
          ],
        ),
      ),
    );
  }
}
