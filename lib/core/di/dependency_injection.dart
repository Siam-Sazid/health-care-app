import 'package:get/get.dart';
import '../services/api_service.dart';
import '../services/cache_service.dart';
import '../services/connectivity_service.dart';
import '../services/media_picker_service.dart';
import '../../features/authentication/presentation/controller/auth_controller.dart';
import '../../features/onboarding/presentation/controller/onboarding_controller.dart';
import '../../features/patient/home/presentation/controller/patient_home_controller.dart';
import '../../features/patient/appointment_category/presentation/controller/appointment_category_controller.dart';
import '../../features/patient/appointment_doctor_list/presentation/controller/appointment_doctor_list_controller.dart';
import '../../features/patient/set_appointment/presentation/controller/set_appointment_controller.dart';
import '../../features/payment/presentation/controller/payment_controller.dart';

class DependencyInjection {
  DependencyInjection._();

  static Future<void> init() async {
    // Core Services
    Get.lazyPut<CacheService>(() => CacheService(), fenix: true);
    Get.lazyPut<ApiService>(() => ApiService(), fenix: true);
    Get.lazyPut<ConnectivityService>(() => ConnectivityService(), fenix: true);
    Get.lazyPut<MediaPickerService>(() => MediaPickerService(), fenix: true);

    // Controllers
    Get.lazyPut<OnboardingController>(() => OnboardingController(), fenix: true);
    Get.lazyPut<AuthController>(() => AuthController(), fenix: true);
    Get.lazyPut<PatientHomeController>(() => PatientHomeController(), fenix: true);
    Get.lazyPut<AppointmentCategoryController>(() => AppointmentCategoryController(), fenix: true);
    Get.lazyPut<AppointmentDoctorListController>(() => AppointmentDoctorListController(), fenix: true);
    Get.lazyPut<SetAppointmentController>(() => SetAppointmentController(), fenix: true);
    Get.lazyPut<PaymentController>(() => PaymentController(), fenix: true);
  }

  static void clear() {
    Get.deleteAll(force: true);
  }
}
