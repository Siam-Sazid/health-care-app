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
        children: [
          Expanded(
            child: PageView.builder(
              controller: controller.pageController,
              onPageChanged: controller.onIntroPageChanged,
              itemCount: controller.slides.length,
              itemBuilder: (context, index) {
                final slide = controller.slides[index];
                return _SlidePage(
                  imagePath: slide.imagePath,
                  title: slide.title,
                  subtitle: slide.subtitle,
                );
              },
            ),
          ),
          _buildPageIndicator(),
          SizedBox(height: 20.h),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Column(
              children: [
                PrimaryButton(
                  text: 'Sign In',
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
          SizedBox(height: 28.h),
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
          fontWeight: FontWeight.w600,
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
        children: List.generate(controller.slides.length, (index) {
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

class _SlidePage extends StatelessWidget {
  final String imagePath;
  final String title;
  final String subtitle;

  const _SlidePage({
    required this.imagePath,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(height: 16.h),
          _buildImageCard(),
          SizedBox(height: 28.h),
          Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: 'Helvetica',
              fontSize: 20.sp,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),
          SizedBox(height: 10.h),
          Text(
            subtitle,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: 'Helvetica',
              fontSize: 13.sp,
              fontWeight: FontWeight.w400,
              color: AppColors.textSecondary,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildImageCard() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20.r),
      child: Image.asset(
        imagePath,
        width: double.infinity,
        height: 340.h,
        fit: BoxFit.cover,
      ),
    );
  }
}
