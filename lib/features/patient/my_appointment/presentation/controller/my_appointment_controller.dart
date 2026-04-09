import 'package:get/get.dart';
import '../../../../../core/routes/route_names.dart';
import '../../../../../core/utils/app_images.dart';
import '../../../doctor_detail/data/models/doctor_model.dart';
import '../../../doctor_detail/domain/entities/doctor_entity.dart';
import '../../data/models/my_appointment_model.dart';
import '../../domain/entities/my_appointment_entity.dart';

class MyAppointmentController extends GetxController {
  final selectedTab = 0.obs; // 0 = upcoming, 1 = past
  final upcomingAppointments = <MyAppointmentEntity>[].obs;
  final pastAppointments = <MyAppointmentEntity>[].obs;

  static const _months = [
    'January', 'February', 'March', 'April', 'May', 'June',
    'July', 'August', 'September', 'October', 'November', 'December'
  ];
  static const _shortMonths = [
    'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
  ];

  @override
  void onInit() {
    super.onInit();
    _loadMockData();
  }

  void selectTab(int index) => selectedTab.value = index;

  /// Groups upcoming appointments by formatted date label.
  Map<String, List<MyAppointmentEntity>> get groupedUpcoming {
    final groups = <String, List<MyAppointmentEntity>>{};
    for (final apt in upcomingAppointments) {
      final key = _formatGroupDate(apt.dateTime);
      groups.putIfAbsent(key, () => []).add(apt);
    }
    return groups;
  }

  String formatDateTime(DateTime dt) {
    final hour = dt.hour == 0 ? 12 : dt.hour > 12 ? dt.hour - 12 : dt.hour;
    final period = dt.hour >= 12 ? 'PM' : 'AM';
    final minute = dt.minute.toString().padLeft(2, '0');
    return '${_shortMonths[dt.month - 1]} ${dt.day}, ${dt.year} at $hour:$minute $period';
  }

  String _formatGroupDate(DateTime dt) {
    final now = DateTime.now();
    if (dt.year == now.year && dt.month == now.month && dt.day == now.day) {
      return 'Today';
    }
    return '${dt.day} ${_months[dt.month - 1]}';
  }

  void onDoctorTapped(MyAppointmentEntity appointment) {
    Get.toNamed(
      RouteNames.doctorDetail,
      arguments: {'doctor': appointment.doctor, 'fromAppointment': true},
    );
  }

  void onJoin(MyAppointmentEntity appointment) {
    Get.toNamed(RouteNames.videoCall, arguments: appointment.doctor);
  }

  void _loadMockData() {
    const bio =
        'Dr. Arafat Rahman is an experienced neurologist with 8+ years of expertise in treating stroke, migraine, and epilepsy. He focuses on accurate diagnosis and provides patient-centered care to improve overall neurological health.';

    final doctors = [
      const DoctorModel(id: '1', name: 'Dr. Kwame Mensah', specialty: 'Pediatrician', rating: 4.9, reviewCount: 1234, price: 400, imagePath: AppImages.mockDoctor1, experienceYears: 8, patientsCount: '2.7k+', workingTime: 'Sun-Sat, 9AM - 5PM', biography: bio),
      const DoctorModel(id: '2', name: 'Ms. Clara Rodriguez', specialty: 'Orthopedic Surgeon', rating: 4.8, reviewCount: 980, price: 350, imagePath: AppImages.mockDoctor2, experienceYears: 10, patientsCount: '3.1k+', workingTime: 'Mon-Fri, 8AM - 4PM', biography: bio),
      const DoctorModel(id: '3', name: 'Mr. Alex Thompson', specialty: 'Cardiologist', rating: 4.7, reviewCount: 750, price: 500, imagePath: AppImages.mockDoctor3, experienceYears: 12, patientsCount: '4.2k+', workingTime: 'Sun-Sat, 9AM - 5PM', biography: bio),
    ];

    final now = DateTime.now();

    upcomingAppointments.assignAll([
      MyAppointmentModel(id: '1', doctor: doctors[0], dateTime: DateTime(now.year, now.month, now.day, 10, 0), isUpcoming: true),
      MyAppointmentModel(id: '2', doctor: doctors[1], dateTime: DateTime(2026, 4, 2, 11, 0), isUpcoming: true),
      MyAppointmentModel(id: '3', doctor: doctors[2], dateTime: DateTime(2026, 4, 3, 9, 0), isUpcoming: true),
    ]);

    pastAppointments.assignAll([
      MyAppointmentModel(id: '4', doctor: doctors[0], dateTime: DateTime(2026, 4, 1, 10, 0), isUpcoming: false),
    ]);
  }
}
