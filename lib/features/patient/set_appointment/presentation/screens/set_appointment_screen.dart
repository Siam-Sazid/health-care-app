import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../../../core/utils/app_colors.dart';
import '../../../../../../shared/widgets/custom_app_bar.dart';
import '../../../../../../shared/widgets/custom_text_field.dart';
import '../../../../../../shared/widgets/primary_button.dart';
import '../controller/set_appointment_controller.dart';
import '../widgets/date_selector_widget.dart';
import '../widgets/family_member_section_widget.dart';
import '../widgets/fees_info_card_widget.dart';
import '../widgets/medical_document_widget.dart';
import '../widgets/time_slot_widget.dart';

class SetAppointmentScreen extends GetView<SetAppointmentController> {
  const SetAppointmentScreen({super.key});

  static final _yearKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const CustomAppBar(title: 'Doctor Appointments'),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              physics: BouncingScrollPhysics(),
              padding:
                  EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _sectionTitle('Fees Information'),
                  SizedBox(height: 10.h),
                  FeesInfoCardWidget(price: controller.doctor.price),
                  SizedBox(height: 20.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _sectionTitle('Select Date & Time'),
                      Obx(() => GestureDetector(
                            key: _yearKey,
                            onTap: () => _pickYear(context),
                            child: Row(
                              children: [
                                Text(
                                  '${controller.selectedYear.value}',
                                  style: TextStyle(fontFamily: 'Helvetica', fontSize: 14.sp, color: AppColors.textSecondary),
                                ),
                                SizedBox(width: 4.w),
                                Icon(Icons.keyboard_arrow_down, size: 16.sp, color: AppColors.textSecondary),
                              ],
                            ),
                          )),
                    ],
                  ),
                  SizedBox(height: 10.h),
                  const DateSelectorWidget(),
                  SizedBox(height: 20.h),
                  _sectionTitle('Select Time'),
                  SizedBox(height: 10.h),
                  const TimeSlotWidget(),
                  SizedBox(height: 20.h),
                  _sectionTitle('Family Member'),
                  SizedBox(height: 10.h),
                  FamilyMemberSectionWidget(
                    familyMembers: controller.familyMembers,
                    selectedMember: controller.selectedMember,
                    onConfirm: controller.confirmMember,
                    onRemove: controller.removeFamilyMember,
                    onCreated: controller.addFamilyMember,
                  ),
                  SizedBox(height: 20.h),
                  _sectionTitle('Contact Number'),
                  SizedBox(height: 10.h),
                  CustomTextField(
                    controller: controller.contactController,
                    hintText: '+9901223333',
                    keyboardType: TextInputType.phone,
                  ),
                  SizedBox(height: 20.h),
                  _sectionTitle('Write Your Problem'),
                  SizedBox(height: 10.h),
                  CustomTextField(
                    controller: controller.problemController,
                    hintText: 'eg. sleeping Problem',
                    maxLines: 4,
                  ),
                  SizedBox(height: 20.h),
                  _sectionTitle('Medical Document'),
                  SizedBox(height: 10.h),
                  const MedicalDocumentWidget(),
                  SizedBox(height: 24.h),
                ],
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(20.w, 0, 20.w, 24.h),
            child: PrimaryButton(
              text: 'Book Appointment',
              onPressed: controller.onBookAppointment,
            ),
          ),
        ],
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Text(
      title,
      style: TextStyle(fontFamily: 'Helvetica', fontSize: 18.sp, color: AppColors.textPrimary),
    );
  }

  Future<void> _pickYear(BuildContext context) async {
    final renderBox = _yearKey.currentContext?.findRenderObject() as RenderBox?;
    if (renderBox == null) return;
    final offset = renderBox.localToGlobal(Offset.zero);
    final size = renderBox.size;

    final now = DateTime.now();
    final years = List.generate(6, (i) => now.year + i);

    final selected = await showMenu<int>(
      context: context,
      position: RelativeRect.fromLTRB(
        offset.dx,
        offset.dy + size.height + 4,
        offset.dx + size.width,
        0,
      ),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.r)),
      elevation: 4,
      items: years
          .map((y) => PopupMenuItem<int>(
                value: y,
                height: 36.h,
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Text(
                  '$y',
                  style: TextStyle(fontFamily: 'Helvetica', fontSize: 13.sp, color: AppColors.textPrimary),
                ),
              ))
          .toList(),
    );

    if (selected != null) controller.onYearSelected(selected);
  }
}
