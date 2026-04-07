import 'package:get/get.dart';
import 'route_names.dart';
import '../../features/authentication/presentation/screens/enter_phone_screen.dart';
import '../../features/authentication/presentation/screens/fill_personal_info_screen.dart';
import '../../features/authentication/presentation/screens/login_screen.dart';
import '../../features/authentication/presentation/screens/new_password_screen.dart';
import '../../features/authentication/presentation/screens/otp_screen.dart';
import '../../features/authentication/presentation/screens/sign_up_screen.dart';
import '../../features/onboarding/presentation/screens/choose_role_screen.dart';
import '../../features/onboarding/presentation/screens/language_selection_screen.dart';
import '../../features/onboarding/presentation/screens/onboarding_intro_screen.dart';
import '../../features/onboarding/presentation/screens/splash_screen.dart';
import '../../shared/screens/success_screen.dart';

class AppRouter {
  AppRouter._();

  static final routes = [
    // ─── Onboarding ───────────────────────────────────────────
    GetPage(
      name: RouteNames.splash,
      page: () => const SplashScreen(),
    ),
    GetPage(
      name: RouteNames.languageSelection,
      page: () => const LanguageSelectionScreen(),
    ),
    GetPage(
      name: RouteNames.chooseRole,
      page: () => const ChooseRoleScreen(),
    ),
    GetPage(
      name: RouteNames.onboardingIntro,
      page: () => const OnboardingIntroScreen(),
    ),

    // ─── Authentication ───────────────────────────────────────
    GetPage(
      name: RouteNames.login,
      page: () => const LoginScreen(),
    ),
    GetPage(
      name: RouteNames.signUp,
      page: () => const SignUpScreen(),
    ),
    GetPage(
      name: RouteNames.otp,
      page: () => const OtpScreen(),
    ),
    GetPage(
      name: RouteNames.enterPhone,
      page: () => const EnterPhoneScreen(),
    ),
    GetPage(
      name: RouteNames.newPassword,
      page: () => const NewPasswordScreen(),
    ),
    GetPage(
      name: RouteNames.fillPersonalInfo,
      page: () => const FillPersonalInfoScreen(),
    ),
    GetPage(
      name: RouteNames.success,
      page: () => const SuccessScreen(),
    ),
  ];
}
