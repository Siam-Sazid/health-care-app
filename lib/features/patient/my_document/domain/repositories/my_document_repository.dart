import '../entities/uploaded_document_entity.dart';
import '../entities/vault_prescription_entity.dart';

abstract class MyDocumentRepository {
  Future<List<UploadedDocumentEntity>> getUploadedDocuments();
  Future<List<VaultPrescriptionEntity>> getVaultPrescriptions();
  Future<void> deleteDocument(String id);
}
