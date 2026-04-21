import 'package:get/get.dart';
import '../../../../../shared/dialogs/logout_dialog.dart';
import '../../../../core/routes/route_names.dart';
import '../../../onboarding/domain/entities/role_entity.dart';
import '../../../onboarding/presentation/controller/onboarding_controller.dart';
import '../../../patient/family/data/models/family_member_model.dart';
import '../../../patient/family/domain/entities/family_member_entity.dart';
import '../../../patient/family/presentation/widgets/select_family_member_dialog.dart';
import '../../data/repositories/profile_repository_impl.dart';
import '../../domain/entities/profile_entity.dart';
import '../../../legal/presentation/controller/legal_controller.dart';

class ProfileController extends GetxController {
  final currentNavIndex = 3.obs;

  final _repo = ProfileRepositoryImpl();
  late final Rx<ProfileEntity> profile;

  // Family members
  final familyMembers = <FamilyMemberEntity>[].obs;
  final selectedMember = Rx<FamilyMemberEntity?>(null);

  bool get isDoctor   => OnboardingController.currentRole == RoleType.doctor;
  bool get isDiaspora => OnboardingController.currentRole == RoleType.diaspora;

  @override
  void onInit() {
    super.onInit();
    profile = Rx<ProfileEntity>(_repo.getProfile());
    _loadDefaultFamilyMembers();
  }

  void _loadDefaultFamilyMembers() {
    final self = FamilyMemberModel(
      id: '1',
      name: 'Tamim',
      mobile: '+9901223333',
      email: 'tamim@gmail.com',
      age: 23,
      relationship: 'Self',
    );
    familyMembers.add(self);
    selectedMember.value = self;
  }

  void onNavTapped(int index) {
    if (index == currentNavIndex.value) return;
    currentNavIndex.value = index;
    if (isDoctor) {
      switch (index) {
        case 0: Get.offNamed(RouteNames.doctorHome); break;
        case 1: Get.offNamed(RouteNames.doctorMyAppointment); break;
        case 2: Get.offNamed(RouteNames.doctorMessages); break;
        default: break;
      }
    } else if (isDiaspora) {
      switch (index) {
        case 0: Get.offNamed(RouteNames.diasporaMyAppointment); break;
        case 1: Get.offNamed(RouteNames.diasporaMyDocument); break;
        default: break;
      }
    } else {
      switch (index) {
        case 0: Get.offNamed(RouteNames.patientHome); break;
        case 1: Get.offNamed(RouteNames.myAppointment); break;
        case 2: Get.offNamed(RouteNames.myDocument); break;
        default: break;
      }
    }
  }

  void onEdit() => Get.toNamed(RouteNames.profileDetails);

  // Patient-only
  void onFamilyMember() {
    Get.dialog(SelectFamilyMemberDialog(
      familyMembers: familyMembers,
      selectedMember: selectedMember,
      onConfirm: _confirmMember,
      onRemove: _removeFamilyMember,
      onCreated: _addFamilyMember,
    ));
  }

  void _confirmMember(FamilyMemberEntity member) {
    selectedMember.value = member;
    Get.back();
  }

  void _addFamilyMember(FamilyMemberEntity member) {
    familyMembers.add(member);
    selectedMember.value = member;
  }

  void _removeFamilyMember(String id) {
    familyMembers.removeWhere((m) => m.id == id);
    if (selectedMember.value?.id == id) {
      selectedMember.value =
          familyMembers.isNotEmpty ? familyMembers.first : null;
    }
  }

  void onPaymentMethod() => Get.toNamed(RouteNames.savedPaymentMethods);

  // Doctor-only
  void onMyWallet() => Get.toNamed(RouteNames.wallet);
  void onWebinar() => Get.toNamed(RouteNames.webinar);

  // Common
  void onChangePassword() => Get.toNamed(RouteNames.changePassword);
  void onAboutUs() => Get.toNamed(RouteNames.aboutUs, arguments: LegalType.aboutUs);
  void onTermsAndConditions() => Get.toNamed(RouteNames.termsAndConditions, arguments: LegalType.termsAndConditions);
  void onPrivacyPolicy() => Get.toNamed(RouteNames.privacyPolicy, arguments: LegalType.privacyPolicy);
  void onLanguage() => Get.toNamed(RouteNames.languageSelection);

  void onLogout() {
    Get.dialog(LogoutDialog(onConfirm: _confirmLogout));
  }

  void _confirmLogout() {
    Get.back();
    Get.offAllNamed(RouteNames.languageSelection);
  }
}
