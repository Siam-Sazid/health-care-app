import '../../domain/entities/appointment_entity.dart';

class AppointmentModel extends AppointmentEntity {
  const AppointmentModel({
    required super.id,
    required super.type,
    super.doctorName,
    super.specialty,
    super.title,
    required super.dateTime,
    super.isJoined = false,
  });
}
