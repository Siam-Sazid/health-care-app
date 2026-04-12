import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../../core/routes/route_names.dart';
import '../../../../../features/patient/my_document/domain/entities/medication_entity.dart';
import '../../data/repositories/doctor_appointment_repository_impl.dart';
import '../../domain/entities/doctor_appointment_entity.dart';

class DoctorAppointmentController extends GetxController {
  final _repo = DoctorAppointmentRepositoryImpl();

  final selectedTab = 0.obs;
  final appointments = <DoctorAppointmentEntity>[].obs;
  final currentNavIndex = 1.obs;

  // Cancel
  final cancelReasonController = TextEditingController();

  // Write Prescription
  final prescriptions = <MedicationEntity>[].obs;
  final isAddingMedicine = false.obs;
  final medicineNameController = TextEditingController();
  final durationController = TextEditingController();
  final dailyDoseController = TextEditingController();
  final instructionsController = TextEditingController();

  List<DoctorAppointmentEntity> get newAppointments =>
      appointments.where((a) => a.status == DoctorAppointmentStatus.newAppointment).toList();

  List<DoctorAppointmentEntity> get completedAppointments =>
      appointments.where((a) => a.status == DoctorAppointmentStatus.completed).toList();

  @override
  void onInit() {
    super.onInit();
    appointments.addAll(_repo.getAppointments());
    _loadMockPrescriptions();
  }

  void _loadMockPrescriptions() {
    prescriptions.addAll([
      const MedicationEntity(
        name: 'Amoxicillin 500mg',
        duration: '7 days',
        dosage: '1 capsule',
        frequency: '3 times daily',
        instructions: 'Take with food',
      ),
      const MedicationEntity(
        name: 'Ibuprofen 400mg',
        duration: '5 days',
        dosage: '1 tablet',
        frequency: 'As needed (max 3 times daily)',
        instructions: 'Take with food or milk',
      ),
    ]);
  }

  @override
  void onClose() {
    cancelReasonController.dispose();
    medicineNameController.dispose();
    durationController.dispose();
    dailyDoseController.dispose();
    instructionsController.dispose();
    super.onClose();
  }

  void selectTab(int index) => selectedTab.value = index;

  void onNavTapped(int index) {
    if (index == currentNavIndex.value) return;
    currentNavIndex.value = index;
    switch (index) {
      case 0:
        Get.offNamed(RouteNames.doctorHome);
        break;
      case 2:
        Get.toNamed(RouteNames.doctorMessages);
        break;
      case 3:
        Get.toNamed(RouteNames.profile);
        break;
      default:
        break;
    }
  }

  void joinAppointment(String id) {
    Get.toNamed(RouteNames.videoCall);
  }

  void showCancelReason(String id) {
    cancelReasonController.clear();
    Get.bottomSheet(
      _CancelSheet(appointmentId: id),
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
    );
  }

  void confirmCancelAppointment(String id) {
    _repo.cancelAppointment(id, cancelReasonController.text.trim());
    appointments.removeWhere((a) => a.id == id);
    cancelReasonController.clear();
    Get.back();
  }

  void openWritePrescription(String id) {
    Get.toNamed(RouteNames.writePrescription, arguments: id);
  }

  void toggleAddMedicine() => isAddingMedicine.value = !isAddingMedicine.value;

  void submitPrescription() {
    if (isAddingMedicine.value) {
      final name = medicineNameController.text.trim();
      final duration = durationController.text.trim();
      final dose = dailyDoseController.text.trim();
      final instr = instructionsController.text.trim();
      if (name.isNotEmpty) {
        prescriptions.add(MedicationEntity(
          name: name,
          duration: duration.isNotEmpty ? '$duration days' : '',
          dosage: dose,
          frequency: '',
          instructions: instr,
        ));
      }
      _clearMedicineForm();
      isAddingMedicine.value = false;
    }
    Get.back();
  }

  void _clearMedicineForm() {
    medicineNameController.clear();
    durationController.clear();
    dailyDoseController.clear();
    instructionsController.clear();
  }
}

// Private widget used only inside the controller for bottom sheet
class _CancelSheet extends StatelessWidget {
  final String appointmentId;
  const _CancelSheet({required this.appointmentId});

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.find<DoctorAppointmentController>();
    return Container(
      padding: EdgeInsets.fromLTRB(20, 20, 20, 32),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Cancel Reason',
                style: TextStyle(
                  fontFamily: 'Helvetica',
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF333333),
                ),
              ),
              GestureDetector(
                onTap: Get.back,
                child: const Icon(Icons.close, size: 22, color: Color(0xFF333333)),
              ),
            ],
          ),
          const SizedBox(height: 16),
          TextField(
            controller: ctrl.cancelReasonController,
            maxLines: 5,
            style: const TextStyle(fontFamily: 'Helvetica', fontSize: 14, color: Color(0xFF333333)),
            decoration: InputDecoration(
              hintText: 'Write your reasons',
              hintStyle: const TextStyle(fontFamily: 'Helvetica', fontSize: 14, color: Color(0xFFBDBDBD)),
              contentPadding: const EdgeInsets.all(14),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: const BorderSide(color: Color(0xFFE0E0E0)),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: const BorderSide(color: Color(0xFFE0E0E0)),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: const BorderSide(color: Color(0xFF1B759F), width: 1.5),
              ),
            ),
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton(
              onPressed: () => ctrl.confirmCancelAppointment(appointmentId),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF1B759F),
                elevation: 0,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
              child: const Text(
                'Cancel Appointment',
                style: TextStyle(fontFamily: 'Helvetica', fontSize: 15, color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
