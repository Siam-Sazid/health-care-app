import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../../core/routes/route_names.dart';
import '../../../../../core/services/media_picker_service.dart';

class DoctorRegistrationController extends GetxController {
  final _mediaPicker = Get.find<MediaPickerService>();

  // Step 1 controllers
  final fullNameController = TextEditingController();
  final emailController = TextEditingController();
  final experienceController = TextEditingController();
  final biographyController = TextEditingController();

  // Step 1 selections
  final selectedSpecialty = Rx<String?>(null);
  final selectedCountryCode = 'CM'.obs;
  final selectedCountryName = 'Cameroon'.obs;
  final selectedLanguageCode = 'GB'.obs;
  final selectedLanguageName = 'English'.obs;
  final spokenLanguages = <String>[].obs;

  // Step 2 controllers
  final licenseNumberController = TextEditingController();
  final licenseFileName = Rx<String?>(null);
  final licenseFilePath = Rx<String?>(null);

  static const specialties = [
    'Cardiology',
    'Dermatology',
    'General Practice',
    'Neurology',
    'Oncology',
    'Orthopedics',
    'Pediatrics',
    'Psychiatry',
    'Radiology',
    'Surgery',
  ];

  @override
  void onClose() {
    fullNameController.dispose();
    emailController.dispose();
    experienceController.dispose();
    biographyController.dispose();
    licenseNumberController.dispose();
    super.onClose();
  }

  void setSpecialty(String? value) => selectedSpecialty.value = value;

  void setCountry(String code, String name) {
    selectedCountryCode.value = code;
    selectedCountryName.value = name;
  }

  void setLanguage(String code, String name) {
    selectedLanguageCode.value = code;
    selectedLanguageName.value = name;
  }

  static const availableLanguages = [
    'English', 'French', 'Spanish', 'Arabic', 'Portuguese',
    'German', 'Italian', 'Chinese (Mandarin)', 'Hindi', 'Bengali',
    'Russian', 'Japanese', 'Korean', 'Turkish', 'Swahili',
    'Hausa', 'Yoruba', 'Amharic', 'Dutch', 'Polish',
  ];

  void addLanguage(String language) {
    if (!spokenLanguages.contains(language)) {
      spokenLanguages.add(language);
    }
  }

  void removeLanguage(String language) {
    spokenLanguages.remove(language);
  }

  void goToStep2() {
    Get.toNamed(RouteNames.doctorLicenseUpload);
  }

  Future<void> pickLicenseDocument() async {
    final file = await _mediaPicker.pickDocument();
    if (file == null) return;
    licenseFileName.value = file.name;
    licenseFilePath.value = file.path;
  }

  void submitRegistration() {
    Get.offNamed(
      RouteNames.doctorUnderReview,
      arguments: {
        'name': fullNameController.text.trim(),
        'email': emailController.text.trim(),
      },
    );
  }
}
