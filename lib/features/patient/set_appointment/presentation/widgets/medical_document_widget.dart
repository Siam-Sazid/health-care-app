import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../../../core/utils/app_colors.dart';
import '../controller/set_appointment_controller.dart';

class MedicalDocumentWidget extends GetView<SetAppointmentController> {
  const MedicalDocumentWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: controller.pickMedicalDocument,
          child: Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(vertical: 16.h),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10.r),
              border: Border.all(
                color: AppColors.divider,
                style: BorderStyle.solid,
              ),
            ),
            child: Obx(() => Column(
                  children: [
                    Icon(Icons.attach_file_rounded,
                        size: 20.sp, color: AppColors.primary),
                    SizedBox(height: 4.h),
                    Text(
                      controller.medicalDocumentPath.value ?? 'Attachment',
                      style: TextStyle(
                        fontFamily: 'Helvetica',
                        fontSize: 12.sp,
                        color: AppColors.primary,
                      ),
                    ),
                  ],
                )),
          ),
        ),
        SizedBox(height: 8.h),
        Text(
          'Upload any previous report or prescriptions if you have. (Maximum file Size 5 MB.)',
          style: TextStyle(
            fontFamily: 'Helvetica',
            fontSize: 11.sp,
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }
}
