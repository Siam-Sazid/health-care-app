import 'package:get/get.dart';
import 'route_names.dart';
import '../../features/patient/home/presentation/controller/patient_home_controller.dart';
import '../../features/patient/home/presentation/screens/patient_home_screen.dart';
import '../../features/patient/set_appointment/presentation/controller/set_appointment_controller.dart';
import '../../features/patient/set_appointment/presentation/screens/set_appointment_screen.dart';
import '../../features/payment/presentation/controller/payment_controller.dart';
import '../../features/payment/presentation/screens/payment_summary_screen.dart';
import '../../features/payment/presentation/screens/payment_method_screen.dart';
import '../../features/patient/appointment_category/presentation/controller/appointment_category_controller.dart';
import '../../features/patient/appointment_category/presentation/screens/appointment_category_screen.dart';
import '../../features/patient/appointment_doctor_list/presentation/controller/appointment_doctor_list_controller.dart';
import '../../features/patient/appointment_doctor_list/presentation/screens/appointment_doctor_list_screen.dart';
import '../../features/patient/doctor_detail/presentation/screens/doctor_detail_screen.dart';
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
import '../../features/message/presentation/screens/chat_screen.dart';
import '../../features/message/presentation/controller/message_controller.dart';
import '../../features/patient/lab_test/presentation/screens/lab_category_screen.dart';
import '../../features/patient/lab_test/presentation/screens/lab_test_list_screen.dart';
import '../../features/patient/lab_test/presentation/screens/lab_booking_card_screen.dart';
import '../../features/patient/lab_test/presentation/screens/lab_checkout_screen.dart';
import '../../features/patient/lab_test/presentation/controller/lab_test_controller.dart';
import '../../features/patient/prescription/presentation/controller/prescription_controller.dart';
import '../../features/patient/prescription/presentation/screens/prescription_screen.dart';
import '../../features/patient/emergency/presentation/controller/emergency_controller.dart';
import '../../features/patient/emergency/presentation/screens/emergency_help_screen.dart';
import '../../features/patient/emergency/presentation/screens/ambulance_list_screen.dart';
import '../../features/patient/my_appointment/presentation/controller/my_appointment_controller.dart';
import '../../features/patient/my_appointment/presentation/screens/my_appointment_screen.dart';
import '../../features/patient/video_call/presentation/controller/video_call_controller.dart';
import '../../features/patient/video_call/presentation/screens/video_call_screen.dart';

class AppRouter {
  AppRouter._();

  static final routes = [
    // ─── Patient ──────────────────────────────────────────────
    GetPage(
      name: RouteNames.patientHome,
      page: () => const PatientHomeScreen(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => PatientHomeController());
      }),
    ),
    GetPage(
      name: RouteNames.appointmentCategory,
      page: () => const AppointmentCategoryScreen(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => AppointmentCategoryController());
      }),
    ),
    GetPage(
      name: RouteNames.appointmentDoctorList,
      page: () => const AppointmentDoctorListScreen(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => AppointmentDoctorListController());
      }),
    ),
    GetPage(
      name: RouteNames.doctorDetail,
      page: () => const DoctorDetailScreen(),
    ),
    GetPage(
      name: RouteNames.setAppointment,
      page: () => const SetAppointmentScreen(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => SetAppointmentController());
      }),
    ),

    // ─── Payment ──────────────────────────────────────────────
    GetPage(
      name: RouteNames.paymentSummary,
      page: () => const PaymentSummaryScreen(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => PaymentController());
      }),
    ),
    GetPage(
      name: RouteNames.paymentMethod,
      page: () => const PaymentMethodScreen(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => PaymentController());
      }),
    ),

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

    // ─── Message ──────────────────────────────────────────────
    GetPage(
      name: RouteNames.chat,
      page: () => const ChatScreen(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => MessageController());
      }),
    ),

    // ─── Lab Test ─────────────────────────────────────────────
    GetPage(
      name: RouteNames.labCategory,
      page: () => const LabCategoryScreen(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => LabTestController());
      }),
    ),
    GetPage(
      name: RouteNames.labTestList,
      page: () => const LabTestListScreen(),
    ),
    GetPage(
      name: RouteNames.labBookingCard,
      page: () => const LabBookingCardScreen(),
    ),
    GetPage(
      name: RouteNames.labCheckout,
      page: () => const LabCheckoutScreen(),
    ),

    // ─── Prescription ─────────────────────────────────────────
    GetPage(
      name: RouteNames.prescription,
      page: () => const PrescriptionScreen(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => PrescriptionController());
      }),
    ),

    // ─── Emergency ────────────────────────────────────────────
    GetPage(
      name: RouteNames.emergencyHelp,
      page: () => const EmergencyHelpScreen(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => EmergencyController());
      }),
    ),
    GetPage(
      name: RouteNames.ambulanceList,
      page: () => const AmbulanceListScreen(),
    ),

    // ─── My Appointment ───────────────────────────────────────
    GetPage(
      name: RouteNames.myAppointment,
      page: () => const MyAppointmentScreen(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => MyAppointmentController());
      }),
      transition: Transition.noTransition,
      transitionDuration: Duration.zero,
    ),

    // ─── Video Call ────────────────────────────────────────────
    GetPage(
      name: RouteNames.videoCall,
      page: () => const VideoCallScreen(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => VideoCallController());
      }),
    ),
  ];
}
