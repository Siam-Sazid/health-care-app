import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../../core/routes/route_names.dart';
import '../../../../../core/utils/app_images.dart';
import '../../../doctor_detail/data/models/doctor_model.dart';
import 'package:digital_healthcare/features/patient/family/data/models/family_member_model.dart';
import 'package:digital_healthcare/features/patient/family/domain/entities/family_member_entity.dart';
import '../../data/models/lab_test_model.dart';
import '../../domain/entities/lab_test_entity.dart';

// ignore: avoid_classes_with_only_static_members
const _kColor = Color(0xFF1B759F);

class LabTestController extends GetxController {
  // ── Location ──────────────────────────────────────────────
  final divisions = ['Dhaka', 'Chittagong', 'Sylhet', 'Rajshahi'];
  final districts = ['Dhaka', 'Gazipur', 'Narayanganj', 'Manikganj'];
  final areas = ['Aftabnagar', 'Banani', 'Gulshan', 'Mirpur', 'Dhanmondi'];
  final serviceProviders = [
    'Lal Pai',
    'Thyrocare Bangladesh Limited',
    'Popular Diagnostics',
    'Ibn Sina Diagnostics',
  ];

  final selectedDivision = Rx<String?>('Dhaka');
  final selectedDistrict = Rx<String?>('Dhaka');
  final selectedArea = Rx<String?>('Aftabnagar');
  final selectedServiceProvider = Rx<String?>('Lal Pai');

  // ── Lab tests ─────────────────────────────────────────────
  final allTests = <LabTestEntity>[].obs;
  final filteredTests = <LabTestEntity>[].obs;
  final selectedTests = <LabTestEntity>[].obs;
  final searchController = TextEditingController();

  // ── Pending test (for "Book Now" flow) ────────────────────
  LabTestEntity? pendingTest;

  // ── Family members ────────────────────────────────────────
  final familyMembers = <FamilyMemberEntity>[].obs;
  final selectedMember = Rx<FamilyMemberEntity?>(null);

  // ── Checkout ──────────────────────────────────────────────
  final collectionDateController = TextEditingController();
  final collectionLocationController = TextEditingController();
  final collectionDate = Rx<DateTime?>(null);

  @override
  void onInit() {
    super.onInit();
    _loadMockData();
    searchController.addListener(_filterTests);
  }

  void _loadMockData() {
    allTests.assignAll([
      const LabTestModel(id: '1', name: 'Complete Blood Count(CBC)', price: 400, imagePath: AppImages.mockDoctor1),
      const LabTestModel(id: '2', name: 'Complete Blood Count(CBC)', price: 400, imagePath: AppImages.mockDoctor2),
      const LabTestModel(id: '3', name: 'Complete Blood Count(CBC)', price: 400, imagePath: AppImages.mockDoctor3),
      const LabTestModel(id: '4', name: 'Complete Blood Count(CBC)', price: 400, imagePath: AppImages.mockDoctor4),
      const LabTestModel(id: '5', name: 'Complete Blood Count(CBC)', price: 400, imagePath: AppImages.mockDoctor5),
      const LabTestModel(id: '6', name: 'Complete Blood Count(CBC)', price: 400, imagePath: AppImages.mockDoctor1),
    ]);
    filteredTests.assignAll(allTests);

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
  }

  void _filterTests() {
    final query = searchController.text.trim().toLowerCase();
    if (query.isEmpty) {
      filteredTests.assignAll(allTests);
    } else {
      filteredTests.assignAll(
        allTests.where((t) => t.name.toLowerCase().contains(query)),
      );
    }
  }

  void onContinueLocation() {
    Get.toNamed(RouteNames.labTestList);
  }

  void onBookNow(LabTestEntity test) {
    pendingTest = test;
  }

  void confirmMember(FamilyMemberEntity member) {
    selectedMember.value = member;
    if (pendingTest != null && !selectedTests.any((t) => t.id == pendingTest!.id)) {
      selectedTests.add(pendingTest!);
    }
    pendingTest = null;
    Get.back(); // close dialog
    Get.toNamed(RouteNames.labBookingCard);
  }

  void removeTest(String id) {
    selectedTests.removeWhere((t) => t.id == id);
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

  double get subtotal =>
      selectedTests.fold(0, (sum, t) => sum + t.price);

  double get vat => 0;

  double get totalPayable => subtotal + vat;

  void onNext() => Get.toNamed(RouteNames.labCheckout);

  Future<void> pickCollectionDate(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now().add(const Duration(days: 1)),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 30)),
      builder: (ctx, child) => Theme(
        data: Theme.of(ctx).copyWith(
          colorScheme: const ColorScheme.light(primary: _kColor),
        ),
        child: child!,
      ),
    );
    if (picked != null) {
      collectionDate.value = picked;
      collectionDateController.text =
          '${picked.day}/${picked.month}/${picked.year}';
    }
  }

  void onConfirmOrder() {
    final member = selectedMember.value;
    if (member == null) return;

    final mockDoctor = DoctorModel(
      id: 'lab',
      name: serviceProviderDisplay,
      specialty: locationDisplay,
      rating: 0,
      reviewCount: 0,
      price: totalPayable,
      imagePath: AppImages.mockDoctor1,
      experienceYears: 0,
      patientsCount: '',
      workingTime: '',
      biography: '',
    );

    Get.toNamed(
      RouteNames.paymentMethod,
      arguments: {
        'doctor': mockDoctor,
        'selectedDate': collectionDate.value ?? DateTime.now(),
        'selectedTime': '',
        'selectedMember': member,
        'contactNumber': member.mobile,
      },
    );
  }

  String get locationDisplay =>
      '${selectedArea.value ?? ''}, ${selectedDivision.value ?? ''}';

  String get serviceProviderDisplay => selectedServiceProvider.value ?? '';

  @override
  void onClose() {
    searchController.dispose();
    collectionDateController.dispose();
    collectionLocationController.dispose();
    super.onClose();
  }
}
