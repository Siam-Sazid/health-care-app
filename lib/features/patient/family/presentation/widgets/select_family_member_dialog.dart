import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:digital_healthcare/core/utils/app_colors.dart';
import 'package:digital_healthcare/features/patient/family/domain/entities/family_member_entity.dart';
import 'package:digital_healthcare/features/patient/family/presentation/widgets/create_family_member_dialog.dart';
import 'package:digital_healthcare/shared/widgets/primary_button.dart';

class SelectFamilyMemberDialog extends StatelessWidget {
  final RxList<FamilyMemberEntity> familyMembers;
  final Rx<FamilyMemberEntity?> selectedMember;
  final void Function(FamilyMemberEntity) onConfirm;
  final void Function(String) onRemove;
  final void Function(FamilyMemberEntity) onCreated;

  const SelectFamilyMemberDialog({
    super.key,
    required this.familyMembers,
    required this.selectedMember,
    required this.onConfirm,
    required this.onRemove,
    required this.onCreated,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
      child: Padding(
        padding: EdgeInsets.all(20.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.end,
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
                  children: familyMembers
                      .map((member) => _FamilyMemberTile(
                            member: member,
                            selectedMember: selectedMember,
                            onRemove: onRemove,
                          ))
                      .toList(),
                )),
            SizedBox(height: 8.h),
            GestureDetector(
              onTap: () => Get.dialog(
                CreateFamilyMemberDialog(onCreated: onCreated),
              ),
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
            //SizedBox(height: 1),
            Container(
              height: 1.5,
              width: 120.w,
              color: AppColors.primary,
            ),
            SizedBox(height: 12.h),
            Obx(() => PrimaryButton(
                  text: 'Confirm Member',
                  onPressed: selectedMember.value != null
                      ? () => onConfirm(selectedMember.value!)
                      : () {},
                )),
          ],
        ),
      ),
    );
  }
}

class _FamilyMemberTile extends StatelessWidget {
  final FamilyMemberEntity member;
  final Rx<FamilyMemberEntity?> selectedMember;
  final void Function(String) onRemove;

  const _FamilyMemberTile({
    required this.member,
    required this.selectedMember,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final isSelected = selectedMember.value?.id == member.id;
      return GestureDetector(
        onTap: () => selectedMember.value = member,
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
                      onTap: () => onRemove(member.id),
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
