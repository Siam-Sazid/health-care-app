class DoctorProfileDetailsEntity {
  final String fullName;
  final String email;
  final String specialty;
  final String countryOfPractice;
  final String countryFlag;
  final String experience;
  final String biography;
  final String licenseNumber;

  const DoctorProfileDetailsEntity({
    required this.fullName,
    required this.email,
    required this.specialty,
    required this.countryOfPractice,
    required this.countryFlag,
    required this.experience,
    required this.biography,
    required this.licenseNumber,
  });
}
