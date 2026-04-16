import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../../core/utils/app_colors.dart';
import '../../../../../shared/widgets/custom_app_bar.dart';
import '../../../../../shared/widgets/primary_button.dart';
import '../../../../../shared/widgets/attachment_picker_widget.dart';
import '../../../../../shared/widgets/camera_capture_card_widget.dart';
import '../controller/prescription_controller.dart';

class PrescriptionScreen extends GetView<PrescriptionController> {
  const PrescriptionScreen({super.key});

  Widget _buildOrDivider() {
    return Center(
      child: Text(
        'OR',
        style: TextStyle(
          fontFamily: 'Helvetica',
          fontSize: 13.sp,
          color: AppColors.textSecondary,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const CustomAppBar(title: 'Upload Prescription'),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 20.h),
            Text(
              'Medical Document',
              style: TextStyle(
                fontFamily: 'Helvetica',
                fontSize: 18.sp,
                color: AppColors.neutral1000,
              ),
            ),
            SizedBox(height: 12.h),
            PickAttachmentWidget(
              attachmentPath: controller.attachmentPath,
              onTap: controller.pickAttachment,
            ),
            SizedBox(height: 8.h),
            Text(
              'Upload any previous report or prescriptions if you have. (Maximum file Size 5 MB )',
              style: TextStyle(
                fontFamily: 'Helvetica',
                fontSize: 12.sp,
                color: AppColors.neutral800,
              ),
            ),
            SizedBox(height: 20.h),
            _buildOrDivider(),
            SizedBox(height: 12.h),
            CameraCaptureCardWidget(onTap: controller.captureFromCamera),
            SizedBox(height: 20.h),
            Text(
              'Remarks',
              style: TextStyle(
                fontFamily: 'Helvetica',
                fontSize: 12.sp,
                color: AppColors.neutral1000,
              ),
            ),
            SizedBox(height: 10.h),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 4.h),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10.r),
                border: Border.all(color: AppColors.divider),
              ),
              child: TextField(
                controller: controller.remarksController,
                maxLines: 5,
                style: TextStyle(
                  fontFamily: 'Helvetica',
                  fontSize: 13.sp,
                  color: AppColors.textPrimary,
                ),
                decoration: InputDecoration(
                  hintText: 'e.g., Sleeping Problem',
                  hintStyle: TextStyle(
                    fontFamily: 'Helvetica',
                    fontSize: 13.sp,
                    color: AppColors.textHint,
                  ),
                  border: InputBorder.none,
                  isDense: true,
                  contentPadding: EdgeInsets.symmetric(vertical: 10.h),
                ),
              ),
            ),
            const Spacer(),
            PrimaryButton(text: 'Submit', onPressed: controller.onSubmit),
            SizedBox(height: 24.h),
          ],
        ),
      ),
    );
  }
}
