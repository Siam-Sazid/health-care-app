import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../../core/utils/app_colors.dart';
import '../../../../../shared/widgets/custom_bottom_nav_bar.dart';
import '../../../../../core/routes/route_names.dart';
import '../../domain/entities/vault_prescription_entity.dart';
import '../../shared/widgets/prescription_detail_sections.dart';
import '../controller/my_document_controller.dart';

class PrescriptionDetailsScreen extends StatelessWidget {
  const PrescriptionDetailsScreen({super.key});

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
                          PrescriptionHeaderSection(prescription: prescription),
                          PrescribedBySection(prescription: prescription),
                          DiagnosisSection(prescription: prescription),
                          if (prescription.medications.isNotEmpty)
                            MedicationsSection(prescription: prescription),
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
