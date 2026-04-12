import 'package:get/get.dart';
import '../../../../core/routes/route_names.dart';
import '../../../onboarding/domain/entities/role_entity.dart';
import '../../../onboarding/presentation/controller/onboarding_controller.dart';
import '../../data/repositories/profile_repository_impl.dart';
import '../../domain/entities/profile_entity.dart';
import '../../../legal/presentation/controller/legal_controller.dart';

class ProfileController extends GetxController {
  final currentNavIndex = 3.obs;

  final _repo = ProfileRepositoryImpl();
  late final Rx<ProfileEntity> profile;

  bool get isDoctor => OnboardingController.currentRole == RoleType.doctor;

  @override
  void onInit() {
    super.onInit();
    profile = Rx<ProfileEntity>(_repo.getProfile());
  }

  void onNavTapped(int index) {
    if (index == currentNavIndex.value) return;
    currentNavIndex.value = index;
    if (isDoctor) {
      switch (index) {
        case 0:
          Get.offNamed(RouteNames.doctorHome);
          break;
        case 1:
          Get.offNamed(RouteNames.doctorMyAppointment);
          break;
        case 2:
          Get.offNamed(RouteNames.doctorMessages);
          break;
        default:
          break;
      }
    } else {
      switch (index) {
        case 0:
          Get.offNamed(RouteNames.patientHome);
          break;
        case 1:
          Get.offNamed(RouteNames.myAppointment);
          break;
        case 2:
          Get.offNamed(RouteNames.myDocument);
          break;
        default:
          break;
      }
    }
  }

  void onEdit() => Get.toNamed(RouteNames.profileDetails);

  // Patient-only
  void onFamilyMember() {}
  void onPaymentMethod() => Get.toNamed(RouteNames.paymentMethod);

  // Doctor-only
  void onMyWallet() {}
  void onWebinar() {}

  // Common
  void onChangePassword() => Get.toNamed(RouteNames.newPassword);
  void onAboutUs() => Get.toNamed(RouteNames.aboutUs, arguments: LegalType.aboutUs);
  void onTermsAndConditions() => Get.toNamed(RouteNames.termsAndConditions, arguments: LegalType.termsAndConditions);
  void onPrivacyPolicy() => Get.toNamed(RouteNames.privacyPolicy, arguments: LegalType.privacyPolicy);
  void onLanguage() => Get.toNamed(RouteNames.languageSelection);

  void onLogout() {
    Get.offAllNamed(RouteNames.languageSelection);
  }
}
