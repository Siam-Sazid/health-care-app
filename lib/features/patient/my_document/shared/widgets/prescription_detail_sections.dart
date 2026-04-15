import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../../core/utils/app_colors.dart';
import '../../../../../core/utils/app_images.dart';
import '../../domain/entities/vault_prescription_entity.dart';
import 'medication_card_widget.dart';

String formatPrescriptionDate(DateTime d) {
  const months = [
    'January', 'February', 'March', 'April', 'May', 'June',
    'July', 'August', 'September', 'October', 'November', 'December',
  ];
  return '${months[d.month - 1]} ${d.day}, ${d.year}';
}

// ── Header: document icon + title + ID + Active badge + divider ───────────────

class PrescriptionHeaderSection extends StatelessWidget {
  final VaultPrescriptionEntity prescription;

  const PrescriptionHeaderSection({super.key, required this.prescription});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 44.w,
                height: 44.w,
                decoration: const BoxDecoration(
                  color: AppColors.primary50,
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: SvgPicture.asset(
                    AppImages.documentIcon,
                    width: 22.w,
                    height: 22.w,
                    colorFilter: const ColorFilter.mode(
                      AppColors.primary,
                      BlendMode.srcIn,
                    ),
                  ),
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                            'Digital Prescription',
                            style: TextStyle(
                              fontFamily: 'Helvetica',
                              fontSize: 15.sp,
                              fontWeight: FontWeight.w600,
                              color: AppColors.textPrimary,
                            ),
                          ),
                        ),
                        if (prescription.isActive)
                          Container(
                            padding: EdgeInsets.symmetric(
                                horizontal: 8.w, vertical: 3.h),
                            decoration: BoxDecoration(
                              color: const Color(0xFFE8F8F1),
                              borderRadius: BorderRadius.circular(20.r),
                            ),
                            child: Text(
                              'Active',
                              style: TextStyle(
                                fontFamily: 'Helvetica',
                                fontSize: 11.sp,
                                color: AppColors.green,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                      ],
                    ),
                    SizedBox(height: 2.h),
                    Text(
                      'ID: ${prescription.id}',
                      style: TextStyle(
                        fontFamily: 'Helvetica',
                        fontSize: 12.sp,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 16.h),
          Divider(height: 1, thickness: 1, color: AppColors.divider),
        ],
      ),
    );
  }
}

// ── Prescribed By: doctor name, specialty, date ───────────────────────────────

class PrescribedBySection extends StatelessWidget {
  final VaultPrescriptionEntity prescription;

  const PrescribedBySection({super.key, required this.prescription});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Prescribed By',
            style: TextStyle(
              fontFamily: 'Helvetica',
              fontSize: 12.sp,
              color: AppColors.textSecondary,
            ),
          ),
          SizedBox(height: 6.h),
          Text(
            prescription.prescribedBy,
            style: TextStyle(
              fontFamily: 'Helvetica',
              fontSize: 15.sp,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),
          SizedBox(height: 2.h),
          Text(
            prescription.specialty,
            style: TextStyle(
              fontFamily: 'Helvetica',
              fontSize: 13.sp,
              color: AppColors.textSecondary,
            ),
          ),
          SizedBox(height: 8.h),
          Row(
            children: [
              Icon(Icons.access_time_rounded,
                  size: 14.sp, color: AppColors.textSecondary),
              SizedBox(width: 4.w),
              Text(
                formatPrescriptionDate(prescription.prescribedDate),
                style: TextStyle(
                  fontFamily: 'Helvetica',
                  fontSize: 12.sp,
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ── Diagnosis: label + highlighted blue box ───────────────────────────────────

class DiagnosisSection extends StatelessWidget {
  final VaultPrescriptionEntity prescription;

  const DiagnosisSection({super.key, required this.prescription});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 16.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Diagnosis',
            style: TextStyle(
              fontFamily: 'Helvetica',
              fontSize: 14.sp,
              fontWeight: FontWeight.w500,
              color: AppColors.textSecondary,
            ),
          ),
          SizedBox(height: 8.h),
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(14.w),
            decoration: BoxDecoration(
              color: AppColors.primary50,
              borderRadius: BorderRadius.circular(10.r),
            ),
            child: Text(
              prescription.diagnosis,
              style: TextStyle(
                fontFamily: 'Helvetica',
                fontSize: 14.sp,
                color: AppColors.textPrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Medications: section title + MedicationCardWidget list ────────────────────

class MedicationsSection extends StatelessWidget {
  final VaultPrescriptionEntity prescription;

  const MedicationsSection({super.key, required this.prescription});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 16.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Medications',
            style: TextStyle(
              fontFamily: 'Helvetica',
              fontSize: 14.sp,
              fontWeight: FontWeight.w500,
              color: AppColors.textPrimary,
            ),
          ),
          SizedBox(height: 10.h),
          ...prescription.medications.map((med) => Padding(
                padding: EdgeInsets.only(bottom: 10.h),
                child: MedicationCardWidget(medication: med),
              )),
        ],
      ),
    );
  }
}
