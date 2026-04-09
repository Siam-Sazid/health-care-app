import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/utils/app_colors.dart';
import '../../domain/entities/my_appointment_entity.dart';

class PastAppointmentCardWidget extends StatelessWidget {
  final MyAppointmentEntity appointment;
  final String formattedDateTime;
  final VoidCallback onTap;

  const PastAppointmentCardWidget({
    super.key,
    required this.appointment,
    required this.formattedDateTime,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 14.h),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(color: AppColors.divider),
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 24.r,
              backgroundImage: AssetImage(appointment.doctor.imagePath),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    appointment.doctor.name,
                    style: TextStyle(
                      fontFamily: 'Helvetica',
                      fontSize: 14.sp,
                      color: AppColors.neutral1000,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(height: 2.h),
                  Text(
                    appointment.doctor.specialty,
                    style: TextStyle(
                      fontFamily: 'Helvetica',
                      fontSize: 12.sp,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Row(
                    children: [
                      Icon(Icons.calendar_today_outlined, size: 12.sp, color: AppColors.textSecondary),
                      SizedBox(width: 4.w),
                      Expanded(
                        child: Text(
                          formattedDateTime,
                          style: TextStyle(
                            fontFamily: 'Helvetica',
                            fontSize: 11.sp,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
