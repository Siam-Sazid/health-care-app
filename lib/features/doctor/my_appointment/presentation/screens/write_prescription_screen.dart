import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../../core/utils/app_colors.dart';
import '../../../../../features/patient/my_document/shared/widgets/medication_card_widget.dart';
import '../../../../../shared/widgets/primary_button.dart';
import '../controller/doctor_appointment_controller.dart';

class WritePrescriptionScreen extends GetView<DoctorAppointmentController> {
  const WritePrescriptionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: _buildAppBar(),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 16.h),
                  _buildMedicationList(),
                  SizedBox(height: 12.h),
                  _buildAddMedicineButton(),
                  _buildAddMedicineForm(),
                  SizedBox(height: 20.h),
                ],
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(20.w, 0, 20.w, 32.h),
            child: PrimaryButton(
              text: 'Submit Prescription',
              onPressed: controller.submitPrescription,
            ),
          ),
        ],
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: AppColors.white,
      elevation: 0,
      leading: GestureDetector(
        onTap: Get.back,
        child: Icon(Icons.arrow_back_ios, size: 18.sp, color: AppColors.textPrimary),
      ),
      title: Text(
        'Write Prescription',
        style: TextStyle(
          fontFamily: 'Helvetica',
          fontSize: 18.sp,
          fontWeight: FontWeight.w500,
          color: AppColors.textPrimary,
        ),
      ),
    );
  }

  Widget _buildMedicationList() {
    return Obx(() => Column(
          children: controller.prescriptions
              .map((med) => Padding(
                    padding: EdgeInsets.only(bottom: 12.h),
                    child: MedicationCardWidget(medication: med),
                  ))
              .toList(),
        ));
  }

  Widget _buildAddMedicineButton() {
    return GestureDetector(
      onTap: controller.toggleAddMedicine,
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(vertical: 12.h),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(8.r),
          border: Border.all(color: AppColors.primary),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.add, size: 18.sp, color: AppColors.primary),
            SizedBox(width: 6.w),
            Text(
              'Add Medicine',
              style: TextStyle(
                fontFamily: 'Helvetica',
                fontSize: 14.sp,
                color: AppColors.primary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAddMedicineForm() {
    return Obx(() {
      if (!controller.isAddingMedicine.value) return const SizedBox.shrink();
      return Padding(
        padding: EdgeInsets.only(top: 16.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _FormField(
              label: 'Medicine Name',
              controller: controller.medicineNameController,
              hintText: 'Ibuprofen 400 mg',
            ),
            SizedBox(height: 14.h),
            _FormField(
              label: 'Enter duration in days',
              controller: controller.durationController,
              hintText: '5',
              keyboardType: TextInputType.number,
            ),
            SizedBox(height: 14.h),
            _FormField(
              label: 'Daily dose',
              controller: controller.dailyDoseController,
              hintText: '5',
              keyboardType: TextInputType.number,
            ),
            SizedBox(height: 14.h),
            _FormField(
              label: 'Instructions',
              controller: controller.instructionsController,
              hintText: 'Take with food or milk',
            ),
          ],
        ),
      );
    });
  }
}

class _FormField extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final String hintText;
  final TextInputType keyboardType;

  const _FormField({
    required this.label,
    required this.controller,
    required this.hintText,
    this.keyboardType = TextInputType.text,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontFamily: 'Helvetica',
            fontSize: 13.sp,
            color: AppColors.textPrimary,
          ),
        ),
        SizedBox(height: 6.h),
        TextField(
          controller: controller,
          keyboardType: keyboardType,
          style: TextStyle(
            fontFamily: 'Helvetica',
            fontSize: 14.sp,
            color: AppColors.textPrimary,
          ),
          decoration: InputDecoration(
            hintText: hintText,
            hintStyle: TextStyle(
              fontFamily: 'Helvetica',
              fontSize: 14.sp,
              color: AppColors.textHint,
            ),
            contentPadding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.r),
              borderSide: BorderSide(color: AppColors.divider),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.r),
              borderSide: BorderSide(color: AppColors.divider),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.r),
              borderSide: BorderSide(color: AppColors.primary, width: 1.5),
            ),
          ),
        ),
      ],
    );
  }
}
