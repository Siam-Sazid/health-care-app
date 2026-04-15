import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../core/utils/app_colors.dart';
import '../../../../core/routes/route_names.dart';
import '../../../onboarding/domain/entities/role_entity.dart';
import '../../../patient/my_document/domain/entities/medication_entity.dart';
import '../../../patient/my_document/domain/entities/vault_prescription_entity.dart';
import '../../../patient/my_document/shared/widgets/prescription_detail_sections.dart';

class ConsultationHistoryScreen extends StatelessWidget {
  const ConsultationHistoryScreen({super.key});

  // Mock prescription matching the completed consultation
  static final _prescription = VaultPrescriptionEntity(
    id: 'RX-784875',
    title: 'Digital Prescription',
    prescribedBy: 'Dr. Kwame Mensah',
    specialty: 'Pediatrician',
    prescribedDate: DateTime(2026, 3, 31),
    diagnosis: 'Upper Respiratory Tract Infection',
    isActive: true,
    medications: const [
      MedicationEntity(
        name: 'Amoxicillin 500mg',
        duration: '7 days',
        dosage: '1 capsule',
        frequency: '3 times daily',
        instructions: 'Take with food',
      ),
      MedicationEntity(
        name: 'Ibuprofen 400mg',
        duration: '5 days',
        dosage: '1 tablet',
        frequency: 'As needed (max 3 times daily)',
        instructions: 'Take with food or milk',
      ),
    ],
  );

  @override
  Widget build(BuildContext context) {
    final RoleType role = Get.arguments as RoleType? ?? RoleType.patient;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            _buildAppBar(role),
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
                child: Column(
                  children: [
                    _buildHeroCard(),
                    SizedBox(height: 16.h),
                    _buildDownloadCard(),
                    SizedBox(height: 16.h),
                    _buildPrescriptionCard(),
                    SizedBox(height: 24.h),
                    _buildSaveButton(),
                    // Diaspora has no "Back to Home" — the app bar back
                    // button handles navigation back to their appointment screen
                    if (role != RoleType.diaspora) ...[
                      SizedBox(height: 14.h),
                      _buildBackToHome(role == RoleType.doctor),
                    ],
                    SizedBox(height: 24.h),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── App bar ───────────────────────────────────────────────────────────────

  Widget _buildAppBar(RoleType role) {
    return Container(
      color: Colors.white,
      padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 10.h),
      child: Row(
        children: [
          IconButton(
            onPressed: () => role == RoleType.diaspora
                ? Get.offAllNamed(RouteNames.diasporaMyAppointment)
                : Get.back(),
            icon: Icon(Icons.arrow_back_ios,
                size: 18.sp, color: AppColors.textPrimary),
          ),
          Text(
            'Consultation History',
            style: TextStyle(
              fontFamily: 'Helvetica',
              fontSize: 18.sp,
              color: AppColors.neutral1000,
            ),
          ),
        ],
      ),
    );
  }

  // ── Hero card: checkmark + "Consultation Complete" ────────────────────────

  Widget _buildHeroCard() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: 32.h),
      decoration: BoxDecoration(
        color: AppColors.primary800,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Column(
        children: [
          Container(
            width: 64.w,
            height: 64.w,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.15),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.check_circle_outline_rounded,
              color: Colors.white,
              size: 36.sp,
            ),
          ),
          SizedBox(height: 16.h),
          Text(
            'Consultation Complete',
            style: TextStyle(
              fontFamily: 'Helvetica',
              fontSize: 20.sp,

              color: Colors.white,
            ),
          ),
          SizedBox(height: 6.h),
          Text(
            'Your digital prescription is ready',
            style: TextStyle(
              fontFamily: 'Helvetica',
              fontSize: 13.sp,
              color: Colors.white70,
            ),
          ),
        ],
      ),
    );
  }

  // ── Download prescription card ────────────────────────────────────────────

  Widget _buildDownloadCard() {
    return GestureDetector(
      onTap: () {},
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(vertical: 16.h),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(color: AppColors.divider),
        ),
        child: Column(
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



  Widget _buildPrescriptionCard() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: AppColors.divider),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          PrescriptionHeaderSection(prescription: _prescription),
          PrescribedBySection(prescription: _prescription),
          DiagnosisSection(prescription: _prescription),
          if (_prescription.medications.isNotEmpty)
            MedicationsSection(prescription: _prescription),
        ],
      ),
    );
  }



  Widget _buildSaveButton() {
    return GestureDetector(
      onTap: () {},
      child: Container(
        width: double.infinity,
        height: 52.h,
        decoration: BoxDecoration(
          color: AppColors.primary,
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Center(
          child: Text(
            'Save to Medical Vault',
            style: TextStyle(
              fontFamily: 'Helvetica',
              fontSize: 16.sp,

              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }

  // ── Back to Home text button ──────────────────────────────────────────────

  Widget _buildBackToHome(bool isDoctor) {
    return GestureDetector(
      onTap: () => isDoctor
          ? Get.offAllNamed(RouteNames.doctorHome)
          : Get.offAllNamed(RouteNames.patientHome),
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 16.h),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(color: AppColors.divider),
        ),
        child: Center(
          child: Text(
            'Back to Home',
            style: TextStyle(
              fontFamily: 'Helvetica',
              fontSize: 15.sp,
              color: AppColors.textSecondary,
            ),
          ),
        ),
      ),
    );
  }
}
