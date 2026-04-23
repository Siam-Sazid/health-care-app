import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';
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

  // Loading state
  final isLoading = false.obs;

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

  // Firebase
  final _auth = FirebaseAuth.instance;
  final _googleSignIn = GoogleSignIn();
  String _verificationId = '';
  OtpFlow _currentFlow = OtpFlow.signUp;

  @override
  void onInit() {
    super.onInit();
    otpControllers = List.generate(otpLength, (_) => TextEditingController());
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

  String get otpValue => otpControllers.map((c) => c.text).join();

  void clearOtp() {
    for (final c in otpControllers) { c.clear(); }
    otpFocusNodes.first.requestFocus();
  }

  // ─── Phone OTP ────────────────────────────────────────────────

  Future<void> _sendOtp(String fullPhone, OtpFlow flow) async {
    isLoading.value = true;
    _currentFlow = flow;

    await _auth.verifyPhoneNumber(
      phoneNumber: fullPhone,
      verificationCompleted: (PhoneAuthCredential credential) async {
        // Auto-retrieval on Android — verify immediately
        await _verifyCredential(credential);
      },
      verificationFailed: (FirebaseAuthException e) {
        isLoading.value = false;
        Get.snackbar(
          'Error',
          e.message ?? 'Phone verification failed',
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      },
      codeSent: (String verificationId, int? resendToken) {
        _verificationId = verificationId;
        isLoading.value = false;
        Get.toNamed(
          RouteNames.otp,
          arguments: {'flow': flow.name},
        );
      },
      codeAutoRetrievalTimeout: (_) {},
    );
  }

  void onGetOtpSignUp() {
    if (!isAgreedToTerms.value) {
      Get.snackbar('Error', 'Please agree to the Terms & Privacy Policy',
          backgroundColor: Colors.red, colorText: Colors.white);
      return;
    }
    final phone = '${selectedDialCode.value}${phoneController.text.trim()}';
    _sendOtp(phone, OtpFlow.signUp);
  }

  void onGetOtpForgotPassword() {
    final phone =
        '${forgotSelectedDialCode.value}${forgotPhoneController.text.trim()}';
    _sendOtp(phone, OtpFlow.forgotPassword);
  }

  Future<void> onVerifyCode() async {
    if (otpValue.length < otpLength) {
      Get.snackbar('Error', 'Please enter the full OTP',
          backgroundColor: Colors.red, colorText: Colors.white);
      return;
    }

    isLoading.value = true;
    final credential = PhoneAuthProvider.credential(
      verificationId: _verificationId,
      smsCode: otpValue,
    );
    await _verifyCredential(credential);
  }

  Future<void> _verifyCredential(PhoneAuthCredential credential) async {
    try {
      await _auth.signInWithCredential(credential);

      // Firebase verified — send phone number to backend
      final phone = _currentFlow == OtpFlow.signUp
          ? '${selectedDialCode.value}${phoneController.text.trim()}'
          : '${forgotSelectedDialCode.value}${forgotPhoneController.text.trim()}';

      // TODO: call your backend with the verified phone number
      // final jwt = await _repo.signUpWithPhone(phone);
      // await CacheService().put('auth_token', jwt);

      isLoading.value = false;
      _navigateAfterOtp();
    } on FirebaseAuthException catch (e) {
      isLoading.value = false;
      Get.snackbar(
        'Invalid OTP',
        e.message ?? 'The code you entered is incorrect',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  void _navigateAfterOtp() {
    if (_currentFlow == OtpFlow.signUp) {
      if (OnboardingController.currentRole == RoleType.doctor) {
        Get.toNamed(RouteNames.doctorFillPersonalInfo);
      } else {
        Get.toNamed(RouteNames.fillPersonalInfo);
      }
    } else {
      Get.toNamed(RouteNames.newPassword);
    }
  }

  // ─── Google Sign-In ───────────────────────────────────────────

  Future<void> onLoginWithGoogle() async {
    try {
      isLoading.value = true;

      final googleUser = await _googleSignIn.signIn();
      if (googleUser == null) {
        isLoading.value = false;
        return; // user cancelled
      }

      final googleAuth = await googleUser.authentication;
      final credential = GoogleAuthProvider.credential(
        idToken: googleAuth.idToken,
        accessToken: googleAuth.accessToken,
      );

      await _auth.signInWithCredential(credential);

      final email = googleUser.email;

      // TODO: call your backend with the verified email
      // final jwt = await _repo.signUpWithGoogle(email);
      // await CacheService().put('auth_token', jwt);

      isLoading.value = false;
      _navigateAfterLogin();
    } catch (e) {
      isLoading.value = false;
      Get.snackbar('Error', 'Google sign-in failed. Please try again.',
          backgroundColor: Colors.red, colorText: Colors.white);
    }
  }

  // ─── Login ────────────────────────────────────────────────────

  Future<void> onLogin() async {
    isLoading.value = true;

    // TODO: call your backend with phone + password
    // final phone = '${selectedDialCode.value}${phoneController.text.trim()}';
    // final jwt = await _repo.login(phone, passwordController.text);
    // await CacheService().put('auth_token', jwt);

    isLoading.value = false;
    _navigateAfterLogin();
  }

  void _navigateAfterLogin() {
    final role = OnboardingController.currentRole;
    if (role == RoleType.doctor) {
      Get.offAllNamed(RouteNames.doctorHome);
    } else if (role == RoleType.diaspora) {
      Get.offAllNamed(RouteNames.diasporaMyAppointment);
    } else {
      Get.offAllNamed(RouteNames.patientHome);
    }
  }

  // ─── Other Navigation ─────────────────────────────────────────

  void goToSignUp() => Get.toNamed(RouteNames.signUp);

  void goToLogin() => Get.toNamed(RouteNames.login);

  void onForgotPassword() => Get.toNamed(RouteNames.enterPhone);

  void onResetPassword() {
    // TODO: call your backend to reset the password with the new password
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
    // TODO: call your backend to save personal info
    Get.offAllNamed(RouteNames.patientHome);
  }

  // ─── Toggles ──────────────────────────────────────────────────

  void togglePasswordVisibility() =>
      isPasswordVisible.value = !isPasswordVisible.value;

  void toggleNewPasswordVisibility() =>
      isNewPasswordVisible.value = !isNewPasswordVisible.value;

  void toggleConfirmNewPasswordVisibility() =>
      isConfirmNewPasswordVisible.value = !isConfirmNewPasswordVisible.value;

  void toggleConfirmPasswordVisibility() =>
      isConfirmPasswordVisible.value = !isConfirmPasswordVisible.value;

  void toggleAgreement() => isAgreedToTerms.value = !isAgreedToTerms.value;

  void setCountry(String code, String name) {
    selectedCountryCode.value = code;
    selectedCountryName.value = name;
  }

  void setGender(String gender) => selectedGender.value = gender;
}
