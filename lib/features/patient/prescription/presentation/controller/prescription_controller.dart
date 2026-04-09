import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../../core/routes/route_names.dart';

class PrescriptionController extends GetxController {
  final attachmentPath = Rx<String?>(null);
  final remarksController = TextEditingController();

  void pickAttachment() {
    // File picker integration point — wire up file_picker package later
    attachmentPath.value = 'prescription_document.pdf';
  }

  void onSubmit() {
    Get.toNamed(RouteNames.success);
  }

  @override
  void onClose() {
    remarksController.dispose();
    super.onClose();
  }
}
