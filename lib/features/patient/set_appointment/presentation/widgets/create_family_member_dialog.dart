import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../../../core/utils/app_colors.dart';
import '../../../../../../shared/widgets/custom_dropdown_field.dart';
import '../../../../../../shared/widgets/custom_text_field.dart';
import '../../../../../../shared/widgets/primary_button.dart';
import '../../data/models/family_member_model.dart';
import '../controller/set_appointment_controller.dart';

class CreateFamilyMemberDialog extends StatefulWidget {
  const CreateFamilyMemberDialog({super.key});

  @override
  State<CreateFamilyMemberDialog> createState() =>
      _CreateFamilyMemberDialogState();
}

class _CreateFamilyMemberDialogState extends State<CreateFamilyMemberDialog> {
  final _nameController = TextEditingController();
  final _mobileController = TextEditingController();
  final _emailController = TextEditingController();
  final _ageController = TextEditingController();
  final _relationshipController = TextEditingController();
  String? _selectedGender;

  final _genders = ['Male', 'Female', 'Other'];

  @override
  void dispose() {
    _nameController.dispose();
    _mobileController.dispose();
    _emailController.dispose();
    _ageController.dispose();
    _relationshipController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
      child: SingleChildScrollView(
        padding: EdgeInsets.all(20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Create Family Member',
                  style: TextStyle(
                    fontFamily: 'Helvetica',
                    fontSize: 15.sp,
                    color: AppColors.textPrimary,
                  ),
                ),
                GestureDetector(
                  onTap: () => Get.back(),
                  child: Icon(Icons.close,
                      size: 20.sp, color: AppColors.textSecondary),
                ),
              ],
            ),
            SizedBox(height: 16.h),
            CustomTextField(
              label: 'Name',
              controller: _nameController,
              hintText: 'e.g. Jack',
            ),
            SizedBox(height: 12.h),
            CustomTextField(
              label: 'Mobile',
              controller: _mobileController,
              hintText: 'e.g. +8801XXXXXXXX',
              keyboardType: TextInputType.phone,
            ),
            SizedBox(height: 12.h),
            CustomTextField(
              label: 'Email',
              controller: _emailController,
              hintText: 'e.g. jack@gmail.com',
              keyboardType: TextInputType.emailAddress,
            ),
            SizedBox(height: 12.h),
            CustomDropdownField<String>(
              label: 'Gender',
              value: _selectedGender,
              hintText: 'Select Gender',
              items: _genders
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
              onChanged: (val) => setState(() => _selectedGender = val),
            ),
            SizedBox(height: 12.h),
            CustomTextField(
              label: 'Age',
              controller: _ageController,
              hintText: 'e.g. 23',
              keyboardType: TextInputType.number,
            ),
            SizedBox(height: 12.h),
            CustomTextField(
              label: 'Relationship',
              controller: _relationshipController,
              hintText: 'Father',
            ),
            SizedBox(height: 20.h),
            PrimaryButton(
              text: 'Create Family Member',
              onPressed: _onCreate,
            ),
          ],
        ),
      ),
    );
  }

  void _onCreate() {
    final name = _nameController.text.trim();
    final mobile = _mobileController.text.trim();
    final email = _emailController.text.trim();
    final age = int.tryParse(_ageController.text.trim()) ?? 0;
    final relationship = _relationshipController.text.trim();

    if (name.isEmpty || mobile.isEmpty) return;

    final controller = Get.find<SetAppointmentController>();
    final member = FamilyMemberModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: name,
      mobile: mobile,
      email: email,
      age: age,
      relationship: relationship.isEmpty ? 'Other' : relationship,
    );
    controller.addFamilyMember(member);
    Get.back(); // close create dialog
    Get.back(); // close select dialog
  }
}
