import '../../domain/entities/prescription_entity.dart';

class PrescriptionModel extends PrescriptionEntity {
  const PrescriptionModel({
    super.attachmentPath,
    super.remarks,
  });

  factory PrescriptionModel.fromJson(Map<String, dynamic> json) {
    return PrescriptionModel(
      attachmentPath: json['attachment_path'] as String?,
      remarks: json['remarks'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
        'attachment_path': attachmentPath,
        'remarks': remarks,
      };
}
