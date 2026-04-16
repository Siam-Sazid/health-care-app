import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../../core/routes/route_names.dart';
import '../../../../../core/services/media_picker_service.dart';

class PrescriptionController extends GetxController {
  final _mediaPicker = Get.find<MediaPickerService>();

  final attachmentPath = Rx<String?>(null);
  final remarksController = TextEditingController();

  /// Opens the file/document picker (PDF, DOC, images) for prescription upload.
  Future<void> pickAttachment() async {
    final file = await _mediaPicker.pickDocument();
    if (file == null) return;
    attachmentPath.value = file.name;
  }

  /// Opens the device camera and captures an image.
  Future<void> captureFromCamera() async {
    final file = await _mediaPicker.pickFromCamera();
    if (file == null) return;
    attachmentPath.value = file.name;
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
