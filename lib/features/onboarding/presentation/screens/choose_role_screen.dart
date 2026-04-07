import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/app_images.dart';
import '../../../../shared/widgets/primary_button.dart';
import '../../../../shared/widgets/role_card_widget.dart';
import '../../domain/entities/role_entity.dart';
import '../controller/onboarding_controller.dart';

class ChooseRoleScreen extends GetView<OnboardingController> {
  const ChooseRoleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: GestureDetector(
          onTap: () => Get.back(),
          child: Icon(
            Icons.arrow_back_ios,
            size: 20.sp,
            color: AppColors.textPrimary,
          ),
        ),
        title: Text(
          'Choose Role',
          style: TextStyle(
            fontFamily: 'Helvetica',
            fontSize: 18.sp,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 20.h),
            Text(
              'Are you Patients or Doctors ?',
              style: TextStyle(
                fontFamily: 'Helvetica',
                fontSize: 15.sp,
                fontWeight: FontWeight.w400,
                color: AppColors.textPrimary,
              ),
            ),
            SizedBox(height: 16.h),
            Obx(() => RoleCardWidget(
                  title: 'Patients',
                  imagePath: AppImages.patient,
                  isSelected: controller.selectedRole.value == RoleType.patient,
                  onTap: () => controller.selectRole(RoleType.patient),
                )),
            SizedBox(height: 12.h),
            Obx(() => RoleCardWidget(
                  title: 'Doctors',
                  imagePath: AppImages.doctor,
                  isSelected: controller.selectedRole.value == RoleType.doctor,
                  onTap: () => controller.selectRole(RoleType.doctor),
                )),
            const Spacer(),
            Obx(() => PrimaryButton(
                  text: 'Continue',
                  onPressed: controller.continueFromChooseRole,
                  isEnabled: controller.selectedRole.value != null,
                )),
            SizedBox(height: 24.h),
          ],
        ),
      ),
    );
  }
}
