enum DoctorAppointmentStatus { newAppointment, completed }

class DoctorAppointmentEntity {
  final String id;
  final String patientName;
  final String condition;
  final DateTime appointmentDateTime;
  final DoctorAppointmentStatus status;
  final bool isJoined;

  const DoctorAppointmentEntity({
    required this.id,
    required this.patientName,
    required this.condition,
    required this.appointmentDateTime,
    required this.status,
    this.isJoined = false,
  });
}
