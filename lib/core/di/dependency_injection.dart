import 'package:get/get.dart';
import '../services/api_service.dart';
import '../services/cache_service.dart';
import '../services/connectivity_service.dart';
import '../../features/authentication/presentation/controller/auth_controller.dart';
import '../../features/onboarding/presentation/controller/onboarding_controller.dart';

class DependencyInjection {
  DependencyInjection._();

  static Future<void> init() async {
    // Core Services
    Get.lazyPut<CacheService>(() => CacheService(), fenix: true);
    Get.lazyPut<ApiService>(() => ApiService(), fenix: true);
    Get.lazyPut<ConnectivityService>(() => ConnectivityService(), fenix: true);

    // Controllers
    Get.lazyPut<OnboardingController>(() => OnboardingController(), fenix: true);
    Get.lazyPut<AuthController>(() => AuthController(), fenix: true);
  }

  static void clear() {
    Get.deleteAll(force: true);
  }
}
