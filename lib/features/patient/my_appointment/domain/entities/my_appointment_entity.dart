import '../../../doctor_detail/domain/entities/doctor_entity.dart';

class MyAppointmentEntity {
  final String id;
  final DoctorEntity doctor;
  final DateTime dateTime;
  final bool isUpcoming;

  const MyAppointmentEntity({
    required this.id,
    required this.doctor,
    required this.dateTime,
    required this.isUpcoming,
  });
}
