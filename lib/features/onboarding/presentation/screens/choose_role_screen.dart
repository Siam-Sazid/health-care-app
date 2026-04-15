import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/app_images.dart';
import '../../../../shared/widgets/custom_app_bar.dart';
import '../../../../shared/widgets/primary_button.dart';
import '../widgets/role_card_widget.dart';
import '../../domain/entities/role_entity.dart';
import '../controller/onboarding_controller.dart';

class ChooseRoleScreen extends GetView<OnboardingController> {
  const ChooseRoleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const CustomAppBar(title: 'Choose Role'),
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
            SizedBox(height: 20.h),
            Obx(() => PrimaryButton(
                  text: 'Continue',
                  onPressed: controller.continueFromChooseRole,
                  isEnabled: controller.selectedRole.value != null,
                )),
            SizedBox(height: 14.h),
            // Diaspora: selectable like patient/doctor but shows only a
            // border (no background fill) when active, with inner padding
            // acting as the gap between text and the border.
            Obx(() {
              final isSelected =
                  controller.selectedRole.value == RoleType.diaspora;
              return GestureDetector(
                onTap: () => controller.selectRole(RoleType.diaspora),
                child: IntrinsicWidth(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          'Join as a Diaspora',
                          style: TextStyle(
                            fontFamily: 'Helvetica',
                            fontSize: 14.sp,
                            color: AppColors.primary,
                          ),
                        ),
                        SizedBox(height: 4.h),
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          height: 1.5,
                          color: isSelected
                              ? AppColors.primary
                              : Colors.transparent,
                        ),
                      ],
                    ),
                  ),
              );
            }),
            SizedBox(height: 24.h),
          ],
        ),
      ),
    );
  }
}
