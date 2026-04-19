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
    'January', 'February', 'March', 'April', 'May', 'June',
    'July', 'August', 'September', 'October', 'November', 'December',
  ];
  final selectedYear = DateTime.now().year.obs;
  final selectedMonthIndex = (DateTime.now().month - 1).obs;
  late final Rx<DateTime> selectedDate;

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
    final now = DateTime.now();
    selectedDate = Rx<DateTime>(DateTime(now.year, now.month, now.day));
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

  void onYearSelected(int year) {
    selectedYear.value = year;
    selectedDate.value = DateTime(year, selectedDate.value.month, 1);
  }

  void onMonthSelected(int index) {
    selectedMonthIndex.value = index;
    final month = index + 1;
    selectedDate.value = DateTime(selectedYear.value, month, 1);
  }

  void onDateSelected(DateTime date) {
    selectedDate.value = date;
  }

  void onTimeSelected(String time) {
    selectedTime.value = time;
  }

  List<DateTime> getDatesForSelectedMonth() {
    final month = selectedMonthIndex.value + 1;
    final year = selectedYear.value;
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
    medicalDocumentPath.value = 'medical_report.pdf';
  }

  void pickCameraImage() {
    medicalDocumentPath.value = 'camera_capture.jpg';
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
