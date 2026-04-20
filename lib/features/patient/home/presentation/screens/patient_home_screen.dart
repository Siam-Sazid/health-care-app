import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../../core/routes/route_names.dart';
import '../../../../../core/utils/app_colors.dart';
import '../../../../../core/utils/app_images.dart';
import '../../../../../shared/patients/widgets/appointment_card_widget.dart';
import '../../../../../shared/patients/widgets/emergency_button_widget.dart';
import '../../../../../shared/patients/widgets/popular_doctor_card_widget.dart';
import '../../../../../shared/patients/widgets/service_card_widget.dart';
import '../../../../../shared/widgets/custom_bottom_nav_bar.dart';
import '../controller/patient_home_controller.dart';

class PatientHomeScreen extends GetView<PatientHomeController> {
  const PatientHomeScreen({super.key});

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
                physics: BouncingScrollPhysics(),
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 20.h),
                    _buildTopServices(),
                    SizedBox(height: 24.h),
                    _buildUpcomingAppointments(),
                    SizedBox(height: 24.h),
                    _buildPopularDoctors(),
                    SizedBox(height: 20.h),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: EmergencyButtonWidget(
        onPressed: () => Get.toNamed(RouteNames.emergencyHelp),
      ),
      bottomNavigationBar: Obx(() => CustomBottomNavBar(
            currentIndex: controller.currentNavIndex.value,
            onTap: controller.onNavTapped,
          )),
    );
  }

  Widget _buildHeader() {
    return Container(
      color: Colors.white,
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 14.h),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Hello, Jakuan!', style: TextStyle(fontFamily: 'Helvetica', fontSize: 18.sp, color: AppColors.textPrimary)),
              SizedBox(height: 2.h),
              Text('Ready to Book your Consultation', style: TextStyle(fontFamily: 'Helvetica', fontSize: 12.sp, color: AppColors.textSecondary)),
            ],
          ),
          const Spacer(),
          Container(
            width: 24.w,
            height: 24.w,
          //  decoration: BoxDecoration(color: Colors.white, shape: BoxShape.circle, border: Border.all(color: AppColors.divider)),
            child: SvgPicture.asset(AppImages.notificationIcon,),
          ),
        ],
      ),
    );
  }

  Widget _buildTopServices() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Top services', style: TextStyle(fontFamily: 'Helvetica', fontSize: 18.sp, color: AppColors.textPrimary)),
        SizedBox(height: 12.h),
        SizedBox(
          height: 150.h,
          child: Row(
            children: [
              Expanded(
                child: ServiceCardLarge(
                  label: 'Doctor Consultation',
                  imagePath: AppImages.mockDoctor1,
                  onTap: () => controller.onServiceTapped('consultation'),
                ),
              ),
              SizedBox(width: 10.w),
              Expanded(
                child: Column(
                  children: [
                    Expanded(child: ServiceCardSmall(label: 'Lab Test', imagePath: AppImages.labTest, color: AppColors.secondary50, onTap: () => controller.onServiceTapped('lab_test'))),
                    SizedBox(height: 8.h),
                    Expanded(child: ServiceCardSmall(label: 'Prescription', imagePath: AppImages.prescription, color: AppColors.blueLight, showUploadBadge: true, onTap: () => controller.onServiceTapped('prescription'))),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildUpcomingAppointments() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Upcoming Appointments', style: TextStyle(fontFamily: 'Helvetica', fontSize: 18.sp, color: AppColors.textPrimary)),
        SizedBox(height: 12.h),
        Obx(() => Column(
              children: controller.appointments
                  .map((a) => Padding(
                        padding: EdgeInsets.only(bottom: 10.h),
                        child: AppointmentCardWidget(
                          appointment: a,
                          onJoin: a.isJoined ? null : () => Get.toNamed(RouteNames.videoCall),
                        ),
                      ))
                  .toList(),
            )),
      ],
    );
  }

  Widget _buildPopularDoctors() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Popular Doctors', style: TextStyle(fontFamily: 'Helvetica', fontSize: 18.sp, color: AppColors.textPrimary)),
            GestureDetector(
              onTap: controller.onSeeAllDoctors,
              child: Text('See All', style: TextStyle(fontFamily: 'Helvetica', fontSize: 13.sp, color: AppColors.primary)),
            ),
          ],
        ),
        SizedBox(height: 12.h),
        Obx(() => Column(
              children: controller.doctors
                  .map((d) => PopularDoctorCardWidget(doctor: d, onTap: () => controller.onDoctorTapped(d)))
                  .toList(),
            )),
      ],
    );
  }

}
