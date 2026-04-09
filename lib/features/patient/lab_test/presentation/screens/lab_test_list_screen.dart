import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../../../core/utils/app_colors.dart';
import '../../../../../../shared/widgets/custom_app_bar.dart';
import '../controller/lab_test_controller.dart';
import '../widgets/lab_test_card_widget.dart';

class LabTestListScreen extends GetView<LabTestController> {
  const LabTestListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const CustomAppBar(title: 'Select lab Test'),
      body: Column(
        children: [
          // Search bar
          Container(
            color: Colors.white,
            padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 12.h),
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 14.w),
              decoration: BoxDecoration(
                color: AppColors.background,
                borderRadius: BorderRadius.circular(10.r),
                border: Border.all(color: AppColors.divider),
              ),
              child: Row(
                children: [
                  Icon(Icons.search, size: 20.sp, color: AppColors.textHint),
                  SizedBox(width: 8.w),
                  Expanded(
                    child: TextField(
                      controller: controller.searchController,
                      style: TextStyle(
                          fontFamily: 'Helvetica',
                          fontSize: 13.sp,
                          color: AppColors.textPrimary),
                      decoration: InputDecoration(
                        hintText: 'Search Lab Tests',
                        hintStyle: TextStyle(
                            fontFamily: 'Helvetica',
                            fontSize: 13.sp,
                            color: AppColors.textHint),
                        border: InputBorder.none,
                        isDense: true,
                        contentPadding:
                            EdgeInsets.symmetric(vertical: 10.h),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: Obx(() => ListView.builder(
                  padding: EdgeInsets.symmetric(
                      horizontal: 16.w, vertical: 12.h),
                  itemCount: controller.filteredTests.length,
                  itemBuilder: (_, i) =>
                      LabTestCardWidget(test: controller.filteredTests[i]),
                )),
          ),
        ],
      ),
    );
  }
}
