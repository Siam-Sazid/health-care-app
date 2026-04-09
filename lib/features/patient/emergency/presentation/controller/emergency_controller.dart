import 'package:get/get.dart';
import '../../../../../core/routes/route_names.dart';
import '../../../../../core/utils/app_images.dart';
import '../../data/models/ambulance_model.dart';
import '../../data/models/emergency_service_model.dart';
import '../../domain/entities/ambulance_entity.dart';
import '../../domain/entities/emergency_service_entity.dart';

class EmergencyController extends GetxController {
  final services = <EmergencyServiceEntity>[].obs;
  final ambulances = <AmbulanceEntity>[].obs;
  final isLocationShared = false.obs;

  @override
  void onInit() {
    super.onInit();
    _loadServices();
    _loadAmbulances();
  }

  void onServiceTapped(EmergencyServiceEntity service) {
    if (service.type == EmergencyServiceType.ambulance) {
      Get.toNamed(RouteNames.ambulanceList);
    }
    // Nearest hospital and urgent callback can be wired to further routes later
  }

  void onShareLocation() => isLocationShared.value = true;

  void onCallAmbulance(AmbulanceEntity ambulance) {
    // Launch phone dialer — wire up url_launcher later
  }

  void _loadServices() {
    services.assignAll([
      const EmergencyServiceModel(
        id: '1',
        title: 'Call Ambulance',
        subtitle: 'Request immediate ambulance service',
        iconPath: AppImages.ambulanceIcon,
        type: EmergencyServiceType.ambulance,
      ),
      const EmergencyServiceModel(
        id: '2',
        title: 'Nearest Hospital',
        subtitle: 'Find Closest Emergency room',
        iconPath: AppImages.hospitalIcon,
        type: EmergencyServiceType.hospital,
      ),
      const EmergencyServiceModel(
        id: '3',
        title: 'Urgent Doctor Callback',
        subtitle: 'Doctor will call within 5 minutes',
        iconPath: AppImages.urgentCallIcon,
        type: EmergencyServiceType.urgentCallback,
      ),
    ]);
  }

  void _loadAmbulances() {
    ambulances.assignAll(List.generate(
      50,
      (i) => AmbulanceModel(
        id: '${i + 1}',
        name: 'Ambulance 01',
        driverName: 'Mijan khan',
        address: '124, Gojnobi road, Dhaka',
        phone: '+880170000000${i + 1}',
      ),
    ));
  }
}
