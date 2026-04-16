import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/utils/app_colors.dart';
import '../../../features/patient/doctor_detail/domain/entities/doctor_entity.dart';

class PopularDoctorCardWidget extends StatelessWidget {
  final DoctorEntity doctor;
  final VoidCallback onTap;

  const PopularDoctorCardWidget({super.key, required this.doctor, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.only(bottom: 12.h),
        padding: EdgeInsets.all(5.w),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(color: AppColors.divider),
        ),
        child: IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Image inset from all card edges with all-corner radius
              ClipRRect(
                borderRadius: BorderRadius.circular(8.r),
                child: Image.asset(
                  doctor.imagePath,
                  width: 90.w,
                  fit: BoxFit.cover,
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(doctor.name, style: TextStyle(fontFamily: 'Helvetica', fontSize: 13.sp, color: AppColors.textPrimary)),
                    SizedBox(height: 2.h),
                    Text(doctor.specialty, style: TextStyle(fontFamily: 'Helvetica', fontSize: 11.sp, color: AppColors.textSecondary)),
                    SizedBox(height: 6.h),
                    Row(
                      children: [
                        Icon(Icons.star, size: 13.sp, color: AppColors.rating),
                        SizedBox(width: 3.w),
                        Text('${doctor.rating}(${doctor.reviewCount} reviews)', style: TextStyle(fontFamily: 'Helvetica', fontSize: 11.sp, color: AppColors.textSecondary)),
                      ],
                    ),
                    SizedBox(height: 2.h),
                    Text('\$${doctor.price.toInt()}', style: TextStyle(fontFamily: 'Helvetica', fontSize: 12.sp, color: AppColors.secondary600)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
