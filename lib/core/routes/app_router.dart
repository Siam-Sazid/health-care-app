import 'package:get/get.dart';
import 'route_names.dart';
import '../../features/patient/home/presentation/controller/patient_home_controller.dart';
import '../../features/patient/home/presentation/screens/patient_home_screen.dart';
import '../../features/patient/set_appointment/presentation/controller/set_appointment_controller.dart';
import '../../features/patient/set_appointment/presentation/screens/set_appointment_screen.dart';
import '../../features/payment/presentation/controller/payment_controller.dart';
import '../../features/payment/presentation/controller/saved_payment_controller.dart';
import '../../features/payment/presentation/screens/payment_summary_screen.dart';
import '../../features/payment/presentation/screens/payment_method_screen.dart';
import '../../features/payment/presentation/screens/saved_payment_methods_screen.dart';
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
import '../../features/video_call/presentation/controller/video_call_controller.dart';
import '../../features/video_call/presentation/screens/video_call_screen.dart';
import '../../features/video_call/presentation/screens/consultation_history_screen.dart';
import '../../features/patient/my_document/presentation/controller/my_document_controller.dart';
import '../../features/patient/my_document/presentation/screens/my_document_screen.dart';
import '../../features/patient/my_document/presentation/screens/prescription_details_screen.dart';
import '../../features/doctor/registration/presentation/controller/doctor_registration_controller.dart';
import '../../features/doctor/registration/presentation/screens/doctor_fill_personal_info_screen.dart';
import '../../features/doctor/registration/presentation/screens/doctor_license_upload_screen.dart';
import '../../features/doctor/registration/presentation/screens/doctor_under_review_screen.dart';
import '../../features/doctor/home/presentation/screens/doctor_home_screen.dart';
import '../../features/doctor/home/presentation/screens/set_schedule_screen.dart';
import '../../features/doctor/home/presentation/controller/doctor_home_controller.dart';
import '../../features/doctor/my_appointment/presentation/controller/doctor_appointment_controller.dart';
import '../../features/doctor/my_appointment/presentation/screens/doctor_appointment_screen.dart';
import '../../features/doctor/my_appointment/presentation/screens/write_prescription_screen.dart';
import '../../features/doctor/messages/presentation/controller/doctor_message_list_controller.dart';
import '../../features/doctor/messages/presentation/screens/doctor_message_list_screen.dart';
import '../../features/profile/presentation/controller/profile_controller.dart';
import '../../features/profile/presentation/screens/profile_screen.dart';
import '../../features/legal/presentation/controller/legal_controller.dart';
import '../../features/legal/presentation/screens/legal_content_screen.dart';
import '../../features/profile/presentation/controller/profile_details_controller.dart';
import '../../features/profile/presentation/screens/profile_details_screen.dart';
import '../../features/profile/presentation/controller/change_password_controller.dart';
import '../../features/profile/presentation/screens/change_password_screen.dart';
import '../../features/doctor/webinar/presentation/controller/webinar_controller.dart';
import '../../features/doctor/webinar/presentation/screens/webinar_screen.dart';
import '../../features/doctor/earning/presentation/controller/earning_controller.dart';
import '../../features/doctor/earning/presentation/screens/earning_screen.dart';
import '../../features/payment/presentation/controller/wallet_controller.dart';
import '../../features/payment/presentation/screens/wallet_screen.dart';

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
    GetPage(
      name: RouteNames.savedPaymentMethods,
      page: () => const SavedPaymentMethodsScreen(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => SavedPaymentController());
      }),
    ),
    GetPage(
      name: RouteNames.wallet,
      page: () => const WalletScreen(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => WalletController());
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
    GetPage(
      name: RouteNames.consultationHistory,
      page: () => const ConsultationHistoryScreen(),
    ),

    // ─── Diaspora ──────────────────────────────────────────────
    GetPage(
      name: RouteNames.diasporaMyAppointment,
      page: () => const MyAppointmentScreen(isDiaspora: true),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => MyAppointmentController());
      }),
      transition: Transition.noTransition,
      transitionDuration: Duration.zero,
    ),
    GetPage(
      name: RouteNames.diasporaMyDocument,
      page: () => const MyDocumentScreen(isDiaspora: true),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => MyDocumentController());
      }),
      transition: Transition.noTransition,
      transitionDuration: Duration.zero,
    ),

    // ─── Doctor Registration ───────────────────────────────────
    GetPage(
      name: RouteNames.doctorFillPersonalInfo,
      page: () => const DoctorFillPersonalInfoScreen(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => DoctorRegistrationController());
      }),
    ),
    GetPage(
      name: RouteNames.doctorLicenseUpload,
      page: () => const DoctorLicenseUploadScreen(),
    ),
    GetPage(
      name: RouteNames.doctorUnderReview,
      page: () => const DoctorUnderReviewScreen(),
    ),

    // ─── Doctor Dashboard ──────────────────────────────────────
    GetPage(
      name: RouteNames.doctorHome,
      page: () => const DoctorHomeScreen(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => DoctorHomeController());
      }),
      transition: Transition.noTransition,
      transitionDuration: Duration.zero,
    ),
    GetPage(
      name: RouteNames.setSchedule,
      page: () => const SetScheduleScreen(),
    ),
    GetPage(
      name: RouteNames.webinar,
      page: () => const WebinarScreen(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => WebinarController());
      }),
    ),
    GetPage(
      name: RouteNames.earningWithdraw,
      page: () => const EarningScreen(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => EarningController());
      }),
    ),

    // ─── Doctor My Appointment ─────────────────────────────────
    GetPage(
      name: RouteNames.doctorMyAppointment,
      page: () => const DoctorAppointmentScreen(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => DoctorAppointmentController());

      }),
      transition: Transition.noTransition,
      transitionDuration: Duration.zero,
    ),
    GetPage(
      name: RouteNames.writePrescription,
      page: () => const WritePrescriptionScreen(),
    ),

    // ─── Doctor Messages ───────────────────────────────────────
    GetPage(
      name: RouteNames.doctorMessages,
      page: () => const DoctorMessageListScreen(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => DoctorMessageListController());
      }),
      transition: Transition.noTransition,
      transitionDuration: Duration.zero,
    ),

    // ─── Profile (shared) ─────────────────────────────────────
    GetPage(
      name: RouteNames.profile,
      page: () => const ProfileScreen(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => ProfileController());
      }),
      transition: Transition.noTransition,
      transitionDuration: Duration.zero,
    ),

    // ─── Profile Details ──────────────────────────────────────
    GetPage(
      name: RouteNames.profileDetails,
      page: () => const ProfileDetailsScreen(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => ProfileDetailsController());
      }),
    ),

    // ─── Change Password ──────────────────────────────────────
    GetPage(
      name: RouteNames.changePassword,
      page: () => const ChangePasswordScreen(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => ChangePasswordController());
      }),
    ),

    // ─── Legal ────────────────────────────────────────────────
    GetPage(
      name: RouteNames.aboutUs,
      page: () => const LegalContentScreen(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => LegalController());
      }),
    ),
    GetPage(
      name: RouteNames.privacyPolicy,
      page: () => const LegalContentScreen(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => LegalController());
      }),
    ),
    GetPage(
      name: RouteNames.termsAndConditions,
      page: () => const LegalContentScreen(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => LegalController());
      }),
    ),

    // ─── My Document ───────────────────────────────────────────
    GetPage(
      name: RouteNames.myDocument,
      page: () => const MyDocumentScreen(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => MyDocumentController());
      }),
      transition: Transition.noTransition,
      transitionDuration: Duration.zero,
    ),
    GetPage(
      name: RouteNames.prescriptionDetails,
      page: () => const PrescriptionDetailsScreen(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => MyDocumentController());
      }),
    ),
  ];
}
