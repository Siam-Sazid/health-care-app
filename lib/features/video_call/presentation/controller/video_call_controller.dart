import 'dart:async';
import 'package:get/get.dart';
import '../../../../core/routes/route_names.dart';
import '../../../onboarding/domain/entities/role_entity.dart';
import '../../../onboarding/presentation/controller/onboarding_controller.dart';
import '../../../patient/doctor_detail/domain/entities/doctor_entity.dart';

class VideoCallController extends GetxController {
  late DoctorEntity doctor;
  late bool isDoctor;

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
    if (Get.arguments is DoctorEntity) {
      isDoctor = false;
      doctor = Get.arguments as DoctorEntity;
    } else {
      // Doctor side joining — show generic patient placeholder
      isDoctor = true;
      doctor = const DoctorEntity(
        id: '',
        name: 'Patient',
        specialty: 'Consultation',
        rating: 0,
        reviewCount: 0,
        price: 0,
        imagePath: '',
        experienceYears: 0,
        patientsCount: '',
        workingTime: '',
        biography: '',
      );
    }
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
  void hangUp() => Get.offNamed(
        RouteNames.consultationHistory,
        arguments: OnboardingController.currentRole ?? RoleType.patient,
      );
}
