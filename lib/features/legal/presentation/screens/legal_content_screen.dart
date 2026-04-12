import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/app_images.dart';
import '../controller/legal_controller.dart';

class LegalContentScreen extends GetView<LegalController> {
  const LegalContentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        leading: IconButton(
          onPressed: Get.back,
          icon: Icon(Icons.arrow_back_ios, size: 18.sp, color: AppColors.textPrimary),
        ),
        titleSpacing: 0,
        title: Obx(() => Text(
              controller.content.value.title,
              style: TextStyle(
                fontFamily: 'Helvetica',
                fontSize: 18.sp,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            )),
      ),
      body: SingleChildScrollView(
        physics: BouncingScrollPhysics(),
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _LegalImageCard(),
            SizedBox(height: 20.h),
            Obx(() => Text(
                  controller.content.value.content,
                  style: TextStyle(
                    fontFamily: 'Helvetica',
                    fontSize: 13.sp,
                    color: AppColors.textSecondary,
                    height: 1.6,
                  ),
                )),
            SizedBox(height: 32.h),
          ],
        ),
      ),
    );
  }
}

class _LegalImageCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: MediaQuery.of(context).size.height * 0.25,
      decoration: BoxDecoration(
        color: AppColors.neutral50,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Center(
        child: Image.asset(
          AppImages.legalIcon,
          height: 120.h,
          fit: BoxFit.contain,
          errorBuilder: (_, __, ___) => Icon(
            Icons.shield_outlined,
            size: 80.sp,
            color: AppColors.textSecondary,
          ),
        ),
      ),
    );
  }
}
