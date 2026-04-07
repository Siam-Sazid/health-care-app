import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../../core/utils/app_colors.dart';
import '../../../../../shared/widgets/primary_button.dart';
import '../controller/appointment_category_controller.dart';
import '../widgets/category_card_widget.dart';

class AppointmentCategoryScreen extends GetView<AppointmentCategoryController> {
  const AppointmentCategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          onPressed: () => Get.back(),
          icon: Icon(Icons.arrow_back_ios, size: 20.sp, color: AppColors.textPrimary),
        ),
        title: Text('Set Appointment', style: TextStyle(fontFamily: 'Helvetica', fontSize: 16.sp, color: AppColors.textPrimary)),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 16.h),
            Text('What do you want to Consult?', style: TextStyle(fontFamily: 'Helvetica', fontSize: 15.sp, color: AppColors.textPrimary)),
            SizedBox(height: 4.h),
            Text('You can Choose One', style: TextStyle(fontFamily: 'Helvetica', fontSize: 12.sp, color: AppColors.textSecondary)),
            SizedBox(height: 16.h),
            Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(vertical: 14.h),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10.r),
                border: Border.all(color: AppColors.divider),
              ),
              child: Text('General', textAlign: TextAlign.center, style: TextStyle(fontFamily: 'Helvetica', fontSize: 14.sp, color: AppColors.textPrimary)),
            ),
            SizedBox(height: 14.h),
            Expanded(
              child: Obx(() => GridView.builder(
                    itemCount: controller.categories.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 12.w,
                      mainAxisSpacing: 12.h,
                      childAspectRatio: 1.2,
                    ),
                    itemBuilder: (context, index) {
                      final category = controller.categories[index];
                      return Obx(() => CategoryCardWidget(
                            category: category,
                            isSelected: controller.selectedCategory.value?.id == category.id,
                            onTap: () => controller.selectCategory(category),
                          ));
                    },
                  )),
            ),
            SizedBox(height: 16.h),
            PrimaryButton(text: 'Continue', onPressed: controller.onContinue),
            SizedBox(height: 24.h),
          ],
        ),
      ),
    );
  }
}
