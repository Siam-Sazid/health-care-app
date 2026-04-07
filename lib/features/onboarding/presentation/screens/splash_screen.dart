import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../core/utils/app_colors.dart';
import '../controller/onboarding_controller.dart';

class SplashScreen extends GetView<OnboardingController> {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.startSplashTimer();
    });

    return Scaffold(
      backgroundColor: AppColors.primary,
      body: Center(
        child: Text(
          'HealthCare App',
          style: TextStyle(
            fontFamily: 'Helvetica',
            fontSize: 24.sp,
            fontWeight: FontWeight.w500,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
