import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../../core/utils/app_colors.dart';
import '../../../../../shared/widgets/primary_button.dart';
import '../controller/payment_controller.dart';
import '../widgets/payment_method_card_widget.dart';

class PaymentMethodScreen extends GetView<PaymentController> {
  const PaymentMethodScreen({super.key});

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
          'Payment Method',
          style: TextStyle(
            fontFamily: 'Helvetica',
            fontSize: 16.sp,
            color: AppColors.neutral1000,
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
                  Obx(() => Column(
                        children: controller.paymentMethods
                            .map((method) =>
                                PaymentMethodCardWidget(method: method))
                            .toList(),
                      )),
                  SizedBox(height: 16.h),
                  _buildSavePaymentToggle(),
                ],
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(20.w, 0, 20.w, 24.h),
            child: PrimaryButton(
              text: 'Proceed',
              onPressed: controller.onProceed,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSavePaymentToggle() {
    return Obx(() => Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Save Your Payment Method',
              style: TextStyle(
                fontFamily: 'Helvetica',
                fontSize: 13.sp,
                color: AppColors.textPrimary,
              ),
            ),
            CupertinoSwitch(
              value: controller.savePaymentMethod.value,
              onChanged: controller.toggleSavePaymentMethod,
              activeColor: AppColors.primary,
            ),
          ],
        ));
  }
}
