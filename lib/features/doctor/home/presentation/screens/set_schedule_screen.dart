import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../../core/utils/app_colors.dart';
import '../../../../../shared/widgets/custom_text_field.dart';
import '../../../../../shared/widgets/primary_button.dart';
import '../../shared/widgets/set_fees_bottom_sheet.dart';
import '../../shared/widgets/time_slot_button_widget.dart';
import '../../shared/widgets/time_slot_chip_widget.dart';
import '../controller/doctor_home_controller.dart';

class SetScheduleScreen extends GetView<DoctorHomeController> {
  const SetScheduleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: _buildAppBar(),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 16.h),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomTextField(
                      label: 'Working Day',
                      controller: controller.workingDayController,
                      hintText: 'Sun-Fri',
                    ),
                    SizedBox(height: 14.h),
                    CustomTextField(
                      label: 'Working Time',
                      controller: controller.workingTimeController,
                      hintText: 'e.g. 9:00 AM - 5:00 PM',
                    ),
                    SizedBox(height: 20.h),
                    _buildCurrentSlots(),
                    SizedBox(height: 20.h),
                    _buildAddSlots(),
                    SizedBox(height: 20.h),
                  ],
                ),
              ),
            ),
            PrimaryButton(
              text: 'Save Schedule',
              onPressed: () =>  Get.bottomSheet(
                const SetFeesBottomSheet(),
                isScrollControlled: true,
                backgroundColor: Colors.transparent,
              ),
            ),
            SizedBox(height: 32.h),
          ],
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: AppColors.white,
      elevation: 0,
      leading: GestureDetector(
        onTap: Get.back,
        child: Icon(
          Icons.arrow_back_ios,
          size: 18.sp,
          color: AppColors.textPrimary,
        ),
      ),
      title: Text(
        'Set Schedule',
        style: TextStyle(
          fontFamily: 'Helvetica',
          fontSize: 18.sp,
          color: AppColors.textPrimary,
        ),
      ),
    );
  }

  Widget _buildCurrentSlots() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Current Slots:',
          style: TextStyle(
            fontFamily: 'Helvetica',
            fontSize: 14.sp,
            fontWeight: FontWeight.w500,
            color: AppColors.textPrimary,
          ),
        ),
        SizedBox(height: 10.h),
        Obx(() {
          final slots = controller.schedule.value.slots;
          if (slots.isEmpty) {
            return Text(
              'No slots added yet.',
              style: TextStyle(
                fontFamily: 'Helvetica',
                fontSize: 13.sp,
                color: AppColors.textSecondary,
              ),
            );
          }
          return Wrap(
            spacing: 8.w,
            runSpacing: 8.h,
            children: slots
                .map((slot) => TimeSlotChipWidget(
                      slot: slot,
                      onDelete: () => controller.removeSlot(slot),
                    ))
                .toList(),
          );
        }),
      ],
    );
  }

  Widget _buildAddSlots() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Add Time Slot:',
          style: TextStyle(
            fontFamily: 'Helvetica',
            fontSize: 14.sp,
            fontWeight: FontWeight.w500,
            color: AppColors.textPrimary,
          ),
        ),
        SizedBox(height: 10.h),
        Obx(() {
          final currentSlots = controller.schedule.value.slots;
          final available = DoctorHomeController.availableSlots;

          return GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 8.w,
              mainAxisSpacing: 8.h,
              childAspectRatio: 2.6,
            ),
            itemCount: available.length,
            itemBuilder: (_, i) {
              final slot = available[i];
              final isSelected = currentSlots.contains(slot);
              return TimeSlotButtonWidget(
                slot: slot,
                isSelected: isSelected,
                onTap: isSelected
                    ? () => controller.removeSlot(slot)
                    : () => controller.addSlot(slot),
              );
            },
          );
        }),
      ],
    );
  }
}
