import '../../domain/entities/vault_prescription_entity.dart';
import 'medication_model.dart';

class VaultPrescriptionModel extends VaultPrescriptionEntity {
  const VaultPrescriptionModel({
    required super.id,
    required super.title,
    required super.prescribedBy,
    required super.specialty,
    required super.prescribedDate,
    required super.diagnosis,
    required super.medications,
    required super.isActive,
  });

  factory VaultPrescriptionModel.fromJson(Map<String, dynamic> json) {
    return VaultPrescriptionModel(
      id: json['id'] as String,
      title: json['title'] as String,
      prescribedBy: json['prescribed_by'] as String,
      specialty: json['specialty'] as String,
      prescribedDate: DateTime.parse(json['prescribed_date'] as String),
      diagnosis: json['diagnosis'] as String,
      medications: (json['medications'] as List)
          .map((m) => MedicationModel.fromJson(m as Map<String, dynamic>))
          .toList(),
      isActive: json['is_active'] as bool,
    );
  }
}
