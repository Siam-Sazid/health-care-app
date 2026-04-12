import '../../domain/entities/doctor_appointment_entity.dart';
import '../../domain/repositories/doctor_appointment_repository.dart';
import '../models/doctor_appointment_model.dart';

class DoctorAppointmentRepositoryImpl implements DoctorAppointmentRepository {
  @override
  List<DoctorAppointmentEntity> getAppointments() {
    return [
      DoctorAppointmentModel(
        id: '1',
        patientName: 'Mr. John Smith',
        condition: 'Sleeping Patients',
        appointmentDateTime: DateTime(2026, 4, 2, 11, 0),
        status: DoctorAppointmentStatus.newAppointment,
      ),
      DoctorAppointmentModel(
        id: '2',
        patientName: 'Mr. John Smith',
        condition: 'Sleeping Patients',
        appointmentDateTime: DateTime(2026, 4, 2, 11, 0),
        status: DoctorAppointmentStatus.newAppointment,
      ),
      DoctorAppointmentModel(
        id: '3',
        patientName: 'Mr. John Smith',
        condition: 'Sleeping Patients',
        appointmentDateTime: DateTime(2026, 4, 2, 11, 0),
        status: DoctorAppointmentStatus.completed,
      ),
      DoctorAppointmentModel(
        id: '4',
        patientName: 'Mr. John Smith',
        condition: 'Sleeping Patients',
        appointmentDateTime: DateTime(2026, 4, 2, 11, 0),
        status: DoctorAppointmentStatus.completed,
      ),
    ];
  }

  @override
  void cancelAppointment(String id, String reason) {
    // TODO: call backend
  }
}
