import '../../domain/entities/appointment_bar_entity.dart';
import '../../domain/entities/doctor_dashboard_entity.dart';
import '../../domain/entities/upcoming_appointment_entity.dart';

class DoctorDashboardModel extends DoctorDashboardEntity {
  const DoctorDashboardModel({
    required super.doctorName,
    required super.totalEarnings,
    required super.appointmentCount,
    required super.weeklyOverview,
    required super.upcomingAppointments,
  });
}
