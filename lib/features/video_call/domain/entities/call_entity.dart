import '../../../patient/doctor_detail/domain/entities/doctor_entity.dart';

class CallEntity {
  final String id;
  final DoctorEntity doctor;

  const CallEntity({required this.id, required this.doctor});
}
