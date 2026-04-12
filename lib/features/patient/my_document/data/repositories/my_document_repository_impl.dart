import '../../domain/entities/uploaded_document_entity.dart';
import '../../domain/entities/vault_prescription_entity.dart';
import '../../domain/repositories/my_document_repository.dart';
import '../models/medication_model.dart';
import '../models/uploaded_document_model.dart';
import '../models/vault_prescription_model.dart';

class MyDocumentRepositoryImpl implements MyDocumentRepository {
  final _uploadedDocuments = <UploadedDocumentEntity>[
    UploadedDocumentModel(
      id: '1',
      fileName: 'image (7).png',
      type: DocumentType.labResult,
      uploadedDate: DateTime(2026, 4, 3),
      filePath: '',
    ),
  ];

  @override
  Future<List<UploadedDocumentEntity>> getUploadedDocuments() async {
    return List.unmodifiable(_uploadedDocuments);
  }

  @override
  Future<List<VaultPrescriptionEntity>> getVaultPrescriptions() async {
    return [
      VaultPrescriptionModel(
        id: 'RX-784875',
        title: 'Digital Prescription 01',
        prescribedBy: 'Dr. Kwame Mensah',
        specialty: 'Pediatrician',
        prescribedDate: DateTime(2026, 3, 31),
        diagnosis: 'Upper Respiratory Tract Infection',
        isActive: true,
        medications: const [
          MedicationModel(
            name: 'Amoxicillin 500mg',
            duration: '7 days',
            dosage: '1 capsule',
            frequency: '3 times daily',
            instructions: 'Take with food',
          ),
          MedicationModel(
            name: 'Ibuprofen 400mg',
            duration: '5 days',
            dosage: '1 tablet',
            frequency: 'As needed (max 3 times daily)',
            instructions: 'Take with food or milk',
          ),
        ],
      ),
      VaultPrescriptionModel(
        id: 'RX-784876',
        title: 'Digital Prescription 02',
        prescribedBy: 'Dr. Kwame Mensah',
        specialty: 'Pediatrician',
        prescribedDate: DateTime(2026, 3, 28),
        diagnosis: 'Seasonal Allergies',
        isActive: false,
        medications: const [],
      ),
      VaultPrescriptionModel(
        id: 'RX-784877',
        title: 'Digital Prescription 03',
        prescribedBy: 'Dr. Kwame Mensah',
        specialty: 'Pediatrician',
        prescribedDate: DateTime(2026, 3, 20),
        diagnosis: 'Hypertension',
        isActive: false,
        medications: const [],
      ),
      VaultPrescriptionModel(
        id: 'RX-784878',
        title: 'Digital Prescription 04',
        prescribedBy: 'Dr. Kwame Mensah',
        specialty: 'Pediatrician',
        prescribedDate: DateTime(2026, 3, 15),
        diagnosis: 'Type 2 Diabetes',
        isActive: false,
        medications: const [],
      ),
      VaultPrescriptionModel(
        id: 'RX-784879',
        title: 'Digital Prescription 05',
        prescribedBy: 'Dr. Kwame Mensah',
        specialty: 'Pediatrician',
        prescribedDate: DateTime(2026, 3, 10),
        diagnosis: 'Vitamin D Deficiency',
        isActive: false,
        medications: const [],
      ),
    ];
  }

  @override
  Future<void> deleteDocument(String id) async {
    _uploadedDocuments.removeWhere((d) => d.id == id);
  }
}
