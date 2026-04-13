import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../data/models/webinar_model.dart';
import '../../data/repositories/webinar_repository_impl.dart';

class WebinarController extends GetxController {
  final _repo = WebinarRepositoryImpl();

  final titleController = TextEditingController();
  final descriptionController = TextEditingController();

  final selectedDate = Rx<DateTime?>(null);
  final selectedTime = Rx<TimeOfDay?>(null);

  // Triggers Obx rebuild when text fields change
  final _refresh = 0.obs;

  void refreshForm() => _refresh.value++;

  @override
  void onInit() {
    super.onInit();
    titleController.addListener(refreshForm);
    descriptionController.addListener(refreshForm);
  }

  @override
  void onClose() {
    titleController.dispose();
    descriptionController.dispose();
    super.onClose();
  }

  String get formattedDate {
    if (selectedDate.value == null) return '';
    const months = [
      'January', 'February', 'March', 'April', 'May', 'June',
      'July', 'August', 'September', 'October', 'November', 'December',
    ];
    final d = selectedDate.value!;
    return '${d.day} ${months[d.month - 1]}';
  }

  String get formattedTime {
    if (selectedTime.value == null) return '';
    final t = selectedTime.value!;
    final hour = t.hourOfPeriod == 0 ? 12 : t.hourOfPeriod;
    final minute = t.minute.toString().padLeft(2, '0');
    final period = t.period == DayPeriod.am ? 'AM' : 'PM';
    return '$hour:$minute $period';
  }

  Future<void> pickDate(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: selectedDate.value ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
      builder: (context, child) => Theme(
        data: Theme.of(context).copyWith(
          colorScheme: const ColorScheme.light(primary: Color(0xFF1B759F)),
        ),
        child: child!,
      ),
    );
    if (picked != null) selectedDate.value = picked;
  }

  Future<void> pickTime(BuildContext context) async {
    final picked = await showTimePicker(
      context: context,
      initialTime: selectedTime.value ?? TimeOfDay.now(),
      builder: (context, child) => Theme(
        data: Theme.of(context).copyWith(
          colorScheme: const ColorScheme.light(primary: Color(0xFF1B759F)),
        ),
        child: child!,
      ),
    );
    if (picked != null) selectedTime.value = picked;
  }

  bool get isFormValid {
    // Reading _refresh.value makes this getter reactive inside Obx
    _refresh.value;
    return titleController.text.trim().isNotEmpty &&
        selectedDate.value != null &&
        selectedTime.value != null &&
        descriptionController.text.trim().isNotEmpty;
  }

  void onSubmit() {
    if (!isFormValid) return;
    final webinar = WebinarModel(
      title: titleController.text.trim(),
      date: selectedDate.value!,
      time: formattedTime,
      description: descriptionController.text.trim(),
    );
    _repo.submitWebinar(webinar);
    Get.back();
  }
}
