import 'package:get/get.dart';
import '../../../../../core/services/media_picker_service.dart';
import '../../data/models/uploaded_document_model.dart';
import '../../data/repositories/my_document_repository_impl.dart';
import '../../domain/entities/uploaded_document_entity.dart';
import '../../domain/entities/vault_prescription_entity.dart';

class MyDocumentController extends GetxController {
  final _repository = MyDocumentRepositoryImpl();
  final _mediaPicker = Get.find<MediaPickerService>();

  final selectedTab = 0.obs;
  final uploadedDocuments = <UploadedDocumentEntity>[].obs;
  final vaultPrescriptions = <VaultPrescriptionEntity>[].obs;
  final selectedFileName = Rx<String?>(null);

  @override
  void onInit() {
    super.onInit();
    _loadData();
  }

  void selectTab(int index) => selectedTab.value = index;

  Future<void> _loadData() async {
    uploadedDocuments.assignAll(await _repository.getUploadedDocuments());
    vaultPrescriptions.assignAll(await _repository.getVaultPrescriptions());
  }

  /// Opens the file/document picker (PDF, DOC, images).
  Future<void> pickAttachment() async {
    final file = await _mediaPicker.pickDocument();
    if (file == null) return;
    selectedFileName.value = file.name;
    final doc = UploadedDocumentModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      fileName: file.name,
      type: _inferType(file.name),
      uploadedDate: DateTime.now(),
      filePath: file.path,
    );
    uploadedDocuments.add(doc);
    selectedFileName.value = null;
  }

  /// Opens the device camera and captures an image.
  Future<void> captureFromCamera() async {
    final file = await _mediaPicker.pickFromCamera();
    if (file == null) return;
    final doc = UploadedDocumentModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      fileName: file.name,
      type: DocumentType.other,
      uploadedDate: DateTime.now(),
      filePath: file.path,
    );
    uploadedDocuments.add(doc);
  }

  Future<void> deleteDocument(String id) async {
    await _repository.deleteDocument(id);
    uploadedDocuments.removeWhere((d) => d.id == id);
  }

  void viewDocument(UploadedDocumentEntity document) {
    // Wire up a document viewer (e.g., open_filex) here
  }

  void onPrescriptionTapped(VaultPrescriptionEntity prescription) {
    Get.toNamed('/prescription-details', arguments: prescription);
  }

  void downloadPrescription(VaultPrescriptionEntity prescription) {
    // Wire up download / share logic here
  }

  DocumentType _inferType(String fileName) {
    final ext = fileName.split('.').last.toLowerCase();
    if (ext == 'pdf' || ext == 'doc' || ext == 'docx') {
      return DocumentType.prescription;
    }
    return DocumentType.labResult;
  }
}
