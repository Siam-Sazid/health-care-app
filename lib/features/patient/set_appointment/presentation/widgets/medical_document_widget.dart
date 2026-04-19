import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../../../core/utils/app_colors.dart';
import '../../../../../../shared/widgets/camera_capture_card_widget.dart';
import '../../../../../../shared/widgets/pick_attachment_widget.dart';
import '../controller/set_appointment_controller.dart';

class MedicalDocumentWidget extends GetView<SetAppointmentController> {
  const MedicalDocumentWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        PickAttachmentWidget(
          attachmentPath: controller.medicalDocumentPath,
          onTap: controller.pickMedicalDocument,
        ),
        SizedBox(height: 8.h),
        Text(
          'Upload any previous report or prescriptions if you have. (Maximum file Size 5 MB.)',
          style: TextStyle(fontFamily: 'Helvetica', fontSize: 11.sp, color: AppColors.textSecondary),
        ),
        SizedBox(height: 12.h),
        Row(
          children: [
            Expanded(child: Divider(color: AppColors.divider, thickness: 1)),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 10.w),
              child: Text('OR', style: TextStyle(fontFamily: 'Helvetica', fontSize: 12.sp, color: AppColors.textSecondary)),
            ),
            Expanded(child: Divider(color: AppColors.divider, thickness: 1)),
          ],
        ),
        SizedBox(height: 12.h),
        CameraCaptureCardWidget(onTap: controller.pickCameraImage),
      ],
    );
  }
}
