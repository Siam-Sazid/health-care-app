import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../core/utils/app_colors.dart';
import '../../core/utils/app_images.dart';
import '../widgets/primary_button.dart';

class SuccessScreenArgs {
  final String title;
  final String? subtitle;
  final String buttonText;
  final String nextRoute;

  const SuccessScreenArgs({
    required this.title,
    this.subtitle,
    required this.buttonText,
    required this.nextRoute,
  });
}

class SuccessScreen extends StatelessWidget {
  const SuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final args = Get.arguments as SuccessScreenArgs;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Column(
            children: [
              const Spacer(),
              Image.asset(
                AppImages.success,
                width: 120.w,
                height: 120.w,
              ),
              SizedBox(height: 28.h),
              Text(
                args.title,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: 'Helvetica',
                  fontSize: 20.sp,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
              if (args.subtitle != null) ...[
                SizedBox(height: 10.h),
                Text(
                  args.subtitle!,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: 'Helvetica',
                    fontSize: 13.sp,
                    color: AppColors.textSecondary,
                    height: 1.5,
                  ),
                ),
              ],
              const Spacer(),
              PrimaryButton(
                text: args.buttonText,
                onPressed: () => Get.offAllNamed(args.nextRoute),
              ),
              SizedBox(height: 32.h),
            ],
          ),
        ),
      ),
    );
  }
}
