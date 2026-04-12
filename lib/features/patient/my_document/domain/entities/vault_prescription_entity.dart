import 'medication_entity.dart';

class VaultPrescriptionEntity {
  final String id;
  final String title;
  final String prescribedBy;
  final String specialty;
  final DateTime prescribedDate;
  final String diagnosis;
  final List<MedicationEntity> medications;
  final bool isActive;

  const VaultPrescriptionEntity({
    required this.id,
    required this.title,
    required this.prescribedBy,
    required this.specialty,
    required this.prescribedDate,
    required this.diagnosis,
    required this.medications,
    required this.isActive,
  });
}
