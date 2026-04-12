import '../../../patient/doctor_detail/domain/entities/doctor_entity.dart';
import '../../domain/entities/call_entity.dart';

class CallModel extends CallEntity {
  const CallModel({required super.id, required super.doctor});

  factory CallModel.fromEntity(CallEntity entity) =>
      CallModel(id: entity.id, doctor: entity.doctor);

  factory CallModel.fromDoctor(DoctorEntity doctor) =>
      CallModel(id: doctor.id, doctor: doctor);
}
