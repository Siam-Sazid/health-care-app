import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../../core/routes/route_names.dart';
import '../../../../../core/utils/app_colors.dart';
import '../../../../../shared/widgets/primary_button.dart';
import '../../domain/entities/doctor_entity.dart';

class DoctorDetailScreen extends StatelessWidget {
  const DoctorDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final doctor = Get.arguments as DoctorEntity;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          onPressed: () => Get.back(),
          icon: Icon(Icons.arrow_back_ios, size: 20.sp, color: AppColors.textPrimary),
        ),
        title: Text('Doctor Details', style: TextStyle(fontFamily: 'Helvetica', fontSize: 16.sp, color: AppColors.textPrimary)),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            height: 220.h,
            color: AppColors.primary,
            child: Image.asset(doctor.imagePath, fit: BoxFit.cover),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 16.h),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(doctor.name, style: TextStyle(fontFamily: 'Helvetica', fontSize: 16.sp, color: AppColors.textPrimary)),
                            SizedBox(height: 2.h),
                            Text(doctor.specialty, style: TextStyle(fontFamily: 'Helvetica', fontSize: 12.sp, color: AppColors.textSecondary)),
                          ],
                        ),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Row(
                            children: [
                              Icon(Icons.star, size: 14.sp, color: AppColors.rating),
                              SizedBox(width: 3.w),
                              Text('${doctor.rating}(${doctor.reviewCount} reviews)', style: TextStyle(fontFamily: 'Helvetica', fontSize: 11.sp, color: AppColors.textSecondary)),
                            ],
                          ),
                          SizedBox(height: 4.h),
                          Text('\$${doctor.price.toInt()}', style: TextStyle(fontFamily: 'Helvetica', fontSize: 14.sp, color: AppColors.primary)),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: 16.h),
                  Row(
                    children: [
                      Expanded(child: _StatBox(icon: Icons.access_time_outlined, value: '${doctor.experienceYears} years', label: 'Experience')),
                      SizedBox(width: 12.w),
                      Expanded(child: _StatBox(icon: Icons.people_outline, value: doctor.patientsCount, label: 'patients')),
                    ],
                  ),
                  SizedBox(height: 16.h),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Working Time:', style: TextStyle(fontFamily: 'Helvetica', fontSize: 13.sp, color: AppColors.textPrimary)),
                            SizedBox(height: 4.h),
                            Text(doctor.workingTime, style: TextStyle(fontFamily: 'Helvetica', fontSize: 12.sp, color: AppColors.textSecondary)),
                          ],
                        ),
                      ),
                      Container(
                        width: 38.w,
                        height: 38.w,
                        decoration: BoxDecoration(color: AppColors.primary.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(10.r)),
                        child: Icon(Icons.chat_bubble_outline, size: 18.sp, color: AppColors.primary),
                      ),
                    ],
                  ),
                  SizedBox(height: 16.h),
                  Text('Biography:', style: TextStyle(fontFamily: 'Helvetica', fontSize: 13.sp, color: AppColors.textPrimary)),
                  SizedBox(height: 6.h),
                  Text(doctor.biography, style: TextStyle(fontFamily: 'Helvetica', fontSize: 12.sp, color: AppColors.textSecondary, height: 1.6)),
                  SizedBox(height: 24.h),
                ],
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(20.w, 0, 20.w, 24.h),
            child: PrimaryButton(
              text: 'Book Appointment',
              onPressed: () => Get.toNamed(
                RouteNames.setAppointment,
                arguments: doctor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _StatBox extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;

  const _StatBox({required this.icon, required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 12.w),
      decoration: BoxDecoration(
        color: const Color(0xFFF5F9FF),
        borderRadius: BorderRadius.circular(10.r),
        border: Border.all(color: AppColors.divider),
      ),
      child: Row(
        children: [
          Icon(icon, size: 20.sp, color: AppColors.primary),
          SizedBox(width: 8.w),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(value, style: TextStyle(fontFamily: 'Helvetica', fontSize: 13.sp, color: AppColors.textPrimary)),
              Text(label, style: TextStyle(fontFamily: 'Helvetica', fontSize: 11.sp, color: AppColors.textSecondary)),
            ],
          ),
        ],
      ),
    );
  }
}
