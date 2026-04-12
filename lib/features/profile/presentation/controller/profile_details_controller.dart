import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../onboarding/domain/entities/role_entity.dart';
import '../../../onboarding/presentation/controller/onboarding_controller.dart';
import '../../data/repositories/profile_details_repository_impl.dart';

class CountryOption {
  final String flag;
  final String name;
  final String code;

  const CountryOption(this.flag, this.name, this.code);
}

class ProfileDetailsController extends GetxController {
  final _repo = ProfileDetailsRepositoryImpl();

  bool get isDoctor => OnboardingController.currentRole == RoleType.doctor;

  // ── Patient fields ────────────────────────────────────────────
  final nameController = TextEditingController();
  final ageController = TextEditingController();
  final selectedGender = 'Male'.obs;
  final phoneController = TextEditingController();

  // ── Doctor fields ─────────────────────────────────────────────
  final fullNameController = TextEditingController();
  final emailController = TextEditingController();
  final selectedSpecialty = 'Cardiology'.obs;
  final experienceController = TextEditingController();
  final biographyController = TextEditingController();
  final licenseNumberController = TextEditingController();

  // ── Shared ────────────────────────────────────────────────────
  final selectedCountry = Rx<CountryOption>(
    const CountryOption('🇨🇲', 'Cameroon', '+237'),
  );

  static const genderOptions = ['Male', 'Female', 'Other'];

  static const specialtyOptions = [
    'Cardiology',
    'Dermatology',
    'General Physician',
    'Neurology',
    'Orthopedics',
    'Pediatrics',
    'Psychiatry',
    'Surgery',
  ];

  static const countryOptions = [
    CountryOption('🇨🇲', 'Cameroon', '+237'),
    CountryOption('🇿🇦', 'South Africa', '+27'),
    CountryOption('🇳🇬', 'Nigeria', '+234'),
    CountryOption('🇬🇭', 'Ghana', '+233'),
    CountryOption('🇺🇸', 'USA', '+1'),
    CountryOption('🇬🇧', 'UK', '+44'),
    CountryOption('🇮🇳', 'India', '+91'),
    CountryOption('🇧🇩', 'Bangladesh', '+880'),
  ];

  @override
  void onInit() {
    super.onInit();
    if (isDoctor) {
      final d = _repo.getDoctorDetails();
      fullNameController.text = d.fullName;
      emailController.text = d.email;
      selectedSpecialty.value = d.specialty;
      selectedCountry.value = countryOptions.firstWhere(
        (c) => c.name == d.countryOfPractice,
        orElse: () => countryOptions.first,
      );
      experienceController.text = d.experience;
      biographyController.text = d.biography;
      licenseNumberController.text = d.licenseNumber;
    } else {
      final p = _repo.getPatientDetails();
      nameController.text = p.name;
      ageController.text = p.age;
      selectedGender.value = p.gender;
      selectedCountry.value = countryOptions.firstWhere(
        (c) => c.name == p.country,
        orElse: () => countryOptions.first,
      );
      phoneController.text = p.phoneNumber;
    }
  }

  @override
  void onClose() {
    nameController.dispose();
    ageController.dispose();
    phoneController.dispose();
    fullNameController.dispose();
    emailController.dispose();
    experienceController.dispose();
    biographyController.dispose();
    licenseNumberController.dispose();
    super.onClose();
  }

  void onGenderSelected(String gender) => selectedGender.value = gender;
  void onSpecialtySelected(String specialty) =>
      selectedSpecialty.value = specialty;
  void onCountrySelected(CountryOption country) =>
      selectedCountry.value = country;

  void onPickAvatar() {
    // TODO: image picker
  }

  void onUpdateProfile() {
    Get.back();
  }
}
