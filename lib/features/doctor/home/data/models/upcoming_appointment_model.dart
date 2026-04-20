import '../../domain/entities/upcoming_appointment_entity.dart';

class UpcomingAppointmentModel extends UpcomingAppointmentEntity {
  const UpcomingAppointmentModel({
    required super.id,
    required super.patientName,
    required super.condition,
    required super.dateTime,
    super.isJoined = false,
  });
}
