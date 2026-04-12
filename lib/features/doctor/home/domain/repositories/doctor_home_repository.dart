import '../entities/doctor_dashboard_entity.dart';
import '../entities/doctor_schedule_entity.dart';

abstract class DoctorHomeRepository {
  DoctorDashboardEntity getDashboard();
  DoctorScheduleEntity getSchedule();
  void saveSchedule(DoctorScheduleEntity schedule);
  void saveConsultationFee(double fee);
}
