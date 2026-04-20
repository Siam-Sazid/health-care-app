import '../../domain/entities/doctor_appointment_entity.dart';

class DoctorAppointmentModel extends DoctorAppointmentEntity {
  const DoctorAppointmentModel({
    required super.id,
    required super.patientName,
    required super.condition,
    required super.appointmentDateTime,
    required super.status,
    super.isJoined = false,
  });
}
