import 'package:country_code_picker/country_code_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../core/utils/app_colors.dart';
import '../../../../shared/widgets/auth_text_field.dart';
import '../../../../shared/widgets/primary_button.dart';
import '../controller/auth_controller.dart';

class FillPersonalInfoScreen extends GetView<AuthController> {
  const FillPersonalInfoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: GestureDetector(
          onTap: () => Get.back(),
          child: Icon(Icons.arrow_back_ios,
              size: 20.sp, color: AppColors.textPrimary),
        ),
        title: Text(
          'Fill up your Personal Info',
          style: TextStyle(
            fontFamily: 'Helvetica',
            fontSize: 17.sp,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 20.h),
            AuthTextField(
              label: 'Name',
              isRequired: true,
              controller: controller.nameController,
              hintText: 'Enter your name',
            ),
            SizedBox(height: 14.h),
            _buildCountryField(context),
            SizedBox(height: 14.h),
            AuthTextField(
              label: 'Age',
              isRequired: false,
              controller: controller.ageController,
              hintText: 'Enter your age',
              keyboardType: TextInputType.number,
            ),
            SizedBox(height: 14.h),
            _buildGenderField(),
            SizedBox(height: 14.h),
            Obx(() => AuthTextField(
                  label: 'Password',
                  isRequired: true,
                  controller: controller.passwordController,
                  hintText: '••••••••••••',
                  isPassword: true,
                  isPasswordVisible: controller.isPasswordVisible.value,
                  onToggleVisibility:
                      controller.togglePasswordVisibility,
                )),
            SizedBox(height: 14.h),
            Obx(() => AuthTextField(
                  label: 'Confirm Password',
                  isRequired: true,
                  hintText: '••••••••••••',
                  isPassword: true,
                  isPasswordVisible:
                      controller.isConfirmPasswordVisible.value,
                  onToggleVisibility:
                      controller.toggleConfirmPasswordVisibility,
                )),
            SizedBox(height: 28.h),
            PrimaryButton(
              text: 'Confirm',
              onPressed: controller.onConfirmPersonalInfo,
            ),
            SizedBox(height: 32.h),
          ],
        ),
      ),
    );
  }

  Widget _buildCountryField(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Country',
          style: TextStyle(
            fontFamily: 'Helvetica',
            fontSize: 13.sp,
            fontWeight: FontWeight.w500,
            color: AppColors.textPrimary,
          ),
        ),
        SizedBox(height: 6.h),
        Container(
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.divider),
            borderRadius: BorderRadius.circular(8.r),
          ),
          child: Row(
            children: [
              Expanded(
                child: CountryCodePicker(
                  onChanged: (code) => controller.setCountry(
                    code.code ?? 'ZA',
                    code.name ?? 'South Africa',
                  ),
                  initialSelection: 'CM',
                  showCountryOnly: true,
                  showOnlyCountryWhenClosed: true,
                  showFlag: true,
                  alignLeft: false,
                  padding: EdgeInsets.symmetric(
                      horizontal: 12.w, vertical: 14.h),
                  textStyle: TextStyle(
                    fontFamily: 'Helvetica',
                    fontSize: 14.sp,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.only(right: 12.w),
                child: Icon(Icons.keyboard_arrow_down,
                    size: 22.sp, color: AppColors.textSecondary),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildGenderField() {
    final genders = ['Male', 'Female', 'Other'];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Gender',
          style: TextStyle(
            fontFamily: 'Helvetica',
            fontSize: 13.sp,
            fontWeight: FontWeight.w500,
            color: AppColors.textPrimary,
          ),
        ),
        SizedBox(height: 6.h),
        Obx(() => DropdownButtonFormField<String>(
              initialValue: controller.selectedGender.value.isEmpty
                  ? null
                  : controller.selectedGender.value,
              hint: Text(
                'Select gender',
                style: TextStyle(
                  fontFamily: 'Helvetica',
                  fontSize: 14.sp,
                  color: AppColors.textHint,
                ),
              ),
              decoration: InputDecoration(
                contentPadding: EdgeInsets.symmetric(
                    horizontal: 14.w, vertical: 14.h),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.r),
                  borderSide: BorderSide(color: AppColors.divider),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.r),
                  borderSide: BorderSide(color: AppColors.divider),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.r),
                  borderSide:
                      BorderSide(color: AppColors.primary, width: 1.5),
                ),
              ),
              items: genders
                  .map((g) => DropdownMenuItem(
                        value: g,
                        child: Text(
                          g,
                          style: TextStyle(
                            fontFamily: 'Helvetica',
                            fontSize: 14.sp,
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ))
                  .toList(),
              onChanged: (value) =>
                  controller.setGender(value ?? ''),
            )),
      ],
    );
  }
}
