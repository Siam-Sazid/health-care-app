import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/utils/app_colors.dart';
import '../../domain/entities/medication_entity.dart';

class MedicationCardWidget extends StatelessWidget {
  final MedicationEntity medication;

  const MedicationCardWidget({super.key, required this.medication});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(14.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10.r),
        border: Border.all(color: AppColors.divider),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  medication.name,
                  style: TextStyle(
                    fontFamily: 'Helvetica',
                    fontSize: 16.sp,

                    color: AppColors.textPrimary,
                  ),
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                decoration: BoxDecoration(
                  color: AppColors.background,
                  borderRadius: BorderRadius.circular(20.r),
                  border: Border.all(color: AppColors.divider),
                ),
                child: Text(
                  medication.duration,
                  style: TextStyle(
                    fontFamily: 'Helvetica',
                    fontSize: 11.sp,
                    color: AppColors.textSecondary,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 8.h),
          _InfoRow(label: 'Dosage', value: medication.dosage),
          SizedBox(height: 4.h),
          _InfoRow(label: 'Frequency', value: medication.frequency),
          SizedBox(height: 4.h),
          _InfoRow(label: 'Instructions', value: medication.instructions),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;

  const _InfoRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        children: [
          TextSpan(
            text: '$label: ',
            style: TextStyle(
              fontFamily: 'Helvetica',
              fontSize: 14.sp,
              color: AppColors.textPrimary,
            ),
          ),
          TextSpan(
            text: value,
            style: TextStyle(
              fontFamily: 'Helvetica',
              fontSize: 12.sp,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}
