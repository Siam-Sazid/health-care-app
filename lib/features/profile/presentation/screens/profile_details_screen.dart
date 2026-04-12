import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../core/utils/app_colors.dart';
import '../../shared/widgets/profile_details_dropdown_widget.dart';
import '../../shared/widgets/profile_details_text_field_widget.dart';
import '../controller/profile_details_controller.dart';

class ProfileDetailsScreen extends GetView<ProfileDetailsController> {
  const ProfileDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        leading: IconButton(
          onPressed: Get.back,
          icon: Icon(
            Icons.arrow_back_ios,
            size: 18.sp,
            color: AppColors.textPrimary,
          ),
        ),
        titleSpacing: 0,
        title: Text(
          'Profile Details',
          style: TextStyle(
            fontFamily: 'Helvetica',
            fontSize: 20.sp,
            color: AppColors.textPrimary,
          ),
        ),
      ),
      body: SingleChildScrollView(
        physics: BouncingScrollPhysics(),
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 24.h),
            _buildAvatar(),
            SizedBox(height: 28.h),
            controller.isDoctor
                ? _buildDoctorFields()
                : _buildPatientFields(),
            SizedBox(height: 32.h),
            _buildUpdateButton(),
            SizedBox(height: 24.h),
          ],
        ),
      ),
    );
  }

  Widget _buildAvatar() {
    return Center(
      child: GestureDetector(
        onTap: controller.onPickAvatar,
        child: Stack(
          children: [
            CircleAvatar(
              radius: 45.r,
              backgroundColor: AppColors.neutral200,
              child: Icon(
                Icons.person,
                size: 52.sp,
                color: AppColors.textSecondary,
              ),
            ),
            Positioned(
              bottom: 0,
              right: 0,
              child: Container(
                padding: EdgeInsets.all(6.r),
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.white, width: 2),
                ),
                child: Icon(Icons.edit, size: 12.sp, color: AppColors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ─── Patient Fields ────────────────────────────────────────────
  Widget _buildPatientFields() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ProfileDetailsTextFieldWidget(
          label: 'Name*',
          controller: controller.nameController,
        ),
        SizedBox(height: 16.h),
        ProfileDetailsTextFieldWidget(
          label: 'Age',
          controller: controller.ageController,
          keyboardType: TextInputType.number,
        ),
        SizedBox(height: 16.h),
        Obx(() => ProfileDetailsDropdownWidget(
              label: 'Gender',
              value: controller.selectedGender.value,
              onTap: () => _showStringPicker(
                'Select Gender',
                ProfileDetailsController.genderOptions,
                controller.selectedGender.value,
                controller.onGenderSelected,
              ),
            )),
        SizedBox(height: 16.h),
        Obx(() => ProfileDetailsDropdownWidget(
              label: 'Country',
              value: controller.selectedCountry.value.name,
              leading: Text(
                controller.selectedCountry.value.flag,
                style: TextStyle(fontSize: 20.sp),
              ),
              onTap: _showCountryPicker,
            )),
        SizedBox(height: 16.h),
        _buildPhoneField(),
      ],
    );
  }

  // ─── Doctor Fields ─────────────────────────────────────────────
  Widget _buildDoctorFields() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ProfileDetailsTextFieldWidget(
          label: 'Full Name',
          controller: controller.fullNameController,
        ),
        SizedBox(height: 16.h),
        ProfileDetailsTextFieldWidget(
          label: 'Email',
          controller: controller.emailController,
          keyboardType: TextInputType.emailAddress,
        ),
        SizedBox(height: 16.h),
        Obx(() => ProfileDetailsDropdownWidget(
              label: 'Specialty',
              value: controller.selectedSpecialty.value,
              onTap: () => _showStringPicker(
                'Select Specialty',
                ProfileDetailsController.specialtyOptions,
                controller.selectedSpecialty.value,
                controller.onSpecialtySelected,
              ),
            )),
        SizedBox(height: 16.h),
        Obx(() => ProfileDetailsDropdownWidget(
              label: 'Country of Practice',
              value: controller.selectedCountry.value.name,
              leading: Text(
                controller.selectedCountry.value.flag,
                style: TextStyle(fontSize: 20.sp),
              ),
              onTap: _showCountryPicker,
            )),
        SizedBox(height: 16.h),
        ProfileDetailsTextFieldWidget(
          label: 'Experience',
          controller: controller.experienceController,
          keyboardType: TextInputType.number,
        ),
        SizedBox(height: 16.h),
        ProfileDetailsTextFieldWidget(
          label: 'Biography',
          controller: controller.biographyController,
          maxLines: 4,
        ),
        SizedBox(height: 16.h),
        ProfileDetailsTextFieldWidget(
          label: 'License Number',
          controller: controller.licenseNumberController,
          hint: 'e.g., MD-12345-2024',
        ),
        SizedBox(height: 16.h),
        _buildUploadWidget(),
      ],
    );
  }

  // ─── Phone Field ───────────────────────────────────────────────
  Widget _buildPhoneField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Phone Number',
          style: TextStyle(
            fontFamily: 'Helvetica',
            fontSize: 13.sp,
            color: AppColors.textPrimary,
          ),
        ),
        SizedBox(height: 6.h),
        Row(
          children: [
            Obx(() => GestureDetector(
                  onTap: _showCountryPicker,
                  child: Container(
                    padding: EdgeInsets.symmetric(
                        horizontal: 10.w, vertical: 13.h),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      border: Border.all(color: AppColors.divider),
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          controller.selectedCountry.value.flag,
                          style: TextStyle(fontSize: 18.sp),
                        ),
                        SizedBox(width: 4.w),
                        Text(
                          controller.selectedCountry.value.code,
                          style: TextStyle(
                            fontFamily: 'Helvetica',
                            fontSize: 13.sp,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        SizedBox(width: 4.w),
                        Icon(
                          Icons.keyboard_arrow_down,
                          size: 16.sp,
                          color: AppColors.textSecondary,
                        ),
                      ],
                    ),
                  ),
                )),
            SizedBox(width: 8.w),
            Expanded(
              child: TextField(
                controller: controller.phoneController,
                keyboardType: TextInputType.phone,
                style: TextStyle(
                  fontFamily: 'Helvetica',
                  fontSize: 14.sp,
                  color: AppColors.textPrimary,
                ),
                decoration: InputDecoration(
                  hintText: 'Enter Phone Number',
                  hintStyle:
                      TextStyle(fontSize: 13.sp, color: AppColors.textHint),
                  contentPadding: EdgeInsets.symmetric(
                      horizontal: 14.w, vertical: 13.h),
                  filled: true,
                  fillColor: AppColors.white,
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
                    borderSide: BorderSide(color: AppColors.primary),
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  // ─── Upload Widget ─────────────────────────────────────────────
  Widget _buildUploadWidget() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Upload License Document',
          style: TextStyle(
            fontFamily: 'Helvetica',
            fontSize: 13.sp,
            color: AppColors.textPrimary,
          ),
        ),
        SizedBox(height: 6.h),
        GestureDetector(
          onTap: () {}, // TODO: file picker
          child: Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(vertical: 28.h),
            decoration: BoxDecoration(
              color: AppColors.white,
              border: Border.all(color: AppColors.divider),
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Column(
              children: [
                Icon(
                  Icons.file_upload_outlined,
                  size: 32.sp,
                  color: AppColors.grey,
                ),
                SizedBox(height: 8.h),
                Text(
                  'Click to upload or drag and drop',
                  style: TextStyle(
                    fontFamily: 'Helvetica',
                    fontSize: 13.sp,
                    color: AppColors.textPrimary,
                  ),
                ),
                SizedBox(height: 2.h),
                Text(
                  'PDF, JPG or PNG (MAX. 5MB)',
                  style: TextStyle(
                    fontFamily: 'Helvetica',
                    fontSize: 11.sp,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  // ─── Update Button ─────────────────────────────────────────────
  Widget _buildUpdateButton() {
    return SizedBox(
      width: double.infinity,
      height: 50.h,
      child: ElevatedButton(
        onPressed: controller.onUpdateProfile,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8.r),
          ),
        ),
        child: Text(
          'Update Profile',
          style: TextStyle(
            fontFamily: 'Helvetica',
            fontSize: 15.sp,
            fontWeight: FontWeight.w500,
            color: AppColors.white,
          ),
        ),
      ),
    );
  }

  // ─── Pickers ───────────────────────────────────────────────────
  void _showStringPicker(
    String title,
    List<String> options,
    String selected,
    void Function(String) onSelected,
  ) {
    Get.bottomSheet(
      Container(
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(height: 12.h),
            Container(
              width: 36.w,
              height: 4.h,
              decoration: BoxDecoration(
                color: AppColors.divider,
                borderRadius: BorderRadius.circular(2.r),
              ),
            ),
            SizedBox(height: 12.h),
            Text(
              title,
              style: TextStyle(
                fontFamily: 'Helvetica',
                fontSize: 16.sp,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
            Divider(height: 16.h, color: AppColors.divider),
            ...options.map((o) => ListTile(
                  title: Text(
                    o,
                    style: TextStyle(
                      fontFamily: 'Helvetica',
                      fontSize: 14.sp,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  trailing: o == selected
                      ? Icon(Icons.check, color: AppColors.primary, size: 18.sp)
                      : null,
                  onTap: () {
                    onSelected(o);
                    Get.back();
                  },
                )),
            SizedBox(height: 16.h),
          ],
        ),
      ),
    );
  }

  void _showCountryPicker() {
    Get.bottomSheet(
      Container(
        height: 340.h,
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
        ),
        child: Column(
          children: [
            SizedBox(height: 12.h),
            Container(
              width: 36.w,
              height: 4.h,
              decoration: BoxDecoration(
                color: AppColors.divider,
                borderRadius: BorderRadius.circular(2.r),
              ),
            ),
            SizedBox(height: 12.h),
            Text(
              'Select Country',
              style: TextStyle(
                fontFamily: 'Helvetica',
                fontSize: 16.sp,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
            Divider(height: 16.h, color: AppColors.divider),
            Expanded(
              child: ListView(
                children: ProfileDetailsController.countryOptions
                    .map((c) => ListTile(
                          leading: Text(
                            c.flag,
                            style: TextStyle(fontSize: 22.sp),
                          ),
                          title: Text(
                            c.name,
                            style: TextStyle(
                              fontFamily: 'Helvetica',
                              fontSize: 14.sp,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          trailing: c.name ==
                                  controller.selectedCountry.value.name
                              ? Icon(Icons.check,
                                  color: AppColors.primary, size: 18.sp)
                              : null,
                          onTap: () {
                            controller.onCountrySelected(c);
                            Get.back();
                          },
                        ))
                    .toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
