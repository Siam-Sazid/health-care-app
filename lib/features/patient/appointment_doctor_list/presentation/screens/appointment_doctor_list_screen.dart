import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../../core/utils/app_colors.dart';
import '../../../../../shared/patients/widgets/popular_doctor_card_widget.dart';
import '../../../../../shared/widgets/custom_app_bar.dart';
import '../controller/appointment_doctor_list_controller.dart';

class AppointmentDoctorListScreen extends GetView<AppointmentDoctorListController> {
  const AppointmentDoctorListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const CustomAppBar(title: 'Set Appointment'),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Column(
          children: [
            SizedBox(height: 12.h),
            Container(
              decoration: BoxDecoration(color: const Color(0xFFF5F5F5), borderRadius: BorderRadius.circular(10.r)),
              child: TextField(
                onChanged: controller.onSearchChanged,
                cursorColor: Colors.black,
                style: TextStyle(fontFamily: 'Helvetica', fontSize: 13.sp, color: AppColors.textPrimary),
                decoration: InputDecoration(
                  hintText: 'Search with doctor name',
                  hintStyle: TextStyle(fontFamily: 'Helvetica', fontSize: 13.sp, color: AppColors.textHint),
                  prefixIcon: Icon(Icons.search, size: 20.sp, color: AppColors.textSecondary),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 13.h),
                ),
              ),
            ),
            SizedBox(height: 16.h),
            Expanded(
              child: Obx(() => ListView.builder(
                    itemCount: controller.filteredDoctors.length,
                    itemBuilder: (context, index) {
                      final doctor = controller.filteredDoctors[index];
                      return PopularDoctorCardWidget(doctor: doctor, onTap: () => controller.onDoctorTapped(doctor));
                    },
                  )),
            ),
          ],
        ),
      ),
    );
  }
}
