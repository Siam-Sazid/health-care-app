import 'package:country_code_picker/country_code_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../../core/utils/app_colors.dart';
import '../../../../../shared/widgets/country_picker_field.dart';
import '../../../../../shared/widgets/custom_dropdown_field.dart';
import '../../../../../shared/widgets/custom_text_field.dart';
import '../../../../../shared/widgets/primary_button.dart';
import '../controller/doctor_registration_controller.dart';
import '../widgets/spoken_languages_field.dart';

class DoctorFillPersonalInfoScreen
    extends GetView<DoctorRegistrationController> {
  const DoctorFillPersonalInfoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: _buildAppBar(),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 6.h),
            _buildStepLabel('Step 1 of 2 - Personal Information'),
            SizedBox(height: 20.h),
            CustomTextField(
              label: 'Full Name',
              controller: controller.fullNameController,
              hintText: 'Tamim',
            ),
            SizedBox(height: 14.h),
            CustomTextField(
              label: 'Email',
              controller: controller.emailController,
              hintText: 'alex@gmail.com',
              keyboardType: TextInputType.emailAddress,
            ),
            SizedBox(height: 14.h),
            Obx(() => CustomDropdownField<String>(
                  label: 'Specialty',
                  value: controller.selectedSpecialty.value,
                  hintText: 'Select specialty',
                  items: DoctorRegistrationController.specialties
                      .map((s) => DropdownMenuItem(
                            value: s,
                            child: Text(
                              s,
                              style: TextStyle(
                                fontFamily: 'Helvetica',
                                fontSize: 14.sp,
                                color: AppColors.textPrimary,
                              ),
                            ),
                          ))
                      .toList(),
                  onChanged: controller.setSpecialty,
                )),
            SizedBox(height: 14.h),
            CountryPickerField(
              label: 'Country of Practice',
              initialSelection: 'CM',
              onChanged: (CountryCode code) => controller.setCountry(
                code.code ?? 'CM',
                code.name ?? 'Cameroon',
              ),
            ),
            SizedBox(height: 14.h),
            // SpokenLanguagesField(
            //   availableLanguages:
            //       DoctorRegistrationController.availableLanguages,
            //   selectedLanguages: controller.spokenLanguages,
            //   onAdd: controller.addLanguage,
            //   onRemove: controller.removeLanguage,
            // ),
            CountryPickerField(
              label: 'Select your preferred Language',
              initialSelection: 'GB',
              onChanged: (CountryCode code) => controller.setLanguage(
                code.code ?? 'GB',
                code.name ?? 'English',
              ),
            ),
            SizedBox(height: 14.h),
            CustomTextField(
              label: 'Experience',
              controller: controller.experienceController,
              hintText: '8',
              keyboardType: TextInputType.number,
            ),
            SizedBox(height: 14.h),
            CustomTextField(
              label: 'Biography',
              controller: controller.biographyController,
              hintText: 'About Biography',
              maxLines: 4,
            ),
            SizedBox(height: 28.h),
            PrimaryButton(
              text: 'Next',
              onPressed: controller.goToStep2,
            ),
            SizedBox(height: 32.h),
          ],
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      leading: GestureDetector(
        onTap: Get.back,
        child: Icon(Icons.arrow_back_ios,
            size: 18.sp, color: AppColors.textPrimary),
      ),
      title: Text(
        'Doctor Information',
        style: TextStyle(
          fontFamily: 'Helvetica',
          fontSize: 18.sp,
          fontWeight: FontWeight.w500,
          color: AppColors.textPrimary,
        ),
      ),
    );
  }

  Widget _buildStepLabel(String text) {
    return Text(
      text,
      style: TextStyle(
        fontFamily: 'Helvetica',
        fontSize: 13.sp,
        color: AppColors.textSecondary,
      ),
    );
  }
}
