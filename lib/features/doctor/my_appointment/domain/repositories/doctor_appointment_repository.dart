import '../entities/doctor_appointment_entity.dart';

abstract class DoctorAppointmentRepository {
  List<DoctorAppointmentEntity> getAppointments();
  void cancelAppointment(String id, String reason);
}
