import 'dart:async';
import 'package:get/get.dart';
import '../../../../../features/patient/doctor_detail/domain/entities/doctor_entity.dart';

class VideoCallController extends GetxController {
  late final DoctorEntity doctor;

  final isCameraOn = false.obs;
  final isMicOn = true.obs;
  final isChatVisible = false.obs;

  final _seconds = 0.obs;
  Timer? _timer;

  String get formattedDuration {
    final m = (_seconds.value ~/ 60).toString().padLeft(2, '0');
    final s = (_seconds.value % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  @override
  void onInit() {
    super.onInit();
    doctor = Get.arguments as DoctorEntity;
    _timer = Timer.periodic(const Duration(seconds: 1), (_) => _seconds.value++);
  }

  @override
  void onClose() {
    _timer?.cancel();
    super.onClose();
  }

  void toggleCamera() => isCameraOn.toggle();
  void toggleMic() => isMicOn.toggle();
  void toggleChat() => isChatVisible.toggle();
  void hangUp() => Get.back();
}
