import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/routes/route_names.dart';
import '../../../../shared/screens/success_screen.dart';
import '../../../onboarding/domain/entities/role_entity.dart';
import '../../../onboarding/presentation/controller/onboarding_controller.dart';

enum OtpFlow { signUp, forgotPassword }

class AuthController extends GetxController {
  // Text controllers
  final phoneController = TextEditingController();
  final passwordController = TextEditingController();
  final forgotPhoneController = TextEditingController();
  final newPasswordController = TextEditingController();
  final confirmNewPasswordController = TextEditingController();
  final nameController = TextEditingController();
  final ageController = TextEditingController();

  // Visibility toggles
  final isPasswordVisible = false.obs;
  final isNewPasswordVisible = false.obs;
  final isConfirmNewPasswordVisible = false.obs;
  final isConfirmPasswordVisible = false.obs;

  // Sign up
  final isAgreedToTerms = false.obs;

  // Phone / country
  final selectedDialCode = '+27'.obs;
  final forgotSelectedDialCode = '+27'.obs;

  // Personal info
  final selectedCountryCode = 'ZA'.obs;
  final selectedCountryName = 'South Africa'.obs;
  final selectedGender = ''.obs;

  // OTP
  late final List<TextEditingController> otpControllers;
  late final List<FocusNode> otpFocusNodes;
  final otpLength = 6;

  @override
  void onInit() {
    super.onInit();
    otpControllers =
        List.generate(otpLength, (_) => TextEditingController());
    otpFocusNodes = List.generate(otpLength, (_) => FocusNode());
  }

  @override
  void onClose() {
    phoneController.dispose();
    passwordController.dispose();
    forgotPhoneController.dispose();
    newPasswordController.dispose();
    confirmNewPasswordController.dispose();
    nameController.dispose();
    ageController.dispose();
    for (final c in otpControllers) { c.dispose(); }
    for (final f in otpFocusNodes) { f.dispose(); }
    super.onClose();
  }

  String get otpValue =>
      otpControllers.map((c) => c.text).join();

  void clearOtp() {
    for (final c in otpControllers) { c.clear(); }
    otpFocusNodes.first.requestFocus();
  }

  // ─── Navigation ───────────────────────────────────────────────

  void goToSignUp() => Get.toNamed(RouteNames.signUp);

  void goToLogin() => Get.toNamed(RouteNames.login);

  void onGetOtpSignUp() {
    Get.toNamed(RouteNames.otp,
        arguments: {'flow': OtpFlow.signUp.name});
  }

  void onGetOtpForgotPassword() {
    Get.toNamed(RouteNames.otp,
        arguments: {'flow': OtpFlow.forgotPassword.name});
  }

  void onVerifyCode() {
    final flowName =
        Get.arguments?['flow'] as String? ?? OtpFlow.signUp.name;
    final flow = OtpFlow.values.firstWhere(
      (e) => e.name == flowName,
      orElse: () => OtpFlow.signUp,
    );
    if (flow == OtpFlow.signUp) {
      if (OnboardingController.currentRole == RoleType.doctor) {
        Get.toNamed(RouteNames.doctorFillPersonalInfo);
      } else {
        Get.toNamed(RouteNames.fillPersonalInfo);
      }
    } else {
      Get.toNamed(RouteNames.newPassword);
    }
  }

  void onForgotPassword() => Get.toNamed(RouteNames.enterPhone);

  void onResetPassword() {
    Get.offNamed(
      RouteNames.success,
      arguments: const SuccessScreenArgs(
        title: 'Password Updated\nSuccessfully',
        buttonText: 'Back to Login',
        nextRoute: RouteNames.login,
      ),
    );
  }

  void onConfirmPersonalInfo() {
    Get.offAllNamed(RouteNames.patientHome);
  }

  void onLoginWithGoogle() {
    // TODO: Google sign in
  }

  void onLogin() {
    final role = Get.arguments as RoleType?;
    if (role == RoleType.doctor) {
      Get.offAllNamed(RouteNames.doctorHome);
    } else if (role == RoleType.diaspora) {
      Get.offAllNamed(RouteNames.diasporaMyAppointment);
    } else {
      Get.offAllNamed(RouteNames.patientHome);
    }
  }

  // ─── Toggles ──────────────────────────────────────────────────

  void togglePasswordVisibility() =>
      isPasswordVisible.value = !isPasswordVisible.value;

  void toggleNewPasswordVisibility() =>
      isNewPasswordVisible.value = !isNewPasswordVisible.value;

  void toggleConfirmNewPasswordVisibility() =>
      isConfirmNewPasswordVisible.value =
          !isConfirmNewPasswordVisible.value;

  void toggleConfirmPasswordVisibility() =>
      isConfirmPasswordVisible.value = !isConfirmPasswordVisible.value;

  void toggleAgreement() =>
      isAgreedToTerms.value = !isAgreedToTerms.value;

  void setCountry(String code, String name) {
    selectedCountryCode.value = code;
    selectedCountryName.value = name;
  }

  void setGender(String gender) => selectedGender.value = gender;
}
