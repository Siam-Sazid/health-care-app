import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../../core/utils/app_colors.dart';
import '../../../home/shared/widgets/doctor_bottom_nav_bar.dart';
import '../../shared/widgets/appointment_tab_button_widget.dart';
import '../../shared/widgets/doctor_appointment_card_widget.dart';
import '../controller/doctor_appointment_controller.dart';

class DoctorAppointmentScreen extends GetView<DoctorAppointmentController> {
  const DoctorAppointmentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(),
            _buildTabs(),
            Expanded(child: _buildAppointmentList()),
          ],
        ),
      ),
      bottomNavigationBar: Obx(() => DoctorBottomNavBar(
            currentIndex: controller.currentNavIndex.value,
            onTap: controller.onNavTapped,
          )),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: EdgeInsets.fromLTRB(20.w, 20.h, 20.w, 0),
      child: Text(
        'Appointment',
        style: TextStyle(
          fontFamily: 'Helvetica',
          fontSize: 22.sp,
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
        ),
      ),
    );
  }

  Widget _buildTabs() {
    return Obx(() => Padding(
          padding: EdgeInsets.fromLTRB(20.w, 16.h, 20.w, 0),
          child: Row(
            children: [
              AppointmentTabButtonWidget(
                label: 'New Appointment',
                isActive: controller.selectedTab.value == 0,
                onTap: () => controller.selectTab(0),
              ),
              SizedBox(width: 8.w),
              AppointmentTabButtonWidget(
                label: 'Completed Appointment',
                isActive: controller.selectedTab.value == 1,
                onTap: () => controller.selectTab(1),
              ),
            ],
          ),
        ));
  }

  Widget _buildAppointmentList() {
    return Obx(() {
      final isNew = controller.selectedTab.value == 0;
      final list = isNew
          ? controller.newAppointments
          : controller.completedAppointments;

      if (list.isEmpty) {
        return Center(
          child: Text(
            'No appointments',
            style: TextStyle(
              fontFamily: 'Helvetica',
              fontSize: 14.sp,
              color: AppColors.textSecondary,
            ),
          ),
        );
      }

      return ListView.builder(
        padding: EdgeInsets.fromLTRB(20.w, 16.h, 20.w, 16.h),
        itemCount: list.length,
        itemBuilder: (_, i) {
          final appt = list[i];
          return DoctorAppointmentCardWidget(
            patientName: appt.patientName,
            condition: appt.condition,
            appointmentDateTime: appt.appointmentDateTime,
            isNew: isNew,
            onJoin: isNew ? (appt.isJoined ? null : () => controller.joinAppointment(appt.id)) : null,
            onCancel: isNew ? () => controller.showCancelReason(appt.id) : null,
            onWritePrescription: !isNew
                ? () => controller.openWritePrescription(appt.id)
                : null,
          );
        },
      );
    });
  }
}
