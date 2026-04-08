import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../../../core/utils/app_colors.dart';
import 'package:digital_healthcare/features/patient/family/presentation/widgets/select_family_member_dialog.dart';
import '../../domain/entities/lab_test_entity.dart';
import '../controller/lab_test_controller.dart';

class LabTestCardWidget extends GetView<LabTestController> {
  final LabTestEntity test;

  const LabTestCardWidget({super.key, required this.test});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      padding: EdgeInsets.all(10.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10.r),
            child: Image.asset(
              test.imagePath,
              width: 72.w,
              height: 72.w,
              fit: BoxFit.cover,
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  test.name,
                  style: TextStyle(
                    fontFamily: 'Helvetica',
                    fontSize: 13.sp,
                    color: AppColors.textPrimary,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  '\$${test.price.toInt()}',
                  style: TextStyle(
                    fontFamily: 'Helvetica',
                    fontSize: 13.sp,
                    color: AppColors.secondary600,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 8.h),
                SizedBox(
                  height: 32.h,
                  child: ElevatedButton(
                    onPressed: () {
                      controller.onBookNow(test);
                      Get.dialog(SelectFamilyMemberDialog(
                        familyMembers: controller.familyMembers,
                        selectedMember: controller.selectedMember,
                        onConfirm: controller.confirmMember,
                        onRemove: controller.removeFamilyMember,
                        onCreated: controller.addFamilyMember,
                      ));
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                    ),
                    child: Text(
                      'Book Now',
                      style: TextStyle(
                          fontFamily: 'Helvetica', fontSize: 12.sp),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
