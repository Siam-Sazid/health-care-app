import 'package:flutter/material.dart';
import '../../domain/entities/doctor_dashboard_entity.dart';
import '../../domain/entities/doctor_schedule_entity.dart';
import '../../domain/repositories/doctor_home_repository.dart';
import '../models/appointment_bar_model.dart';
import '../models/doctor_dashboard_model.dart';
import '../models/doctor_schedule_model.dart';

class DoctorHomeRepositoryImpl implements DoctorHomeRepository {
  @override
  DoctorDashboardEntity getDashboard() {
    return const DoctorDashboardModel(
      doctorName: 'Dr.Jakuan',
      totalEarnings: 0,
      appointmentCount: 0,
      weeklyOverview: [
        AppointmentBarModel(day: 'Mon', value: 45, color: Color(0xFFEF5350)),
        AppointmentBarModel(day: 'Tue', value: 15, color: Color(0xFF66BB6A)),
        AppointmentBarModel(day: 'Wed', value: 55, color: Color(0xFF26C6DA)),
        AppointmentBarModel(day: 'Thu', value: 47, color: Color(0xFFFFCA28)),
        AppointmentBarModel(day: 'Fri', value: 30, color: Color(0xFFFF7043)),
        AppointmentBarModel(day: 'Sat', value: 28, color: Color(0xFFEC407A)),
        AppointmentBarModel(day: 'Sun', value: 20, color: Color(0xFF7E57C2)),
      ],
      upcomingAppointments: [],
    );
  }

  @override
  DoctorScheduleEntity getSchedule() {
    return const DoctorScheduleModel(
      workingDay: '',
      workingTime: '',
      slots: ['02:00 PM', '03:00 PM', '04:00 PM', '09:00 AM', '10:00 AM', '12:00 PM'],
    );
  }

  @override
  void saveSchedule(DoctorScheduleEntity schedule) {
    // TODO: persist to backend
  }

  @override
  void saveConsultationFee(double fee) {
    // TODO: persist to backend
  }
}
