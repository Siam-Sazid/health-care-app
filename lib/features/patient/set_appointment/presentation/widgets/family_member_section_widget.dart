import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../../../core/utils/app_colors.dart';
import '../controller/set_appointment_controller.dart';
import 'select_family_member_dialog.dart';

class FamilyMemberSectionWidget extends GetView<SetAppointmentController> {
  const FamilyMemberSectionWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final member = controller.selectedMember.value;
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (member != null) ...[
            Container(
              width: double.infinity,
              padding:
                  EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10.r),
                border: Border.all(color: AppColors.divider),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          member.name,
                          style: TextStyle(
                            fontFamily: 'Helvetica',
                            fontSize: 13.sp,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        SizedBox(height: 3.h),
                        Text(
                          'Mobile No : ${member.mobile}',
                          style: TextStyle(
                            fontFamily: 'Helvetica',
                            fontSize: 11.sp,
                            color: AppColors.textSecondary,
                          ),
                        ),
                        Text(
                          'Email : ${member.email}',
                          style: TextStyle(
                            fontFamily: 'Helvetica',
                            fontSize: 11.sp,
                            color: AppColors.textSecondary,
                          ),
                        ),
                        Text(
                          'Age : ${member.age} Year',
                          style: TextStyle(
                            fontFamily: 'Helvetica',
                            fontSize: 11.sp,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(
                        horizontal: 10.w, vertical: 3.h),
                    decoration: BoxDecoration(
                      color: member.isSelf
                          ? AppColors.primary
                          : AppColors.secondary50,
                      borderRadius: BorderRadius.circular(20.r),
                    ),
                    child: Text(
                      member.relationship,
                      style: TextStyle(
                        fontFamily: 'Helvetica',
                        fontSize: 10.sp,
                        color: member.isSelf
                            ? Colors.white
                            : AppColors.textPrimary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 8.h),
          ],
          GestureDetector(
            onTap: () =>
                Get.dialog(const SelectFamilyMemberDialog()),
            child: Text(
              member == null ? 'Add Family Member' : 'Change Family Member',
              style: TextStyle(
                fontFamily: 'Helvetica',
                fontSize: 13.sp,
                color: AppColors.primary,
              ),
            ),
          ),
        ],
      );
    });
  }
}
