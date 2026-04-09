import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../../../core/utils/app_colors.dart';
import '../controller/set_appointment_controller.dart';

class TimeSlotWidget extends GetView<SetAppointmentController> {
  const TimeSlotWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() => Wrap(
          spacing: 10.w,
          runSpacing: 10.h,
          children: controller.timeSlots.map((time) {
            final isSelected = controller.selectedTime.value == time;
            return GestureDetector(
              onTap: () => controller.onTimeSelected(time),
              child: Container(
                padding:
                    EdgeInsets.symmetric(horizontal: 14.w, vertical: 9.h),
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.primary : Colors.white,
                  borderRadius: BorderRadius.circular(20.r),
                  border: Border.all(
                    color: isSelected ? AppColors.primary : AppColors.divider,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.access_time,
                      size: 14.sp,
                      color: isSelected
                          ? Colors.white
                          : AppColors.textSecondary,
                    ),
                    SizedBox(width: 6.w),
                    Text(
                      time,
                      style: TextStyle(
                        fontFamily: 'Helvetica',
                        fontSize: 12.sp,
                        color: isSelected
                            ? Colors.white
                            : AppColors.textPrimary,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        ));
  }
}
