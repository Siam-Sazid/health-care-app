import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../../core/utils/app_colors.dart';
import '../../../../../shared/widgets/primary_button.dart';
import '../controller/payment_controller.dart';

class PaymentSummaryScreen extends GetView<PaymentController> {
  const PaymentSummaryScreen({super.key});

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
          'Payment Summary',
          style: TextStyle(
            fontFamily: 'Helvetica',
            fontSize: 16.sp,
            color: AppColors.textPrimary,
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding:
                  EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildPatientCard(),
                  SizedBox(height: 14.h),
                  _buildDoctorCard(),
                  SizedBox(height: 20.h),
                  _buildPaymentSummary(),
                ],
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(20.w, 0, 20.w, 24.h),
            child: PrimaryButton(
              text: 'Ready to Payment',
              onPressed: controller.onReadyToPayment,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPatientCard() {
    final member = controller.selectedMember;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 14.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: AppColors.divider),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  member.name,
                  style: TextStyle(
                    fontFamily: 'Helvetica',
                    fontSize: 16.sp,
                    color: AppColors.neutral1000,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  'Mobile No : ${member.mobile}',
                  style: TextStyle(
                    fontFamily: 'Helvetica',
                    fontSize: 14.sp,
                    color: AppColors.neutral800,
                  ),
                ),
                Text(
                  'Email : ${member.email}',
                  style: TextStyle(
                    fontFamily: 'Helvetica',
                    fontSize: 14.sp,
                    color: AppColors.neutral800,
                  ),
                ),
                Text(
                  'Age : ${member.age} Year',
                  style: TextStyle(
                    fontFamily: 'Helvetica',
                    fontSize: 14.sp,
                    color: AppColors.neutral800,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 3.h),
            decoration: BoxDecoration(
              color:
                  member.isSelf ? AppColors.primary : AppColors.secondary50,
              borderRadius: BorderRadius.circular(20.r),
            ),
            child: Text(
              member.relationship,
              style: TextStyle(
                fontFamily: 'Helvetica',
                fontSize: 10.sp,
                color: member.isSelf ? Colors.white : AppColors.textPrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDoctorCard() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 14.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: AppColors.divider),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 24.r,
            backgroundImage: AssetImage(controller.doctor.imagePath),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  controller.doctor.name,
                  style: TextStyle(
                    fontFamily: 'Helvetica',
                    fontSize: 16.sp,
                    color: AppColors.neutral1000,
                  ),
                ),
                Text(
                  controller.doctor.specialty,
                  style: TextStyle(
                    fontFamily: 'Helvetica',
                    fontSize: 14.sp,
                    color: AppColors.neutral800,
                  ),
                ),
                SizedBox(height: 4.h),
                Row(
                  children: [
                    Icon(Icons.calendar_today_outlined,
                        size: 12.sp, color: AppColors.textSecondary),
                    SizedBox(width: 4.w),
                    Expanded(
                      child: Text(
                        controller.formattedDate,
                        style: TextStyle(
                          fontFamily: 'Helvetica',
                          fontSize: 14.sp,
                          color: AppColors.neutral800,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentSummary() {
    final fee = controller.doctor.price;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Payment Summary',
          style: TextStyle(
            fontFamily: 'Helvetica',
            fontSize: 18.sp,
            color: AppColors.neutral1000,

          ),
        ),
        SizedBox(height: 12.h),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 14.h),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(color: AppColors.divider),
          ),
          child: Column(
            children: [
              _summaryRow('Consultation Fee', '\$${fee.toInt()}',
                  valueColor: AppColors.neutral800),
              SizedBox(height: 10.h),
              _summaryRow('VAT', '0',
                  valueColor: AppColors.textPrimary),
              Padding(
                padding: EdgeInsets.symmetric(vertical: 10.h),
                child: Divider(color: AppColors.divider, height: 1),
              ),
              _summaryRow('Total Payable', '\$${fee.toInt()}',
                  valueColor: AppColors.primary, isBold: true),
            ],
          ),
        ),
      ],
    );
  }

  Widget _summaryRow(String label, String value,
      {Color? valueColor, bool isBold = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontFamily: 'Helvetica',
            fontSize: 14.sp,
            color: AppColors.textSecondary,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontFamily: 'Helvetica',
            fontSize: 14.sp,
            color: valueColor ?? AppColors.textPrimary,

          ),
        ),
      ],
    );
  }
}
