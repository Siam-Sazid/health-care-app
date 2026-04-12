import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../../core/routes/route_names.dart';
import '../../../../../core/utils/app_images.dart';
import '../../domain/entities/doctor_patient_message_entity.dart';

class DoctorMessageListController extends GetxController {
  final searchController = TextEditingController();
  final searchQuery = ''.obs;
  final currentNavIndex = 2.obs;

  final _allMessages = <DoctorPatientMessageEntity>[
    const DoctorPatientMessageEntity(
      id: '1',
      patientName: 'Darlene Steward',
      lastMessage: 'Pls take a look at the images....',
      time: '18:31',
      unreadCount: 5,
      avatarPath: AppImages.patientMessage1,
    ),
    const DoctorPatientMessageEntity(
      id: '2',
      patientName: 'Darlene Steward',
      lastMessage: 'Pls take a look at the images....',
      time: '18:31',
      unreadCount: 5,
      avatarPath: AppImages.patientMessage2,
    ),
    const DoctorPatientMessageEntity(
      id: '3',
      patientName: 'Marcus Lee',
      lastMessage: 'The new design is fantastic!',
      time: '14:05',
      unreadCount: 3,
      avatarPath: AppImages.patientMessage2,
    ),
    const DoctorPatientMessageEntity(
      id: '4',
      patientName: 'Sophie Chen',
      lastMessage: 'Can we discuss the color scheme?',
      time: '09:47',
      unreadCount: 4,
      avatarPath: AppImages.patientMessage1,
    ),
    const DoctorPatientMessageEntity(
      id: '5',
      patientName: 'James Johnson',
      lastMessage: 'I have some feedback on the layout.',
      time: '11:22',
      unreadCount: 2,
      avatarPath: AppImages.patientMessage2,
    ),
  ];

  List<DoctorPatientMessageEntity> get filteredMessages {
    final q = searchQuery.value.toLowerCase();
    if (q.isEmpty) return _allMessages;
    return _allMessages
        .where((m) => m.patientName.toLowerCase().contains(q))
        .toList();
  }

  @override
  void onInit() {
    super.onInit();
    searchController.addListener(() => searchQuery.value = searchController.text);
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }

  void openChat(DoctorPatientMessageEntity patient) {
    Get.toNamed(RouteNames.chat);
  }

  void onNavTapped(int index) {
    if (index == currentNavIndex.value) return;
    currentNavIndex.value = index;
    switch (index) {
      case 0:
        Get.offNamed(RouteNames.doctorHome);
        break;
      case 1:
        Get.offNamed(RouteNames.doctorMyAppointment);
        break;
      case 3:
        Get.offNamed(RouteNames.profile);
        break;
      default:
        break;
    }
  }
}
