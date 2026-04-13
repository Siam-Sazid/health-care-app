import '../../domain/entities/consultation_entity.dart';

class ConsultationModel extends ConsultationEntity {
  const ConsultationModel({
    required super.id,
    required super.patientName,
    required super.date,
    required super.amount,
    required super.status,
  });
}
