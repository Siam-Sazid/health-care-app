import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../../../core/utils/app_colors.dart';
import 'package:digital_healthcare/features/patient/family/presentation/widgets/family_member_info_card.dart';
import '../../../../../../shared/widgets/primary_button.dart';
import '../controller/lab_test_controller.dart';

class LabCheckoutScreen extends GetView<LabTestController> {
  const LabCheckoutScreen({super.key});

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
          'Checkout Page',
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
                  EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
              child: Obx(() {
                final member = controller.selectedMember.value;
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Member info
                    if (member != null)
                      FamilyMemberInfoCard(member: member),
                    SizedBox(height: 12.h),

                    // Location
                    _CheckoutInfoCard(children: [
                      _CheckoutInfoRow(
                          label: 'Location',
                          value: controller.locationDisplay),
                      SizedBox(height: 6.h),
                      _CheckoutInfoRow(
                          label: 'Service Provider',
                          value: controller.serviceProviderDisplay),
                    ]),
                    SizedBox(height: 16.h),

                    // Collection Date
                    Text(
                      'Collection Date',
                      style: TextStyle(
                        fontFamily: 'Helvetica',
                        fontSize: 13.sp,
                        color: AppColors.textSecondary,
                      ),
                    ),
                    SizedBox(height: 8.h),
                    GestureDetector(
                      onTap: () =>
                          controller.pickCollectionDate(context),
                      child: Container(
                        padding: EdgeInsets.symmetric(
                            horizontal: 14.w, vertical: 14.h),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10.r),
                          border: Border.all(color: AppColors.divider),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Obx(() => Text(
                                    controller.collectionDate.value != null
                                        ? controller
                                            .collectionDateController.text
                                        : 'Collection Date',
                                    style: TextStyle(
                                      fontFamily: 'Helvetica',
                                      fontSize: 13.sp,
                                      color: controller.collectionDate.value !=
                                              null
                                          ? AppColors.textPrimary
                                          : AppColors.textHint,
                                    ),
                                  )),
                            ),
                            Icon(Icons.calendar_today_outlined,
                                size: 18.sp,
                                color: AppColors.textSecondary),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 16.h),

                    // Collection of Location
                    Text(
                      'Collection Of Location',
                      style: TextStyle(
                        fontFamily: 'Helvetica',
                        fontSize: 13.sp,
                        color: AppColors.textSecondary,
                      ),
                    ),
                    SizedBox(height: 8.h),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 14.w),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10.r),
                        border: Border.all(color: AppColors.divider),
                      ),
                      child: TextField(
                        controller: controller.collectionLocationController,
                        style: TextStyle(
                            fontFamily: 'Helvetica',
                            fontSize: 13.sp,
                            color: AppColors.textPrimary),
                        decoration: InputDecoration(
                          hintText: 'Collection Date',
                          hintStyle: TextStyle(
                              fontFamily: 'Helvetica',
                              fontSize: 13.sp,
                              color: AppColors.textHint),
                          border: InputBorder.none,
                          isDense: true,
                          contentPadding:
                              EdgeInsets.symmetric(vertical: 14.h),
                        ),
                      ),
                    ),
                    SizedBox(height: 24.h),
                  ],
                );
              }),
            ),
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 24.h),
            child: PrimaryButton(
              text: 'Confirm Order',
              onPressed: controller.onConfirmOrder,
            ),
          ),
        ],
      ),
    );
  }
}


class _CheckoutInfoCard extends StatelessWidget {
  final List<Widget> children;
  const _CheckoutInfoCard({required this.children});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10.r),
        border: Border.all(color: AppColors.divider),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: children,
      ),
    );
  }
}

class _CheckoutInfoRow extends StatelessWidget {
  final String label;
  final String value;
  const _CheckoutInfoRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: TextStyle(
                fontFamily: 'Helvetica',
                fontSize: 11.sp,
                color: AppColors.textSecondary)),
        SizedBox(height: 2.h),
        Text(value,
            style: TextStyle(
                fontFamily: 'Helvetica',
                fontSize: 13.sp,
                color: AppColors.textPrimary)),
      ],
    );
  }
}
