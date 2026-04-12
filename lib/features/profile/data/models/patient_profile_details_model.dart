import '../../domain/entities/patient_profile_details_entity.dart';

class PatientProfileDetailsModel extends PatientProfileDetailsEntity {
  const PatientProfileDetailsModel({
    required super.name,
    required super.age,
    required super.gender,
    required super.country,
    required super.countryFlag,
    required super.countryCode,
    required super.phoneNumber,
  });
}
