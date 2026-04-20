import '../../../doctor_detail/domain/entities/doctor_entity.dart';
import '../../domain/entities/my_appointment_entity.dart';

class MyAppointmentModel extends MyAppointmentEntity {
  const MyAppointmentModel({
    required super.id,
    required super.doctor,
    required super.dateTime,
    required super.isUpcoming,
    super.isJoined = false,
  });
}
