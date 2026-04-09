import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:digital_healthcare/core/utils/app_colors.dart';
import 'package:digital_healthcare/features/patient/family/domain/entities/family_member_entity.dart';
import 'package:digital_healthcare/features/patient/family/presentation/widgets/family_member_info_card.dart';
import 'package:digital_healthcare/features/patient/family/presentation/widgets/select_family_member_dialog.dart';

class FamilyMemberSectionWidget extends StatelessWidget {
  final RxList<FamilyMemberEntity> familyMembers;
  final Rx<FamilyMemberEntity?> selectedMember;
  final void Function(FamilyMemberEntity) onConfirm;
  final void Function(String) onRemove;
  final void Function(FamilyMemberEntity) onCreated;

  const FamilyMemberSectionWidget({
    super.key,
    required this.familyMembers,
    required this.selectedMember,
    required this.onConfirm,
    required this.onRemove,
    required this.onCreated,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final member = selectedMember.value;
      return Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (member != null) ...[
            FamilyMemberInfoCard(member: member),
            SizedBox(height: 8.h),
          ],
          GestureDetector(
            onTap: () => Get.dialog(SelectFamilyMemberDialog(
              familyMembers: familyMembers,
              selectedMember: selectedMember,
              onConfirm: onConfirm,
              onRemove: onRemove,
              onCreated: onCreated,
            )),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  member == null ? 'Add Family Member' : 'Change Family Member',
                  style: TextStyle(
                    fontFamily: 'Helvetica',
                    fontSize: 13.sp,
                    color: AppColors.primary,
                  ),
                ),
                SizedBox(height: 1.h), // 👈 GAP between text & underline
                Container(
                  height: 1.5,
                  width: 140.w, // 👈 adjust OR make dynamic
                  color: AppColors.primary,
                ),
              ],
            ),
          )
        ],
      );
    });
  }
}
