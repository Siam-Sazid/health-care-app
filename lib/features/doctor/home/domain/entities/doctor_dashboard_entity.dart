import 'appointment_bar_entity.dart';
import 'upcoming_appointment_entity.dart';

class DoctorDashboardEntity {
  final String doctorName;
  final double totalEarnings;
  final int appointmentCount;
  final List<AppointmentBarEntity> weeklyOverview;
  final List<UpcomingAppointmentEntity> upcomingAppointments;

  const DoctorDashboardEntity({
    required this.doctorName,
    required this.totalEarnings,
    required this.appointmentCount,
    required this.weeklyOverview,
    required this.upcomingAppointments,
  });
}
