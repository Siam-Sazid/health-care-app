import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../domain/entities/doctor_dashboard_entity.dart';
import '../../domain/entities/doctor_schedule_entity.dart';
import '../../data/repositories/doctor_home_repository_impl.dart';
import '../../../../../core/routes/route_names.dart';

class DoctorHomeController extends GetxController {
  final _repo = DoctorHomeRepositoryImpl();

  late final Rx<DoctorDashboardEntity> dashboard;
  late final Rx<DoctorScheduleEntity> schedule;

  final selectedFilter = 'Weekly'.obs;
  final currentNavIndex = 0.obs;

  final consultationFeeController = TextEditingController();
  final workingDayController = TextEditingController();
  final workingTimeController = TextEditingController();

  static const availableSlots = [
    '08:00 AM', '09:00 AM', '10:00 AM',
    '11:00 AM', '12:00 PM', '01:00 PM',
    '02:00 PM', '03:00 PM', '04:00 PM',
    '05:00 PM', '06:00 PM', '07:00 PM',
  ];

  @override
  void onInit() {
    super.onInit();
    dashboard = Rx<DoctorDashboardEntity>(_repo.getDashboard());
    schedule = Rx<DoctorScheduleEntity>(_repo.getSchedule());
    workingDayController.text = schedule.value.workingDay;
    workingTimeController.text = schedule.value.workingTime;
  }

  @override
  void onClose() {
    consultationFeeController.dispose();
    workingDayController.dispose();
    workingTimeController.dispose();
    super.onClose();
  }

  void setFilter(String filter) => selectedFilter.value = filter;

  void onNavTapped(int index) {
    if (index == currentNavIndex.value) return;
    currentNavIndex.value = index;
    switch (index) {
      case 1:
        Get.toNamed(RouteNames.doctorMyAppointment);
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

  void openSetSchedule() => Get.toNamed(RouteNames.setSchedule);

  void onTotalEarningTapped() => Get.toNamed(RouteNames.earningWithdraw);

  void joinAppointment(String id) => Get.toNamed(RouteNames.videoCall);

  void addSlot(String slot) {
    final current = List<String>.from(schedule.value.slots);
    if (current.contains(slot)) return;
    current.add(slot);
    schedule.value = DoctorScheduleEntity(
      workingDay: schedule.value.workingDay,
      workingTime: schedule.value.workingTime,
      slots: current,
    );
    schedule.refresh();
  }

  void removeSlot(String slot) {
    final current = List<String>.from(schedule.value.slots);
    current.remove(slot);
    schedule.value = DoctorScheduleEntity(
      workingDay: schedule.value.workingDay,
      workingTime: schedule.value.workingTime,
      slots: current,
    );
    schedule.refresh();
  }

  void saveSchedule() {
    final updated = DoctorScheduleEntity(
      workingDay: workingDayController.text.trim(),
      workingTime: workingTimeController.text.trim(),
      slots: schedule.value.slots,
    );
    _repo.saveSchedule(updated);
    schedule.value = updated;
    schedule.refresh();
    Get.back();
  }

  void saveConsultationFee() {
    final fee = double.tryParse(consultationFeeController.text.trim()) ?? 0;
    _repo.saveConsultationFee(fee);
    consultationFeeController.clear();
    Get.back();
  }
}
