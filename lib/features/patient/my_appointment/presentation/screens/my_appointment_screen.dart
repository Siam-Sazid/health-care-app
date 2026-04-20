import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../../core/routes/route_names.dart';
import '../../../../../core/utils/app_colors.dart';
import '../../../../../shared/widgets/custom_bottom_nav_bar.dart';
import '../../../../../shared/widgets/diaspora_bottom_nav_bar.dart';
import '../../shared/widgets/appointment_tab_widget.dart';
import '../../shared/widgets/past_appointment_card_widget.dart';
import '../../shared/widgets/upcoming_appointment_card_widget.dart';
import '../controller/my_appointment_controller.dart';

class MyAppointmentScreen extends GetView<MyAppointmentController> {
  final bool isDiaspora;
  const MyAppointmentScreen({super.key, this.isDiaspora = false});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      bottomNavigationBar: isDiaspora
          ? DiasporaBottomNavBar(
              currentIndex: 0,
              onTap: (index) {
                if (index == 1) Get.offNamed(RouteNames.diasporaMyDocument);
                if (index == 2) Get.offNamed(RouteNames.profile);
              },
            )
          : CustomBottomNavBar(
              currentIndex: 1,
              onTap: (index) {
                if (index == 0) Get.offNamed(RouteNames.patientHome);
                if (index == 2) Get.offNamed(RouteNames.myDocument);
                if (index == 3) Get.offNamed(RouteNames.profile);
              },
            ),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Container(
              color: Colors.white,
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
              child: Text(
                'My Appointment',
                style: TextStyle(
                  fontFamily: 'Helvetica',
                  fontSize: 20.sp,
                  color: AppColors.neutral1000,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            // Tabs
            Container(
              color: Colors.white,
              padding: EdgeInsets.fromLTRB(20.w, 0, 20.w, 14.h),
              child: Obx(() => AppointmentTabWidget(
                    selectedIndex: controller.selectedTab.value,
                    onTabChanged: controller.selectTab,
                  )),
            ),
            // Content
            Expanded(
              child: Obx(() => controller.selectedTab.value == 0
                  ? _buildUpcoming()
                  : _buildPast()),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildUpcoming() {
    final groups = controller.groupedUpcoming;
    if (groups.isEmpty) {
      return _buildEmpty('No upcoming appointments');
    }
    return ListView(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
      physics: const BouncingScrollPhysics(),
      children: groups.entries.expand((entry) {
        return [
          Text(
            entry.key,
            style: TextStyle(
              fontFamily: 'Helvetica',
              fontSize: 13.sp,
              color: AppColors.textSecondary,
            ),
          ),
          SizedBox(height: 10.h),
          ...entry.value.map((apt) => Padding(
                padding: EdgeInsets.only(bottom: 10.h),
                child: UpcomingAppointmentCardWidget(
                  appointment: apt,
                  formattedDateTime: controller.formatDateTime(apt.dateTime),
                  onTap: () => controller.onDoctorTapped(apt),
                  onJoin: apt.isJoined ? null : () => controller.onJoin(apt),
                ),
              )),
          SizedBox(height: 6.h),
        ];
      }).toList(),
    );
  }

  Widget _buildPast() {
    if (controller.pastAppointments.isEmpty) {
      return _buildEmpty('No past appointments');
    }
    return ListView.builder(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
      physics: const BouncingScrollPhysics(),
      itemCount: controller.pastAppointments.length,
      itemBuilder: (_, i) {
        final apt = controller.pastAppointments[i];
        return Padding(
          padding: EdgeInsets.only(bottom: 10.h),
          child: PastAppointmentCardWidget(
            appointment: apt,
            formattedDateTime: controller.formatDateTime(apt.dateTime),
            onTap: () => controller.onDoctorTapped(apt),
          ),
        );
      },
    );
  }

  Widget _buildEmpty(String message) {
    return Center(
      child: Text(
        message,
        style: TextStyle(
          fontFamily: 'Helvetica',
          fontSize: 14.sp,
          color: AppColors.textSecondary,
        ),
      ),
    );
  }
}
