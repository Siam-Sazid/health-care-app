import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../../../core/utils/app_colors.dart';
import '../../../../../../shared/widgets/custom_dropdown_field.dart';
import '../../../../../../shared/widgets/primary_button.dart';
import '../controller/lab_test_controller.dart';

class LabCategoryScreen extends GetView<LabTestController> {
  const LabCategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          onPressed: () => Get.back(),
          icon: Icon(Icons.arrow_back_ios,
              size: 20.sp, color: AppColors.textPrimary),
        ),
        title: Text(
          'Home Lab',
          style: TextStyle(
            fontFamily: 'Helvetica',
            fontSize: 16.sp,
            color: AppColors.textPrimary,
          ),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding:
                  EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Choose Your Location',
                    style: TextStyle(
                      fontFamily: 'Helvetica',
                      fontSize: 15.sp,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  SizedBox(height: 16.h),
                  Obx(() => _buildDropdown<String>(
                        label: 'Division',
                        value: controller.selectedDivision.value,
                        items: controller.divisions,
                        onChanged: (v) =>
                            controller.selectedDivision.value = v,
                      )),
                  SizedBox(height: 14.h),
                  Obx(() => _buildDropdown<String>(
                        label: 'District',
                        value: controller.selectedDistrict.value,
                        items: controller.districts,
                        onChanged: (v) =>
                            controller.selectedDistrict.value = v,
                      )),
                  SizedBox(height: 14.h),
                  Obx(() => _buildDropdown<String>(
                        label: 'Area',
                        value: controller.selectedArea.value,
                        items: controller.areas,
                        onChanged: (v) => controller.selectedArea.value = v,
                      )),
                  SizedBox(height: 14.h),
                  Obx(() => _buildDropdown<String>(
                        label: 'Service Provider',
                        value: controller.selectedServiceProvider.value,
                        items: controller.serviceProviders,
                        onChanged: (v) =>
                            controller.selectedServiceProvider.value = v,
                      )),
                ],
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(20.w, 0, 20.w, 24.h),
            child: PrimaryButton(
              text: 'Continue',
              onPressed: controller.onContinueLocation,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDropdown<T>({
    required String label,
    required T? value,
    required List<T> items,
    required ValueChanged<T?> onChanged,
  }) {
    return CustomDropdownField<T>(
      label: label,
      value: value,
      hintText: label,
      items: items
          .map((item) => DropdownMenuItem<T>(
                value: item,
                child: Text(
                  item.toString(),
                  style: TextStyle(
                    fontFamily: 'Helvetica',
                    fontSize: 14.sp,
                    color: AppColors.textPrimary,
                  ),
                ),
              ))
          .toList(),
      onChanged: onChanged,
    );
  }
}
