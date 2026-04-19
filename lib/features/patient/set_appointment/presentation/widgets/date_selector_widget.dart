import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../../../core/utils/app_colors.dart';
import '../controller/set_appointment_controller.dart';

class DateSelectorWidget extends GetView<SetAppointmentController> {
  const DateSelectorWidget({super.key});

  static const _dayNames = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];

  String _dayName(DateTime date) => _dayNames[date.weekday - 1];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildMonthTabs(),
        SizedBox(height: 12.h),
        _buildDayRow(),
      ],
    );
  }

  Widget _buildMonthTabs() {
    return Obx(() => SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: List.generate(controller.months.length, (index) {
              final isSelected = controller.selectedMonthIndex.value == index;
              return GestureDetector(
                onTap: () => controller.onMonthSelected(index),
                child: Container(
                  margin: EdgeInsets.only(right: 8.w),
                  padding:
                      EdgeInsets.symmetric(horizontal: 16.w, vertical: 7.h),
                  decoration: BoxDecoration(
                    color: isSelected ? AppColors.primary : Colors.transparent,
                    borderRadius: BorderRadius.circular(20.r),
                    border: Border.all(
                      color:
                          isSelected ? AppColors.primary : AppColors.divider,
                    ),
                  ),
                  child: Text(
                    controller.months[index],
                    style: TextStyle(
                      fontFamily: 'Helvetica',
                      fontSize: 12.sp,
                      color: isSelected
                          ? Colors.white
                          : AppColors.textPrimary,
                    ),
                  ),
                ),
              );
            }),
          ),
        ));
  }

  Widget _buildDayRow() {
    const visibleCount = 5;
    const gap = 8.0;
    const widthDelta = 14.0;
    const baseHeight = 72.0;
    const selectedHeight = 90.0;

    return LayoutBuilder(
      builder: (context, constraints) {
        final baseWidth = (constraints.maxWidth - gap * (visibleCount - 1)) / visibleCount;
        final selectedWidth = baseWidth + widthDelta;

        return Obx(() {
          final dates = controller.getDatesForSelectedMonth();
          final selected = controller.selectedDate.value;
          return SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: dates.map((date) {
                final isSelected = date.day == selected.day &&
                    date.month == selected.month &&
                    date.year == selected.year;
                return GestureDetector(
                  onTap: () => controller.onDateSelected(date),
                  child: Padding(
                    padding: EdgeInsets.only(right: gap.w),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 220),
                          curve: Curves.easeInOut,
                          width: isSelected ? selectedWidth : baseWidth,
                          height: isSelected ? selectedHeight.h : baseHeight.h,
                          decoration: BoxDecoration(
                            color: isSelected ? AppColors.primary : AppColors.neutral200,
                            borderRadius: BorderRadius.circular(10.r),
                            border: Border.all(
                              color: isSelected ? AppColors.primary200 : AppColors.divider,
                              width: isSelected ? 2 : 1,
                            ),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                '${date.day}',
                                style: TextStyle(
                                  fontFamily: 'Helvetica',
                                  fontSize: isSelected ? 16.sp : 13.sp,
                                  color: isSelected ? Colors.white : AppColors.textPrimary,
                                ),
                              ),
                              SizedBox(height: 4.h),
                              Text(
                                _dayName(date),
                                style: TextStyle(
                                  fontFamily: 'Helvetica',
                                  fontSize: 10.sp,
                                  color: isSelected
                                      ? Colors.white.withValues(alpha: 0.85)
                                      : AppColors.textSecondary,
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 6.h),
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 220),
                          width: 6.w,
                          height: 6.w,
                          decoration: BoxDecoration(
                            color: isSelected ? AppColors.primary : Colors.transparent,
                            shape: BoxShape.circle,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
          );
        });
      },
    );
  }
}
