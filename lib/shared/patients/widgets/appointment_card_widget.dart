import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/utils/app_colors.dart';
import '../../../features/patient/home/domain/entities/appointment_entity.dart';

String _formatDateTime(DateTime dt) {
  const months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
  final hour = dt.hour > 12 ? dt.hour - 12 : (dt.hour == 0 ? 12 : dt.hour);
  final min = dt.minute.toString().padLeft(2, '0');
  final period = dt.hour >= 12 ? 'PM' : 'AM';
  return '${months[dt.month - 1]} ${dt.day}, ${dt.year} at $hour:$min $period';
}

class AppointmentCardWidget extends StatelessWidget {
  final AppointmentEntity appointment;

  const AppointmentCardWidget({super.key, required this.appointment});

  @override
  Widget build(BuildContext context) {
    return appointment.type == AppointmentType.doctor
        ? _DoctorAppointmentCard(appointment: appointment)
        : _ReminderCard(appointment: appointment);
  }
}

class _DoctorAppointmentCard extends StatelessWidget {
  final AppointmentEntity appointment;
  const _DoctorAppointmentCard({required this.appointment});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 14.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: AppColors.divider),
      ),
      child: Row(
        children: [
          Icon(Icons.favorite_border, size: 20.sp, color: AppColors.textSecondary),
          SizedBox(width: 10.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(appointment.doctorName ?? '', style: TextStyle(fontFamily: 'Helvetica', fontSize: 13.sp, color: AppColors.textPrimary)),
                SizedBox(height: 2.h),
                Text(appointment.specialty ?? '', style: TextStyle(fontFamily: 'Helvetica', fontSize: 11.sp, color: AppColors.textSecondary)),
                SizedBox(height: 6.h),
                Row(
                  children: [
                    Icon(Icons.calendar_today_outlined, size: 12.sp, color: AppColors.textSecondary),
                    SizedBox(width: 4.w),
                    Text(_formatDateTime(appointment.dateTime), style: TextStyle(fontFamily: 'Helvetica', fontSize: 11.sp, color: AppColors.textSecondary)),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(width: 8.w),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 7.h),
            decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(20.r)),
            child: Text('Join', style: TextStyle(fontFamily: 'Helvetica', fontSize: 12.sp, color: Colors.white)),
          ),
        ],
      ),
    );
  }
}

class _ReminderCard extends StatelessWidget {
  final AppointmentEntity appointment;
  const _ReminderCard({required this.appointment});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 14.h),
      decoration: BoxDecoration(
        color: AppColors.primary50,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(appointment.title ?? '', style: TextStyle(fontFamily: 'Helvetica', fontSize: 13.sp, color: AppColors.textPrimary)),
          SizedBox(height: 6.h),
          Row(
            children: [
              Icon(Icons.calendar_today_outlined, size: 12.sp, color: AppColors.textSecondary),
              SizedBox(width: 4.w),
              Text(_formatDateTime(appointment.dateTime), style: TextStyle(fontFamily: 'Helvetica', fontSize: 11.sp, color: AppColors.textSecondary)),
            ],
          ),
        ],
      ),
    );
  }
}
