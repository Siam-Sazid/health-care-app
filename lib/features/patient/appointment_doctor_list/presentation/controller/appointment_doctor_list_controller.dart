import 'package:get/get.dart';
import '../../../../../core/routes/route_names.dart';
import '../../../../../core/utils/app_images.dart';
import '../../../doctor_detail/data/models/doctor_model.dart';
import '../../../doctor_detail/domain/entities/doctor_entity.dart';

class AppointmentDoctorListController extends GetxController {
  final allDoctors = <DoctorEntity>[].obs;
  final filteredDoctors = <DoctorEntity>[].obs;
  final searchQuery = ''.obs;

  @override
  void onInit() {
    super.onInit();
    _loadDoctors();
    ever(searchQuery, _filterDoctors);
  }

  void onSearchChanged(String query) => searchQuery.value = query;

  void onDoctorTapped(DoctorEntity doctor) =>
      Get.toNamed(RouteNames.doctorDetail, arguments: doctor);

  void _filterDoctors(String query) {
    filteredDoctors.assignAll(
      query.isEmpty
          ? allDoctors
          : allDoctors.where(
              (d) => d.name.toLowerCase().contains(query.toLowerCase()),
            ),
    );
  }

  void _loadDoctors() {
    const bio =
        'Dr. Arafat Rahman is an experienced neurologist with 8+ years of expertise in treating stroke, migraine, and epilepsy. He focuses on accurate diagnosis and provides patient-centered care to improve overall neurological health.';

    allDoctors.assignAll([
      const DoctorModel(id: '1', name: 'Dr. Kwame Mensah', specialty: 'Pediatrician', rating: 4.9, reviewCount: 1234, price: 400, imagePath: AppImages.mockDoctor1, experienceYears: 8, patientsCount: '2.7k+', workingTime: 'Sun-Sat, 9AM - 5PM', biography: bio),
      const DoctorModel(id: '2', name: 'Dr. Kwame Mensah', specialty: 'Pediatrician', rating: 4.9, reviewCount: 1234, price: 400, imagePath: AppImages.mockDoctor2, experienceYears: 8, patientsCount: '2.7k+', workingTime: 'Sun-Sat, 9AM - 5PM', biography: bio),
      const DoctorModel(id: '3', name: 'Dr. Kwame Mensah', specialty: 'Pediatrician', rating: 4.9, reviewCount: 1234, price: 400, imagePath: AppImages.mockDoctor3, experienceYears: 8, patientsCount: '2.7k+', workingTime: 'Sun-Sat, 9AM - 5PM', biography: bio),
      const DoctorModel(id: '4', name: 'Dr. Kwame Mensah', specialty: 'Pediatrician', rating: 4.9, reviewCount: 1234, price: 400, imagePath: AppImages.mockDoctor4, experienceYears: 8, patientsCount: '2.7k+', workingTime: 'Sun-Sat, 9AM - 5PM', biography: bio),
      const DoctorModel(id: '5', name: 'Dr. Kwame Mensah', specialty: 'Pediatrician', rating: 4.9, reviewCount: 1234, price: 400, imagePath: AppImages.mockDoctor5, experienceYears: 8, patientsCount: '2.7k+', workingTime: 'Sun-Sat, 9AM - 5PM', biography: bio),
    ]);

    filteredDoctors.assignAll(allDoctors);
  }
}
