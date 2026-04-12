enum DocumentType { labResult, prescription, other }

class UploadedDocumentEntity {
  final String id;
  final String fileName;
  final DocumentType type;
  final DateTime uploadedDate;
  final String filePath;

  const UploadedDocumentEntity({
    required this.id,
    required this.fileName,
    required this.type,
    required this.uploadedDate,
    required this.filePath,
  });

  String get typeLabel {
    switch (type) {
      case DocumentType.labResult:
        return 'Lab Result';
      case DocumentType.prescription:
        return 'Prescription';
      case DocumentType.other:
        return 'Document';
    }
  }
}
