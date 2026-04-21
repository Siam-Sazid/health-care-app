import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/routes/route_names.dart';
import '../../../../shared/screens/success_screen.dart';

class ChangePasswordController extends GetxController {
  final oldPasswordController = TextEditingController();
  final newPasswordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  final isOldPasswordVisible = false.obs;
  final isNewPasswordVisible = false.obs;
  final isConfirmPasswordVisible = false.obs;

  @override
  void onClose() {
    oldPasswordController.dispose();
    newPasswordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }

  void toggleOldPasswordVisibility() =>
      isOldPasswordVisible.value = !isOldPasswordVisible.value;

  void toggleNewPasswordVisibility() =>
      isNewPasswordVisible.value = !isNewPasswordVisible.value;

  void toggleConfirmPasswordVisibility() =>
      isConfirmPasswordVisible.value = !isConfirmPasswordVisible.value;

  void onChangePassword() {
    Get.offNamed(
      RouteNames.success,
      arguments: const SuccessScreenArgs(
        title: 'Password Changed\nSuccessfully',
        buttonText: 'Back to Profile',
        nextRoute: RouteNames.profile,
      ),
    );
  }

  void onForgotPassword() => Get.toNamed(RouteNames.enterPhone);
}
