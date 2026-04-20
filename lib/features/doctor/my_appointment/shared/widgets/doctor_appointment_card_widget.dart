import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/utils/app_colors.dart';

class DoctorAppointmentCardWidget extends StatelessWidget {
  final String patientName;
  final String condition;
  final DateTime appointmentDateTime;
  final bool isNew;
  final VoidCallback? onJoin;
  final VoidCallback? onCancel;
  final VoidCallback? onWritePrescription;

  const DoctorAppointmentCardWidget({
    super.key,
    required this.patientName,
    required this.condition,
    required this.appointmentDateTime,
    required this.isNew,
    this.onJoin,
    this.onCancel,
    this.onWritePrescription,
  });

  String get _formattedDate {
    const months = ['Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec'];
    final dt = appointmentDateTime;
    final hour = dt.hour == 0 ? 12 : (dt.hour > 12 ? dt.hour - 12 : dt.hour);
    final amPm = dt.hour >= 12 ? 'PM' : 'AM';
    final minute = dt.minute.toString().padLeft(2, '0');
    return '${months[dt.month - 1]} ${dt.day}, ${dt.year} at ${hour.toString().padLeft(2, '0')}:$minute $amPm';
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      padding: EdgeInsets.all(14.w),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(10.r),
        border: Border.all(color: AppColors.divider),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 24.r,
            backgroundColor: AppColors.primary50,
            child: Icon(Icons.person, color: AppColors.primary, size: 24.sp),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Text(
                        patientName,
                        style: TextStyle(
                          fontFamily: 'Helvetica',
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w500,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ),
                    if (isNew)
                      _JoinButton(onTap: onJoin),
                  ],
                ),
                SizedBox(height: 3.h),
                Text(
                  condition,
                  style: TextStyle(
                    fontFamily: 'Helvetica',
                    fontSize: 12.sp,
                    color: AppColors.textSecondary,
                  ),
                ),
                SizedBox(height: 6.h),
                Row(
                  children: [
                    Icon(Icons.calendar_today_outlined, size: 13.sp, color: AppColors.textSecondary),
                    SizedBox(width: 4.w),
                    Expanded(
                      child: Text(
                        _formattedDate,
                        style: TextStyle(
                          fontFamily: 'Helvetica',
                          fontSize: 12.sp,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ),
                    if (isNew && onCancel != null)
                      GestureDetector(
                        onTap: onCancel,
                        child: Text(
                          'Cancel',
                          style: TextStyle(
                            fontFamily: 'Helvetica',
                            fontSize: 12.sp,
                            color: AppColors.error,
                          ),
                        ),
                      ),
                    if (!isNew && onWritePrescription != null)
                      GestureDetector(
                        onTap: onWritePrescription,
                        child: Text(
                          'Write Prescription',
                          style: TextStyle(
                            fontFamily: 'Helvetica',
                            fontSize: 12.sp,
                            color: AppColors.primary,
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
    );
  }
}

class _JoinButton extends StatelessWidget {
  final VoidCallback? onTap;
  const _JoinButton({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 6.h),
        decoration: BoxDecoration(
          color: onTap != null ? AppColors.primary : const Color(0xFF8E8E8E),
          borderRadius: BorderRadius.circular(20.r),
        ),
        child: Text(
          'Join',
          style: TextStyle(
            fontFamily: 'Helvetica',
            fontSize: 13.sp,
            color: AppColors.white,
          ),
        ),
      ),
    );
  }
}
