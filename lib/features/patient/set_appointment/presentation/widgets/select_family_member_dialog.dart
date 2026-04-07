import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../../../core/utils/app_colors.dart';
import '../../../../../../shared/widgets/primary_button.dart';
import '../../domain/entities/family_member_entity.dart';
import '../controller/set_appointment_controller.dart';
import 'create_family_member_dialog.dart';

class SelectFamilyMemberDialog extends GetView<SetAppointmentController> {
  const SelectFamilyMemberDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
      child: Padding(
        padding: EdgeInsets.all(20.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Select Family Member',
                  style: TextStyle(
                    fontFamily: 'Helvetica',
                    fontSize: 15.sp,
                    color: AppColors.textPrimary,
                  ),
                ),
                GestureDetector(
                  onTap: () => Get.back(),
                  child: Icon(Icons.close,
                      size: 20.sp, color: AppColors.textSecondary),
                ),
              ],
            ),
            SizedBox(height: 14.h),
            Obx(() => Column(
                  children: controller.familyMembers
                      .map((member) => _FamilyMemberTile(member: member))
                      .toList(),
                )),
            SizedBox(height: 8.h),
            GestureDetector(
              onTap: () => Get.dialog(const CreateFamilyMemberDialog()),
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 6.h),
                child: Text(
                  'Add Family Member',
                  style: TextStyle(
                    fontFamily: 'Helvetica',
                    fontSize: 13.sp,
                    color: AppColors.primary,
                  ),
                ),
              ),
            ),
            SizedBox(height: 12.h),
            Obx(() => PrimaryButton(
                  text: 'Confirm Member',
                  onPressed: controller.selectedMember.value != null
                      ? () => controller
                          .confirmMember(controller.selectedMember.value!)
                      : () {},
                )),
          ],
        ),
      ),
    );
  }
}

class _FamilyMemberTile extends GetView<SetAppointmentController> {
  final FamilyMemberEntity member;

  const _FamilyMemberTile({required this.member});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final isSelected = controller.selectedMember.value?.id == member.id;
      return GestureDetector(
        onTap: () => controller.selectedMember.value = member,
        child: Container(
          margin: EdgeInsets.only(bottom: 10.h),
          padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
          decoration: BoxDecoration(
            color: isSelected
                ? AppColors.primary.withValues(alpha: 0.07)
                : Colors.white,
            borderRadius: BorderRadius.circular(10.r),
            border: Border.all(
              color: isSelected ? AppColors.primary : AppColors.divider,
            ),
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
              Row(
                children: [
                  _RelationshipBadge(label: member.relationship),
                  if (!member.isSelf) ...[
                    SizedBox(width: 6.w),
                    GestureDetector(
                      onTap: () {},
                      child: Icon(Icons.edit_outlined,
                          size: 16.sp, color: AppColors.textSecondary),
                    ),
                    SizedBox(width: 4.w),
                    GestureDetector(
                      onTap: () =>
                          controller.removeFamilyMember(member.id),
                      child: Icon(Icons.delete_outline,
                          size: 16.sp, color: AppColors.error),
                    ),
                  ],
                ],
              ),
            ],
          ),
        ),
      );
    });
  }
}

class _RelationshipBadge extends StatelessWidget {
  final String label;

  const _RelationshipBadge({required this.label});

  @override
  Widget build(BuildContext context) {
    final isSelf = label.toLowerCase() == 'self';
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 3.h),
      decoration: BoxDecoration(
        color: isSelf ? AppColors.primary : AppColors.secondary50,
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontFamily: 'Helvetica',
          fontSize: 10.sp,
          color: isSelf ? Colors.white : AppColors.textPrimary,
        ),
      ),
    );
  }
}
