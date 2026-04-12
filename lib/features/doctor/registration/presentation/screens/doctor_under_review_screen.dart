import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../../core/routes/route_names.dart';
import '../../../../../core/utils/app_colors.dart';
import '../../../../../shared/widgets/primary_button.dart';

class DoctorUnderReviewScreen extends StatelessWidget {
  const DoctorUnderReviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final args = Get.arguments as Map<String, dynamic>? ?? {};
    final name = args['name'] as String? ?? '';
    final email = args['email'] as String? ?? '';
    final displayName = name.isNotEmpty ? 'Dr. $name' : 'Doctor';

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Column(
            children: [
              const Spacer(),
              // Clock icon
              Container(
                width: 70.w,
                height: 70.w,
                decoration: const BoxDecoration(
                  color: Color(0xFFFFF3E0),
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Icon(
                    Icons.access_time_rounded,
                    size: 36.sp,
                    color: AppColors.secondary600,
                  ),
                ),
              ),
              SizedBox(height: 20.h),
              Text(
                'Application Under Review',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: 'Helvetica',
                  fontSize: 22.sp,
                  color: AppColors.textPrimary,
                ),
              ),
              SizedBox(height: 8.h),
              Text(
                'Thank you for registering, $displayName',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: 'Helvetica',
                  fontSize: 13.sp,
                  color: AppColors.textSecondary,
                ),
              ),
              SizedBox(height: 28.h),
              // Status card
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(20.w),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14.r),
                  border: Border.all(color: AppColors.divider),
                ),
                child: Column(
                  children: [
                    _StatusItem(
                      iconColor: AppColors.white,
                      iconBgColor: AppColors.green,
                      icon: Icons.check_circle_outline_rounded,
                      title: 'Registration Submitted',
                      subtitle: 'Your application has been received successfully',
                    ),
                    SizedBox(height: 18.h),
                    _StatusItem(
                      iconColor: AppColors.white,
                      iconBgColor:AppColors.orange,
                      icon: Icons.access_time_rounded,
                      title: 'Admin Review in Progress',
                      subtitle: 'Our team is verifying your credentials and license',
                    ),
                    SizedBox(height: 18.h),
                    _StatusItem(
                      iconColor: AppColors.textSecondary,
                      iconBgColor: AppColors.paleGrey,
                      icon: Icons.mail_outline_rounded,
                      title: 'Email Notification',
                      subtitle: email.isNotEmpty
                          ? "You'll receive an email at $email once approved"
                          : "You'll receive an email once approved",
                    ),
                  ],
                ),
              ),
              const Spacer(),
              PrimaryButton(
                text: 'Back to Home',
                onPressed: () => Get.offAllNamed(RouteNames.languageSelection),
              ),
              SizedBox(height: 32.h),
            ],
          ),
        ),
      ),
    );
  }


}

class _StatusItem extends StatelessWidget {
  final Color iconColor;
  final Color iconBgColor;
  final IconData icon;
  final String title;
  final String subtitle;

  const _StatusItem({
    required this.iconColor,
    required this.iconBgColor,
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 32.w,
          height: 32.w,
          decoration: BoxDecoration(
            color: iconBgColor,
            shape: BoxShape.circle,
          ),
          child: Icon(icon, size: 20.sp, color: iconColor),
        ),
        SizedBox(width: 14.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontFamily: 'Helvetica',
                  fontSize: 14.sp,

                  color: AppColors.textPrimary,
                ),
              ),
              SizedBox(height: 3.h),
              Text(
                subtitle,
                style: TextStyle(
                  fontFamily: 'Helvetica',
                  fontSize: 12.sp,
                  color: AppColors.textSecondary,
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
