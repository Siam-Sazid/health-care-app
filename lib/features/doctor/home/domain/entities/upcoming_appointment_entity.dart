class UpcomingAppointmentEntity {
  final String id;
  final String patientName;
  final String condition;
  final DateTime dateTime;
  final bool isJoined;

  const UpcomingAppointmentEntity({
    required this.id,
    required this.patientName,
    required this.condition,
    required this.dateTime,
    this.isJoined = false,
  });
}
