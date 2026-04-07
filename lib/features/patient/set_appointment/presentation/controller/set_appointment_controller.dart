import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../../core/routes/route_names.dart';
import '../../../../../features/patient/doctor_detail/domain/entities/doctor_entity.dart';
import '../../data/models/family_member_model.dart';
import '../../domain/entities/family_member_entity.dart';

class SetAppointmentController extends GetxController {
  late final DoctorEntity doctor;

  // Date selection
  final months = const <String>[
    'August', 'September', 'October', 'November', 'December',
  ];
  final selectedMonthIndex = 3.obs; // November by default
  final selectedDate = Rx<DateTime>(DateTime(2026, 11, 5));

  // Time slots
  final timeSlots = const <String>[
    '10:30 AM', '11:00 AM', '11:30 AM', '12:30 PM', '02:30 PM',
  ];
  final selectedTime = '02:30 PM'.obs;

  // Family members
  final familyMembers = <FamilyMemberEntity>[].obs;
  final selectedMember = Rx<FamilyMemberEntity?>(null);

  // Form fields
  final contactController = TextEditingController();
  final problemController = TextEditingController();
  final medicalDocumentPath = Rx<String?>(null);

  @override
  void onInit() {
    super.onInit();
    doctor = Get.arguments as DoctorEntity;
    _loadDefaultData();
  }

  @override
  void onClose() {
    contactController.dispose();
    problemController.dispose();
    super.onClose();
  }

  void _loadDefaultData() {
    final self = FamilyMemberModel(
      id: '1',
      name: 'Tamim',
      mobile: '+9901223333',
      email: 'tamim@gmail.com',
      age: 23,
      relationship: 'Self',
    );
    familyMembers.add(self);
    selectedMember.value = self;
    contactController.text = '+9901223333';
  }

  void onMonthSelected(int index) {
    selectedMonthIndex.value = index;
    // Map index to month number: index 0 = August (8), 3 = November (11), etc.
    final month = 8 + index;
    final clampedMonth = month.clamp(1, 12);
    selectedDate.value = DateTime(2026, clampedMonth, 1);
  }

  void onDateSelected(DateTime date) {
    selectedDate.value = date;
  }

  void onTimeSelected(String time) {
    selectedTime.value = time;
  }

  List<DateTime> getDatesForSelectedMonth() {
    final month = selectedDate.value.month;
    final year = selectedDate.value.year;
    final daysInMonth = DateUtils.getDaysInMonth(year, month);
    return List.generate(daysInMonth, (i) => DateTime(year, month, i + 1));
  }

  void confirmMember(FamilyMemberEntity member) {
    selectedMember.value = member;
    Get.back();
  }

  void addFamilyMember(FamilyMemberEntity member) {
    familyMembers.add(member);
    selectedMember.value = member;
  }

  void removeFamilyMember(String id) {
    familyMembers.removeWhere((m) => m.id == id);
    if (selectedMember.value?.id == id) {
      selectedMember.value =
          familyMembers.isNotEmpty ? familyMembers.first : null;
    }
  }

  void pickMedicalDocument() {
    // File picker integration point — wire up file_picker package later
    medicalDocumentPath.value = 'medical_report.pdf';
  }

  void onBookAppointment() {
    if (selectedMember.value == null) return;
    Get.toNamed(
      RouteNames.paymentSummary,
      arguments: {
        'doctor': doctor,
        'selectedDate': selectedDate.value,
        'selectedTime': selectedTime.value,
        'selectedMember': selectedMember.value,
        'contactNumber': contactController.text,
        'problem': problemController.text,
      },
    );
  }
}
