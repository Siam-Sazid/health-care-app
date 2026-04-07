import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../domain/entities/onboarding_slide_entity.dart';
import '../../domain/entities/role_entity.dart';
import '../../../../core/routes/route_names.dart';
import '../../../../core/utils/app_images.dart';

class OnboardingController extends GetxController {
  // Splash
  bool _splashNavigated = false;

  // Language
  final selectedCountryCode = 'GB'.obs;
  final selectedLanguageName = 'United Kingdom'.obs;

  // Role
  final selectedRole = Rxn<RoleType>();

  // Intro slides
  late final PageController pageController;
  final currentIntroPage = 0.obs;

  final slides = const [
    OnboardingSlideEntity(
      imagePath: AppImages.careAtYourFingertips,
      title: 'Care at Your Fingertips',
      subtitle:
          'Book trusted doctors anytime, anywhere —\nfast, simple, and stress-free.',
    ),
    OnboardingSlideEntity(
      imagePath: AppImages.careAtYourFingertips,
      title: 'Care at Your Fingertips',
      subtitle:
          'Book trusted doctors anytime, anywhere —\nfast, simple, and stress-free.',
    ),
    OnboardingSlideEntity(
      imagePath: AppImages.bookTalkEasily,
      title: 'Find, Book & Talk Easily',
      subtitle:
          'Choose your doctor, pick a time, and\nconnect smoothly — even on low internet.',
    ),
  ];

  @override
  void onInit() {
    super.onInit();
    pageController = PageController();
  }

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }

  // Splash
  void startSplashTimer() {
    if (_splashNavigated) return;
    _splashNavigated = true;
    Future.delayed(const Duration(seconds: 2), () {
      Get.offNamed(RouteNames.languageSelection);
    });
  }

  // Language
  void setLanguage(String countryCode, String languageName) {
    selectedCountryCode.value = countryCode;
    selectedLanguageName.value = languageName;
  }

  void continueFromLanguage() {
    Get.toNamed(RouteNames.chooseRole);
  }

  // Role
  void selectRole(RoleType role) {
    selectedRole.value = role;
  }

  void continueFromChooseRole() {
    if (selectedRole.value == null) return;
    Get.offAllNamed(RouteNames.onboardingIntro);
  }

  // Intro
  void onIntroPageChanged(int index) {
    currentIntroPage.value = index;
  }

  void onSignIn() {
    Get.toNamed(RouteNames.login, arguments: selectedRole.value);
  }

  void onCreateAccount() {
    Get.toNamed(RouteNames.signUp);
  }

  void closeIntro() {
    Get.toNamed(RouteNames.login, arguments: selectedRole.value);
  }
}
