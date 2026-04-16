import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../core/utils/app_colors.dart';
import '../../../../shared/widgets/outlined_primary_button.dart';
import '../../../../shared/widgets/primary_button.dart';
import '../controller/onboarding_controller.dart';

class OnboardingIntroScreen extends GetView<OnboardingController> {
  const OnboardingIntroScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: _buildAppBar(),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Image-only PageView with a fixed height — no Expanded, so the
          // text and indicator sit immediately below without any gap.
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: SizedBox(
              height: 340.h,
              child: PageView.builder(
                controller: controller.pageController,
                onPageChanged: (i) => controller.onIntroPageChanged(i),
                itemCount: OnboardingController.slides.length,
                itemBuilder: (context, index) {
                  return ClipRRect(
                    borderRadius: BorderRadius.circular(20.r),
                    child: Image.asset(
                      OnboardingController.slides[index].imagePath,
                      width: double.infinity,
                      height: 340.h,
                      fit: BoxFit.cover,
                    ),
                  );
                },
              ),
            ),
          ),
          SizedBox(height: 24.h),
          // Title + subtitle rendered outside the PageView so they sit
          // directly above the indicator with no extra whitespace.
          Obx(() {
            final slide = OnboardingController
                .slides[controller.currentIntroPage.value];
            return Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Column(
                children: [
                  Text(
                    slide.title,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontFamily: 'Helvetica',
                      fontSize: 20.sp,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  SizedBox(height: 10.h),
                  Text(
                    slide.subtitle,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontFamily: 'Helvetica',
                      fontSize: 13.sp,
                      color: AppColors.textSecondary,
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            );
          }),
          SizedBox(height: 16.h),
          _buildPageIndicator(),
          const Spacer(),
          // Buttons container with primary50 background and top rounded corners.
          Container(
            height: 0.25.sh,
            decoration: BoxDecoration(
              color: AppColors.primary50,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(32.r),
                topRight: Radius.circular(32.r),
              ),
            ),
            padding: EdgeInsets.fromLTRB(20.w, 32.h, 20.w, 28.h),
            child: Column(
              children: [
                PrimaryButton(
                  text: 'Log in',
                  onPressed: controller.onSignIn,
                ),
                SizedBox(height: 12.h),
                OutlinedPrimaryButton(
                  text: 'Create an Account',
                  onPressed: controller.onCreateAccount,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      automaticallyImplyLeading: false,
      centerTitle: true,
      title: Text(
        'HealthCare App',
        style: TextStyle(
          fontFamily: 'Helvetica',
          fontSize: 18.sp,
          color: AppColors.textPrimary,
        ),
      ),
      actions: [
        Obx(() {
          if (controller.currentIntroPage.value != 0) {
            return const SizedBox.shrink();
          }
          return GestureDetector(
            onTap: controller.closeIntro,
            child: Padding(
              padding: EdgeInsets.only(right: 16.w),
              child: Icon(
                Icons.close,
                size: 22.sp,
                color: AppColors.textPrimary,
              ),
            ),
          );
        }),
      ],
    );
  }

  Widget _buildPageIndicator() {
    return Obx(() {
      return Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(OnboardingController.slides.length, (index) {
          final isActive = controller.currentIntroPage.value == index;
          return AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            width: isActive ? 20.w : 8.w,
            height: 4.h,
            margin: EdgeInsets.symmetric(horizontal: 3.w),
            decoration: BoxDecoration(
              color: isActive ? AppColors.primary : const Color(0xFFD9D9D9),
              borderRadius: BorderRadius.circular(2.r),
            ),
          );
        }),
      );
    });
  }
}
