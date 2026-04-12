import '../../domain/entities/uploaded_document_entity.dart';

class UploadedDocumentModel extends UploadedDocumentEntity {
  const UploadedDocumentModel({
    required super.id,
    required super.fileName,
    required super.type,
    required super.uploadedDate,
    required super.filePath,
  });

  factory UploadedDocumentModel.fromJson(Map<String, dynamic> json) {
    return UploadedDocumentModel(
      id: json['id'] as String,
      fileName: json['file_name'] as String,
      type: DocumentType.values.firstWhere(
        (e) => e.name == json['type'],
        orElse: () => DocumentType.other,
      ),
      uploadedDate: DateTime.parse(json['uploaded_date'] as String),
      filePath: json['file_path'] as String,
    );
  }
}
