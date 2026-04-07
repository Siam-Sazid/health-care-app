enum AppointmentType { doctor, reminder }

class AppointmentEntity {
  final String id;
  final AppointmentType type;
  final String? doctorName;
  final String? specialty;
  final String? title;
  final DateTime dateTime;

  const AppointmentEntity({
    required this.id,
    required this.type,
    this.doctorName,
    this.specialty,
    this.title,
    required this.dateTime,
  });
}
