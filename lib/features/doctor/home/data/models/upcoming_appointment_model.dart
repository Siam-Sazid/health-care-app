import '../../domain/entities/upcoming_appointment_entity.dart';

class UpcomingAppointmentModel extends UpcomingAppointmentEntity {
  const UpcomingAppointmentModel({
    required super.id,
    required super.patientName,
    required super.time,
    required super.date,
    required super.type,
  });
}
