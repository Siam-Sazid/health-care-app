import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../../core/utils/app_colors.dart';
import '../../../../../core/utils/app_images.dart';
import '../../../../../shared/patients/widgets/appointment_card_widget.dart';
import '../../../../../shared/patients/widgets/emergency_button_widget.dart';
import '../../../../../shared/patients/widgets/popular_doctor_card_widget.dart';
import '../../../../../shared/patients/widgets/service_card_widget.dart';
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
      floatingActionButton: const EmergencyButtonWidget(),
      bottomNavigationBar: _buildBottomNav(),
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
            width: 38.w,
            height: 38.w,
            decoration: BoxDecoration(color: Colors.white, shape: BoxShape.circle, border: Border.all(color: AppColors.divider)),
            child: Icon(Icons.notifications_outlined, size: 20.sp, color: AppColors.textPrimary),
          ),
        ],
      ),
    );
  }

  Widget _buildTopServices() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Top services', style: TextStyle(fontFamily: 'Helvetica', fontSize: 15.sp, color: AppColors.textPrimary)),
        SizedBox(height: 12.h),
        SizedBox(
          height: 130.h,
          child: Row(
            children: [
              Expanded(
                child: ServiceCardLarge(
                  label: 'Doctor Consultation',
                  imagePath: AppImages.doctorConsultation,
                  onTap: () => controller.onServiceTapped('consultation'),
                ),
              ),
              SizedBox(width: 10.w),
              Expanded(
                child: Column(
                  children: [
                    Expanded(child: ServiceCardSmall(label: 'Lab Test', imagePath: AppImages.labTest, color: AppColors.secondary50, onTap: () => controller.onServiceTapped('lab_test'))),
                    SizedBox(height: 8.h),
                    Expanded(child: ServiceCardSmall(label: 'Prescription', imagePath: AppImages.prescription, color: AppColors.blueLight, onTap: () => controller.onServiceTapped('prescription'))),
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
        Text('Upcoming Appointments', style: TextStyle(fontFamily: 'Helvetica', fontSize: 15.sp, color: AppColors.textPrimary)),
        SizedBox(height: 12.h),
        Obx(() => Column(
              children: controller.appointments
                  .map((a) => Padding(
                        padding: EdgeInsets.only(bottom: 10.h),
                        child: AppointmentCardWidget(appointment: a),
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
            Text('Popular Doctors', style: TextStyle(fontFamily: 'Helvetica', fontSize: 15.sp, color: AppColors.textPrimary)),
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

  Widget _buildBottomNav() {
    const items = [
      {'icon': Icons.home_outlined, 'activeIcon': Icons.home, 'label': 'Home'},
      {'icon': Icons.calendar_today_outlined, 'activeIcon': Icons.calendar_today, 'label': 'My appointment'},
      {'icon': Icons.description_outlined, 'activeIcon': Icons.description, 'label': 'My Document'},
      {'icon': Icons.person_outline, 'activeIcon': Icons.person, 'label': 'Profile'},
    ];

    return Obx(() => BottomNavigationBar(
          currentIndex: controller.currentNavIndex.value,
          onTap: controller.onNavTapped,
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.white,
          selectedItemColor: AppColors.primary,
          unselectedItemColor: AppColors.textSecondary,
          selectedLabelStyle: TextStyle(fontFamily: 'Helvetica', fontSize: 10.sp),
          unselectedLabelStyle: TextStyle(fontFamily: 'Helvetica', fontSize: 10.sp),
          elevation: 8,
          items: items
              .map((item) => BottomNavigationBarItem(
                    icon: Icon(item['icon'] as IconData),
                    activeIcon: Icon(item['activeIcon'] as IconData),
                    label: item['label'] as String,
                  ))
              .toList(),
        ));
  }
}
