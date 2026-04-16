import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../../core/utils/app_colors.dart';
import '../../../../../core/utils/app_images.dart';
import '../../shared/widgets/appointments_bar_chart_widget.dart';
import '../../shared/widgets/doctor_bottom_nav_bar.dart';
import '../../shared/widgets/doctor_stat_card_widget.dart';
import '../../shared/widgets/quick_action_card_widget.dart';
import '../../shared/widgets/set_fees_bottom_sheet.dart';
import '../controller/doctor_home_controller.dart';

class DoctorHomeScreen extends GetView<DoctorHomeController> {
  const DoctorHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 16.h),
                    _buildStatCards(),
                    SizedBox(height: 20.h),
                    _buildAppointmentsOverview(),
                    SizedBox(height: 20.h),
                    _buildQuickActions(context),
                    SizedBox(height: 20.h),
                    _buildUpcomingAppointments(),
                    SizedBox(height: 24.h),
                  ],
                ),
              ),
            ),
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
    return Obx(() {
      final name = controller.dashboard.value.doctorName;
      return Padding(
        padding: EdgeInsets.fromLTRB(20.w, 16.h, 20.w, 0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Hello, $name',
                    style: TextStyle(
                      fontFamily: 'Helvetica',
                      fontSize: 20.sp,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  SizedBox(height: 2.h),
                  Text(
                    'Ready to service for patients',
                    style: TextStyle(
                      fontFamily: 'Helvetica',
                      fontSize: 14.sp,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            SvgPicture.asset(AppImages.notificationIcon, width: 18.w, height: 18.w),
          ],
        ),
      );
    });
  }

  Widget _buildStatCards() {
    return Obx(() {
      final dash = controller.dashboard.value;
      final earningsFormatted =
          '${dash.totalEarnings.toInt()} XAF';
      return Row(
        children: [
          Expanded(
            child: DoctorStatCardWidget(
              icon: Icons.attach_money,
              title: 'Total Earning',
              value: earningsFormatted,
              onTap: controller.onTotalEarningTapped,
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: DoctorStatCardWidget(
              icon: Icons.people_outline,
              title: 'Appointments',
              value: '${dash.appointmentCount}',
            ),
          ),
        ],
      );
    });
  }

  Widget _buildAppointmentsOverview() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Appointments Overview',
              style: TextStyle(
                fontFamily: 'Helvetica',
                fontSize: 15.sp,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
            Obx(() => _FilterDropdown(
                  selected: controller.selectedFilter.value,
                  onSelected: controller.setFilter,
                )),
          ],
        ),
        SizedBox(height: 12.h),
        Obx(() => AppointmentsBarChartWidget(
              bars: controller.dashboard.value.weeklyOverview,
            )),
      ],
    );
  }

  Widget _buildQuickActions(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Quick Actions',
          style: TextStyle(
            fontFamily: 'Helvetica',
            fontSize: 15.sp,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
        SizedBox(height: 12.h),
        Row(
          children: [
            Expanded(
              child: QuickActionCardWidget(
                icon: Icons.calendar_today_outlined,
                iconColor: AppColors.textPrimary,
                label: 'Set Schedule',
                onTap: controller.openSetSchedule,
              ),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: QuickActionCardWidget(
                icon: Icons.attach_money,
                iconColor: AppColors.secondary500,
                label: 'Set Fees',
                onTap: () => Get.bottomSheet(
                  const SetFeesBottomSheet(),
                  isScrollControlled: true,
                  backgroundColor: Colors.transparent,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildUpcomingAppointments() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'All Upcoming Appointments',
          style: TextStyle(
            fontFamily: 'Helvetica',
            fontSize: 15.sp,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
        SizedBox(height: 12.h),
        Obx(() {
          final appointments =
              controller.dashboard.value.upcomingAppointments;
          if (appointments.isEmpty) {
            return _EmptyAppointments();
          }
          return Column(
            children: appointments
                .map((a) => _AppointmentItem(
                      patientName: a.patientName,
                      time: a.time,
                      date: a.date,
                      type: a.type,
                    ))
                .toList(),
          );
        }),
      ],
    );
  }

}

class _FilterDropdown extends StatelessWidget {
  final String selected;
  final void Function(String) onSelected;

  const _FilterDropdown({required this.selected, required this.onSelected});

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<String>(
      onSelected: onSelected,
      itemBuilder: (_) => ['Weekly', 'Monthly', 'Yearly']
          .map((e) => PopupMenuItem(value: e, child: Text(e)))
          .toList(),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            selected,
            style: TextStyle(
              fontFamily: 'Helvetica',
              fontSize: 13.sp,
              color: AppColors.primary,
            ),
          ),
          Icon(Icons.keyboard_arrow_down, size: 18.sp, color: AppColors.primary),
        ],
      ),
    );
  }
}

class _EmptyAppointments extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: 32.h),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(10.r),
        border: Border.all(color: AppColors.divider),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.access_time_rounded,
            size: 40.sp,
            color: AppColors.textSecondary,
          ),
          SizedBox(height: 12.h),
          Text(
            'No upcoming appointments',
            style: TextStyle(
              fontFamily: 'Helvetica',
              fontSize: 13.sp,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}

class _AppointmentItem extends StatelessWidget {
  final String patientName;
  final String time;
  final String date;
  final String type;

  const _AppointmentItem({
    required this.patientName,
    required this.time,
    required this.date,
    required this.type,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 10.h),
      padding: EdgeInsets.all(14.w),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(10.r),
        border: Border.all(color: AppColors.divider),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 20.r,
            backgroundColor: AppColors.primary50,
            child: Icon(Icons.person, color: AppColors.primary, size: 20.sp),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  patientName,
                  style: TextStyle(
                    fontFamily: 'Helvetica',
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                    color: AppColors.textPrimary,
                  ),
                ),
                SizedBox(height: 2.h),
                Text(
                  '$date • $time',
                  style: TextStyle(
                    fontFamily: 'Helvetica',
                    fontSize: 12.sp,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
            decoration: BoxDecoration(
              color: AppColors.primary50,
              borderRadius: BorderRadius.circular(20.r),
            ),
            child: Text(
              type,
              style: TextStyle(
                fontFamily: 'Helvetica',
                fontSize: 11.sp,
                color: AppColors.primary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
