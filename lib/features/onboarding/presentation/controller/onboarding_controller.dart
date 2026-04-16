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
  late PageController pageController;
  final currentIntroPage = 0.obs;

  static const _patientSlides = [
    OnboardingSlideEntity(
      imagePath: AppImages.careAtYourFingertips,
      title: 'Care at Your Fingertips',
      subtitle: 'Book trusted doctors anytime, anywhere —\nfast, simple, and stress-free.',
    ),
    OnboardingSlideEntity(
      imagePath: AppImages.careAtYourFingertips,
      title: 'Care at Your Fingertips',
      subtitle: 'Book trusted doctors anytime, anywhere —\nfast, simple, and stress-free.',
    ),
    OnboardingSlideEntity(
      imagePath: AppImages.bookTalkEasily,
      title: 'Find, Book & Talk Easily',
      subtitle: 'Choose your doctor, pick a time, and\nconnect smoothly — even on low internet.',
    ),
  ];

  static const _doctorSlides = [
    OnboardingSlideEntity(
      imagePath: AppImages.doctorOnboard1,
      title: 'Create Your Doctor Profile',
      subtitle: 'Create a profile with your details so patients can find you.',
    ),
    OnboardingSlideEntity(
      imagePath: AppImages.doctorOnboard2,
      title: 'Set Your Time & Respond Easily',
      subtitle: 'Set your consultation hours and handle patient messages easily in one place.',
    ),
    OnboardingSlideEntity(
      imagePath: AppImages.doctorOnboard3,
      title: 'Chat, Consult & Prescribe',
      subtitle: 'Talk to patients live, offer consultations, and quickly send prescriptions after sessions.',
    ),
  ];

  // Both static fields survive GetX controller recreation (fenix).
  static List<OnboardingSlideEntity> slides = _patientSlides;
  static RoleType? currentRole;

  @override
  void onInit() {
    super.onInit();
    pageController = PageController();
    pageController.addListener(_onPageScrolled);
  }

  @override
  void onClose() {
    pageController.removeListener(_onPageScrolled);
    pageController.dispose();
    super.onClose();
  }

  void _onPageScrolled() {
    if (!pageController.hasClients) return;
    final page = pageController.page?.round() ?? 0;
    if (page != currentIntroPage.value) {
      currentIntroPage.value = page;
    }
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
    currentRole = role;
    slides = role == RoleType.doctor ? _doctorSlides : _patientSlides;
  }

  void continueFromChooseRole() {
    if (selectedRole.value == null) return;
    // Diaspora skips onboarding intro and goes straight to login
    if (selectedRole.value == RoleType.diaspora) {
      Get.toNamed(RouteNames.login, arguments: RoleType.diaspora);
      return;
    }
    currentIntroPage.value = 0;
    // Dispose old controller and create a fresh one before the
    // new PageView is built — jumpToPage would fail here since
    // no PageView is attached yet.
    pageController.removeListener(_onPageScrolled);
    pageController.dispose();
    pageController = PageController();
    pageController.addListener(_onPageScrolled);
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
