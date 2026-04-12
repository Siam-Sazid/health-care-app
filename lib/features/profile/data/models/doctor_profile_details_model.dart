import '../../domain/entities/doctor_profile_details_entity.dart';

class DoctorProfileDetailsModel extends DoctorProfileDetailsEntity {
  const DoctorProfileDetailsModel({
    required super.fullName,
    required super.email,
    required super.specialty,
    required super.countryOfPractice,
    required super.countryFlag,
    required super.experience,
    required super.biography,
    required super.licenseNumber,
  });
}
