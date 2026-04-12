import '../entities/patient_profile_details_entity.dart';
import '../entities/doctor_profile_details_entity.dart';

abstract class ProfileDetailsRepository {
  PatientProfileDetailsEntity getPatientDetails();
  DoctorProfileDetailsEntity getDoctorDetails();
  void updatePatientDetails(PatientProfileDetailsEntity entity);
  void updateDoctorDetails(DoctorProfileDetailsEntity entity);
}
