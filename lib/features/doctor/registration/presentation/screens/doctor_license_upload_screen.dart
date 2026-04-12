import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../../core/utils/app_colors.dart';
import '../../../../../shared/widgets/custom_text_field.dart';
import '../../../../../shared/widgets/primary_button.dart';
import '../controller/doctor_registration_controller.dart';

class DoctorLicenseUploadScreen extends GetView<DoctorRegistrationController> {
  const DoctorLicenseUploadScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: _buildAppBar(),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 6.h),
            _buildStepLabel('Step 2 of 2 - Personal Information'),
            SizedBox(height: 20.h),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomTextField(
                      label: 'License Number',
                      controller: controller.licenseNumberController,
                      hintText: 'e.g., MD-12345-2024',
                    ),
                    SizedBox(height: 14.h),
                    _buildUploadLabel(),
                    SizedBox(height: 8.h),
                    _buildUploadArea(),
                    SizedBox(height: 14.h),
                    _buildNote(),
                  ],
                ),
              ),
            ),
            SizedBox(height: 16.h),
            PrimaryButton(
              text: 'Submit Registration',
              onPressed: controller.submitRegistration,
            ),
            SizedBox(height: 32.h),
          ],
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      leading: GestureDetector(
        onTap: Get.back,
        child: Icon(Icons.arrow_back_ios,
            size: 18.sp, color: AppColors.textPrimary),
      ),
      title: Text(
        'Doctor Information',
        style: TextStyle(
          fontFamily: 'Helvetica',
          fontSize: 18.sp,
          fontWeight: FontWeight.w500,
          color: AppColors.textPrimary,
        ),
      ),
    );
  }

  Widget _buildStepLabel(String text) {
    return Text(
      text,
      style: TextStyle(
        fontFamily: 'Helvetica',
        fontSize: 13.sp,
        color: AppColors.textSecondary,
      ),
    );
  }

  Widget _buildUploadLabel() {
    return Text(
      'Upload License Document',
      style: TextStyle(
        fontFamily: 'Helvetica',
        fontSize: 13.sp,
        color: AppColors.textPrimary,
      ),
    );
  }

  Widget _buildUploadArea() {
    return GestureDetector(
      onTap: controller.pickLicenseDocument,
      child: Obx(() {
        final fileName = controller.licenseFileName.value;
        return Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(vertical: 28.h, horizontal: 16.w),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10.r),
            border: Border.all(color: AppColors.divider),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.file_upload_outlined,
                size: 32.sp,
                color: AppColors.grey,
              ),
              SizedBox(height: 8.h),
              Text(
                fileName ?? 'Click to upload or drag and drop',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: 'Helvetica',
                  fontSize: 13.sp,
                  color: fileName != null
                      ? AppColors.primary
                      : AppColors.textSecondary,
                ),
              ),
              if (fileName == null) ...[
                SizedBox(height: 4.h),
                Text(
                  'PDF, JPG or PNG (MAX. 5MB)',
                  style: TextStyle(
                    fontFamily: 'Helvetica',
                    fontSize: 12.sp,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ],
          ),
        );
      }),
    );
  }

  Widget _buildNote() {
    return Container(
      padding: EdgeInsets.all(14.w),
      decoration: BoxDecoration(
        color: AppColors.primary50,
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: RichText(
        text: TextSpan(
          children: [
            TextSpan(
              text: 'Note: ',
              style: TextStyle(
                fontFamily: 'Helvetica',
                fontSize: 13.sp,
                fontWeight: FontWeight.w600,
                color: AppColors.primary,
              ),
            ),
            TextSpan(
              text:
                  'Your registration will be reviewed by our admin team within 24-48 hours. '
                  "You'll receive an email once your account is approved.",
              style: TextStyle(
                fontFamily: 'Helvetica',
                fontSize: 13.sp,
                color: AppColors.textSecondary,
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
