import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../../core/utils/app_colors.dart';
import '../../../../../shared/widgets/custom_app_bar.dart';
import '../../../../../shared/widgets/custom_text_field.dart';
import '../../../../../shared/widgets/primary_button.dart';
import '../controller/webinar_controller.dart';

class WebinarScreen extends GetView<WebinarController> {
  const WebinarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const CustomAppBar(title: 'Webinar Announcement'),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomTextField(
              label: 'Webinar Tittle',
              controller: controller.titleController,
              hintText: 'Enter webinar title',
            ),
            SizedBox(height: 16.h),
            _PickerField(
              label: 'Select your Webinar Date',
              icon: Icons.calendar_today_outlined,
              valueObs: controller.selectedDate,
              displayText: (v) => controller.formattedDate,
              hintText: 'Select date',
              onTap: () => controller.pickDate(context),
            ),
            SizedBox(height: 16.h),
            _PickerField(
              label: 'Select your Webinar Time',
              icon: Icons.access_time_outlined,
              valueObs: controller.selectedTime,
              displayText: (v) => controller.formattedTime,
              hintText: 'Select time',
              onTap: () => controller.pickTime(context),
            ),
            SizedBox(height: 16.h),
            CustomTextField(
              label: 'Describe your Webinar',
              controller: controller.descriptionController,
              hintText: 'Enter description',
              maxLines: 5,
            ),
            SizedBox(height: 32.h),
            Obx(() => PrimaryButton(
                  text: 'Submit Webinar',
                  onPressed: controller.onSubmit,
                  isEnabled: controller.isFormValid,
                )),
          ],
        ),
      ),
    );
  }
}

class _PickerField extends StatelessWidget {
  final String label;
  final IconData icon;
  final Rx valueObs;
  final String Function(dynamic) displayText;
  final String hintText;
  final VoidCallback onTap;

  const _PickerField({
    required this.label,
    required this.icon,
    required this.valueObs,
    required this.displayText,
    required this.hintText,
    required this.onTap,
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
        Obx(() {
          final value = valueObs.value;
          final hasValue = value != null;
          return GestureDetector(
            onTap: onTap,
            child: Container(
              width: double.infinity,
              padding:
                  EdgeInsets.symmetric(horizontal: 14.w, vertical: 14.h),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8.r),
                border: Border.all(color: AppColors.divider),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      hasValue ? displayText(value) : hintText,
                      style: TextStyle(
                        fontFamily: 'Helvetica',
                        fontSize: 14.sp,
                        color: hasValue
                            ? AppColors.textPrimary
                            : AppColors.textHint,
                      ),
                    ),
                  ),
                  Icon(icon,
                      size: 18.sp, color: AppColors.textSecondary),
                ],
              ),
            ),
          );
        }),
      ],
    );
  }
}
