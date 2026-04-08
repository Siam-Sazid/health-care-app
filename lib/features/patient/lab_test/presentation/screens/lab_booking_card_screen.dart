import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../../../core/utils/app_colors.dart';
import 'package:digital_healthcare/features/patient/family/presentation/widgets/family_member_info_card.dart';
import '../../../../../../shared/widgets/primary_button.dart';
import '../controller/lab_test_controller.dart';

class LabBookingCardScreen extends GetView<LabTestController> {
  const LabBookingCardScreen({super.key});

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
          'Booking Card',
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
                    // Member Info Card
                    if (member != null) FamilyMemberInfoCard(member: member),
                    SizedBox(height: 12.h),

                    // Location card
                    _InfoCard(children: [
                      _InfoRow(label: 'Location', value: controller.locationDisplay),
                      SizedBox(height: 6.h),
                      _InfoRow(label: 'Service Provider', value: controller.serviceProviderDisplay),
                    ]),
                    SizedBox(height: 16.h),

                    // Test Items
                    Text(
                      'Test Items',
                      style: TextStyle(
                        fontFamily: 'Helvetica',
                        fontSize: 14.sp,
                        color: AppColors.textPrimary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 10.h),
                    ...controller.selectedTests.map((test) => Container(
                          margin: EdgeInsets.only(bottom: 8.h),
                          padding: EdgeInsets.symmetric(
                              horizontal: 14.w, vertical: 12.h),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10.r),
                            border: Border.all(color: AppColors.divider),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      test.name,
                                      style: TextStyle(
                                        fontFamily: 'Helvetica',
                                        fontSize: 13.sp,
                                        color: AppColors.textPrimary,
                                      ),
                                    ),
                                    SizedBox(height: 4.h),
                                    Text(
                                      '\$${test.price.toInt()}',
                                      style: TextStyle(
                                        fontFamily: 'Helvetica',
                                        fontSize: 13.sp,
                                        color: AppColors.secondary600,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              GestureDetector(
                                onTap: () => controller.removeTest(test.id),
                                child: Icon(Icons.delete_outline,
                                    size: 20.sp, color: AppColors.error),
                              ),
                            ],
                          ),
                        )),
                    SizedBox(height: 16.h),

                    // Payment Summary
                    Text(
                      'Payment Summary',
                      style: TextStyle(
                        fontFamily: 'Helvetica',
                        fontSize: 14.sp,
                        color: AppColors.textPrimary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 10.h),
                    _InfoCard(children: [
                      _SummaryRow(label: 'Consultation Fee', value: '\$${controller.subtotal.toInt()}'),
                      SizedBox(height: 8.h),
                      _SummaryRow(label: 'VAT', value: '${controller.vat.toInt()}'),
                      Divider(height: 16.h, color: AppColors.divider),
                      _SummaryRow(
                        label: 'Total Payable',
                        value: '\$${controller.totalPayable.toInt()}',
                        isTotal: true,
                      ),
                    ]),
                    SizedBox(height: 24.h),
                  ],
                );
              }),
            ),
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 24.h),
            child: PrimaryButton(
              text: 'Next',
              onPressed: controller.onNext,
            ),
          ),
        ],
      ),
    );
  }
}


class _InfoCard extends StatelessWidget {
  final List<Widget> children;
  const _InfoCard({required this.children});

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

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;
  const _InfoRow({required this.label, required this.value});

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

class _SummaryRow extends StatelessWidget {
  final String label;
  final String value;
  final bool isTotal;
  const _SummaryRow(
      {required this.label, required this.value, this.isTotal = false});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label,
            style: TextStyle(
                fontFamily: 'Helvetica',
                fontSize: 13.sp,
                color: isTotal ? AppColors.textPrimary : AppColors.textSecondary,
                fontWeight:
                    isTotal ? FontWeight.w600 : FontWeight.normal)),
        Text(value,
            style: TextStyle(
                fontFamily: 'Helvetica',
                fontSize: 13.sp,
                color: isTotal ? AppColors.secondary600 : AppColors.textPrimary,
                fontWeight:
                    isTotal ? FontWeight.w600 : FontWeight.normal)),
      ],
    );
  }
}
