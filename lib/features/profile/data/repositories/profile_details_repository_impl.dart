import '../../domain/entities/doctor_profile_details_entity.dart';
import '../../domain/entities/patient_profile_details_entity.dart';
import '../../domain/repositories/profile_details_repository.dart';
import '../models/doctor_profile_details_model.dart';
import '../models/patient_profile_details_model.dart';

class ProfileDetailsRepositoryImpl implements ProfileDetailsRepository {
  @override
  PatientProfileDetailsEntity getPatientDetails() =>
      const PatientProfileDetailsModel(
        name: 'Tamim',
        age: '23',
        gender: 'Male',
        country: 'Cameroon',
        countryFlag: '🇨🇲',
        countryCode: '+237',
        phoneNumber: '',
      );

  @override
  DoctorProfileDetailsEntity getDoctorDetails() =>
      const DoctorProfileDetailsModel(
        fullName: 'Tamim',
        email: 'alex@gmail.com',
        specialty: 'Cardiology',
        countryOfPractice: 'Cameroon',
        countryFlag: '🇨🇲',
        experience: '8',
        biography: 'About Biography',
        licenseNumber: '',
      );

  @override
  void updatePatientDetails(PatientProfileDetailsEntity entity) {
    // TODO: persist to backend
  }

  @override
  void updateDoctorDetails(DoctorProfileDetailsEntity entity) {
    // TODO: persist to backend
  }
}
