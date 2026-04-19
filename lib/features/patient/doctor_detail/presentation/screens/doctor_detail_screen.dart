import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../../core/routes/route_names.dart';
import '../../../../../core/utils/app_colors.dart';
import '../../../../../shared/widgets/custom_app_bar.dart';
import '../../../../../shared/widgets/primary_button.dart';
import '../../../my_appointment/shared/widgets/review_rating_sheet.dart';
import '../../domain/entities/doctor_entity.dart';

class DoctorDetailScreen extends StatelessWidget {
  const DoctorDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final args = Get.arguments;
    final DoctorEntity doctor;
    final bool fromAppointment;
    if (args is Map) {
      doctor = args['doctor'] as DoctorEntity;
      fromAppointment = args['fromAppointment'] as bool? ?? false;
    } else {
      doctor = args as DoctorEntity;
      fromAppointment = false;
    }

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const CustomAppBar(title: 'Doctor Details'),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.sp),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Container(
                width: double.infinity,
                height: 220.h,
                color: AppColors.primary,
                child: Image.asset(
                  doctor.imagePath,
                  fit: BoxFit.cover,
                ),
              ),
            ),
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
                            Text(doctor.name, style: TextStyle(fontFamily: 'Helvetica', fontSize: 18.sp, color: AppColors.neutral1000)),
                            SizedBox(height: 2.h),
                            Text(doctor.specialty, style: TextStyle(fontFamily: 'Helvetica', fontSize: 14.sp, color: AppColors.neutral800)),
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
                              Text('${doctor.rating}(${doctor.reviewCount} reviews)', style: TextStyle(fontFamily: 'Helvetica', fontSize: 14.sp, color: AppColors.textSecondary)),
                            ],
                          ),
                          SizedBox(height: 4.h),
                          Text('\$${doctor.price.toInt()}', style: TextStyle(fontFamily: 'Helvetica', fontSize: 16.sp, color: AppColors.secondary600)),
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
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Working Time:', style: TextStyle(fontFamily: 'Helvetica', fontSize: 14.sp, color: AppColors.textPrimary)),
                          SizedBox(height: 4.h),
                          Text(doctor.workingTime, style: TextStyle(fontFamily: 'Helvetica', fontSize: 13.sp, color: AppColors.textSecondary)),
                        ],
                      ),
                      SizedBox(width: 24.w),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Language:', style: TextStyle(fontFamily: 'Helvetica', fontSize: 14.sp, color: AppColors.textPrimary)),
                          SizedBox(height: 4.h),
                          Text(doctor.language, style: TextStyle(fontFamily: 'Helvetica', fontSize: 13.sp, color: AppColors.textSecondary)),
                        ],
                      ),
                      const Spacer(),
                      GestureDetector(
                        onTap: () => Get.toNamed(
                          RouteNames.chat,
                          arguments: doctor,
                        ),
                        child: Container(
                          width: 56.w,
                          height: 56.w,
                          decoration: BoxDecoration(color: AppColors.neutral200, borderRadius: BorderRadius.circular(41073000.r)),
                          child: Icon(Icons.chat_bubble_outline, size: 20.sp, color: AppColors.lightTeal),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 16.h),
                  Text('Biography:', style: TextStyle(fontFamily: 'Helvetica', fontSize: 18.sp, color: AppColors.textPrimary)),
                  SizedBox(height: 6.h),
                  Text(doctor.biography, style: TextStyle(fontFamily: 'Helvetica', fontSize: 14.sp, color: AppColors.textSecondary, height: 1.6)),
                  SizedBox(height: 24.h),
                ],
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(20.w, 0, 20.w, 24.h),
            child: fromAppointment
                ? PrimaryButton(
                    text: 'Write your Review',
                    onPressed: () => showReviewBottomSheet(context),
                  )
                : PrimaryButton(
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
      width: 180.w,
      height: 70.h,
      padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 12.w),
      decoration: BoxDecoration(

        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: AppColors.divider),
      ),
      child: Row(
        children: [
          Container(
              width: 48.w,
              height: 48.w,
              decoration: BoxDecoration(color: AppColors.primary50, borderRadius: BorderRadius.circular(100.r)),
              child: Icon(icon, size: 20.sp, color: AppColors.primary)),
          SizedBox(width: 8.w),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(value, style: TextStyle(fontFamily: 'Helvetica', fontSize: 16.sp, color: AppColors.neutral1000)),
              Text(label, style: TextStyle(fontFamily: 'Helvetica', fontSize: 12.sp, color: AppColors.neutral800)),
            ],
          ),
        ],
      ),
    );
  }
}
