class UpcomingAppointmentEntity {
  final String id;
  final String patientName;
  final String time;
  final String date;
  final String type;

  const UpcomingAppointmentEntity({
    required this.id,
    required this.patientName,
    required this.time,
    required this.date,
    required this.type,
  });
}
