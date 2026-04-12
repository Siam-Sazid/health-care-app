import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import '../../../../../core/utils/app_colors.dart';
import '../../../../../core/utils/app_images.dart';
import '../../../../../shared/widgets/custom_bottom_nav_bar.dart';
import '../../../../../core/routes/route_names.dart';
import '../../domain/entities/vault_prescription_entity.dart';
import '../../shared/widgets/medication_card_widget.dart';
import '../controller/my_document_controller.dart';

class PrescriptionDetailsScreen extends StatelessWidget {
  const PrescriptionDetailsScreen({super.key});

  static const _months = [
    'January', 'February', 'March', 'April', 'May', 'June',
    'July', 'August', 'September', 'October', 'November', 'December',
  ];

  String _formatDate(DateTime d) =>
      '${_months[d.month - 1]} ${d.day}, ${d.year}';

  @override
  Widget build(BuildContext context) {
    final prescription = Get.arguments as VaultPrescriptionEntity;

    return Scaffold(
      backgroundColor: AppColors.background,
      bottomNavigationBar: CustomBottomNavBar(
        currentIndex: 2,
        onTap: (index) {
          if (index == 0) Get.offNamed(RouteNames.patientHome);
          if (index == 1) Get.offNamed(RouteNames.myAppointment);
          if (index == 2) Get.back();
        },
      ),
      body: SafeArea(
        child: Column(
          children: [
            _buildAppBar(),
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // ── Outer card: header → medications ─────────────────
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12.r),
                        border: Border.all(color: AppColors.divider),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildPrescriptionHeader(prescription),
                          _buildPrescribedBy(prescription),
                          _buildDiagnosis(prescription),
                          if (prescription.medications.isNotEmpty)
                            _buildMedications(prescription),
                        ],
                      ),
                    ),
                    SizedBox(height: 20.h),
                    _buildDownloadButton(prescription),
                    SizedBox(height: 20.h),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── App bar ────────────────────────────────────────────────────────────────

  Widget _buildAppBar() {
    return Container(
      color: Colors.white,
      padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 10.h),
      child: Row(
        children: [
          IconButton(
            onPressed: Get.back,
            icon: Icon(Icons.arrow_back_ios,
                size: 18.sp, color: AppColors.textPrimary),
          ),
          Text(
            'Prescription Details',
            style: TextStyle(
              fontFamily: 'Helvetica',
              fontSize: 18.sp,
              fontWeight: FontWeight.w500,
              color: AppColors.neutral1000,
            ),
          ),
        ],
      ),
    );
  }

  // ── Header — only bottom border ────────────────────────────────────────────

  Widget _buildPrescriptionHeader(VaultPrescriptionEntity prescription) {
    return Padding(
      padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
          // SVG document icon in circular primary50 container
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
          // Divider sits inside the padding — spans only content width
          SizedBox(height: 16.h),
          Divider(height: 1, thickness: 1, color: AppColors.divider),
        ],
      ),
    );
  }

  // ── Prescribed By — inside outer card, no individual border ───────────────

  Widget _buildPrescribedBy(VaultPrescriptionEntity prescription) {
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
                _formatDate(prescription.prescribedDate),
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

  // ── Diagnosis — inside outer card ─────────────────────────────────────────

  Widget _buildDiagnosis(VaultPrescriptionEntity prescription) {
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

  // ── Medications — inside outer card ───────────────────────────────────────

  Widget _buildMedications(VaultPrescriptionEntity prescription) {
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

  // ── Download button — outside the card ────────────────────────────────────

  Widget _buildDownloadButton(VaultPrescriptionEntity prescription) {
    final controller = Get.find<MyDocumentController>();
    return GestureDetector(
      onTap: () => controller.downloadPrescription(prescription),
      child: Container(
        width: double.infinity,
        height: 80.h,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(color: AppColors.divider),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.file_download_outlined,
                size: 24.sp, color: AppColors.steelBlue),
            SizedBox(height: 6.h),
            Text(
              'Download prescription',
              style: TextStyle(
                fontFamily: 'Helvetica',
                fontSize: 14.sp,
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
