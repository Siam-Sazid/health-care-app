import 'package:get/get.dart';
import '../../../../../core/routes/route_names.dart';
import '../../../../../core/utils/app_images.dart';
import '../../data/models/appointment_model.dart';
import '../../domain/entities/appointment_entity.dart';
import '../../../doctor_detail/data/models/doctor_model.dart';
import '../../../doctor_detail/domain/entities/doctor_entity.dart';

class PatientHomeController extends GetxController {
  final currentNavIndex = 0.obs;
  final doctors = <DoctorEntity>[].obs;
  final appointments = <AppointmentEntity>[].obs;

  @override
  void onInit() {
    super.onInit();
    _loadMockData();
  }

  void onNavTapped(int index) {
    currentNavIndex.value = index;
    switch (index) {
      case 1:
        Get.toNamed(RouteNames.myAppointment)
            ?.then((_) => currentNavIndex.value = 0);
        break;
      case 2:
        Get.toNamed(RouteNames.myDocument)
            ?.then((_) => currentNavIndex.value = 0);
        break;
      case 3:
        Get.toNamed(RouteNames.profile)
            ?.then((_) => currentNavIndex.value = 0);
        break;
    }
  }

  void onSeeAllDoctors() => Get.toNamed(RouteNames.appointmentDoctorList);

  void onDoctorTapped(DoctorEntity doctor) =>
      Get.toNamed(RouteNames.doctorDetail, arguments: doctor);

  void onServiceTapped(String service) {
    if (service == 'lab_test') {
      Get.toNamed(RouteNames.labCategory);
    } else if (service == 'prescription') {
      Get.toNamed(RouteNames.prescription);
    } else {
      Get.toNamed(RouteNames.appointmentCategory);
    }
  }

  void _loadMockData() {
    const bio =
        'Dr. Arafat Rahman is an experienced neurologist with 8+ years of expertise in treating stroke, migraine, and epilepsy. He focuses on accurate diagnosis and provides patient-centered care to improve overall neurological health.';

    doctors.assignAll([
      const DoctorModel(id: '1', name: 'Dr. Kwame Mensah', specialty: 'Pediatrician', rating: 4.9, reviewCount: 1234, price: 400, imagePath: AppImages.mockDoctor1, experienceYears: 8, patientsCount: '2.7k+', workingTime: 'Sun-Sat, 9AM - 5PM', biography: bio),
      const DoctorModel(id: '2', name: 'Dr. Kwame Mensah', specialty: 'Pediatrician', rating: 4.9, reviewCount: 1234, price: 400, imagePath: AppImages.mockDoctor2, experienceYears: 8, patientsCount: '2.7k+', workingTime: 'Sun-Sat, 9AM - 5PM', biography: bio),
      const DoctorModel(id: '3', name: 'Dr. Kwame Mensah', specialty: 'Pediatrician', rating: 4.9, reviewCount: 1234, price: 400, imagePath: AppImages.mockDoctor3, experienceYears: 8, patientsCount: '2.7k+', workingTime: 'Sun-Sat, 9AM - 5PM', biography: bio),
      const DoctorModel(id: '4', name: 'Dr. Kwame Mensah', specialty: 'Pediatrician', rating: 4.9, reviewCount: 1234, price: 400, imagePath: AppImages.mockDoctor4, experienceYears: 8, patientsCount: '2.7k+', workingTime: 'Sun-Sat, 9AM - 5PM', biography: bio),
      const DoctorModel(id: '5', name: 'Dr. Kwame Mensah', specialty: 'Pediatrician', rating: 4.9, reviewCount: 1234, price: 400, imagePath: AppImages.mockDoctor5, experienceYears: 8, patientsCount: '2.7k+', workingTime: 'Sun-Sat, 9AM - 5PM', biography: bio),
    ]);

    appointments.assignAll([
      AppointmentModel(id: '1', type: AppointmentType.doctor, doctorName: 'Dr. Kwame Mensah', specialty: 'Pediatrician', dateTime: DateTime(2026, 4, 1, 10, 0)),
      AppointmentModel(id: '2', type: AppointmentType.reminder, title: 'Better healthy life', dateTime: DateTime(2026, 4, 1, 10, 0)),
    ]);
  }
}
