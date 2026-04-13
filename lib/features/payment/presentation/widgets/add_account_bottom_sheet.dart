import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../core/utils/app_colors.dart';
import '../../../../shared/widgets/custom_text_field.dart';
import '../../../../shared/widgets/primary_button.dart';
import '../../domain/entities/wallet_account_entity.dart';
import '../controller/wallet_controller.dart';

class AddAccountBottomSheet extends GetView<WalletController> {
  const AddAccountBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: 20.w,
        right: 20.w,
        top: 20.h,
        bottom: MediaQuery.of(context).viewInsets.bottom + 24.h,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Select Payout Method',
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
          Obx(() => Column(
                children: [
                  _PayoutOptionTile(
                    icon: Icons.phone_android_outlined,
                    title: 'Mobile Money',
                    subtitle: 'MTN / Orange',
                    isSelected:
                        controller.selectedType.value == PayoutType.mobileMoney,
                    onTap: () => controller.selectType(PayoutType.mobileMoney),
                  ),
                  SizedBox(height: 10.h),
                  _PayoutOptionTile(
                    icon: Icons.credit_card_outlined,
                    title: 'Bank Account',
                    subtitle: 'Local bank transfer',
                    isSelected:
                        controller.selectedType.value == PayoutType.bankAccount,
                    onTap: () => controller.selectType(PayoutType.bankAccount),
                  ),
                ],
              )),
          SizedBox(height: 20.h),
          Obx(() => controller.selectedType.value == PayoutType.mobileMoney
              ? CustomTextField(
                  label: 'Mobile Money Number',
                  controller: controller.mobileNumberController,
                  hintText: '+237 6XX XXX XXX',
                  keyboardType: TextInputType.phone,
                )
              : Column(
                  children: [
                    CustomTextField(
                      label: 'Bank Name',
                      controller: controller.bankNameController,
                      hintText: '+237 6XX XXX XXX',
                    ),
                    SizedBox(height: 14.h),
                    CustomTextField(
                      label: 'Bank Account Number',
                      controller: controller.bankAccountNumberController,
                      hintText: '+237 6XX XXX XXX',
                      keyboardType: TextInputType.number,
                    ),
                  ],
                )),
          SizedBox(height: 24.h),
          PrimaryButton(
            text: 'Add Account',
            onPressed: controller.addAccount,
          ),
        ],
      ),
    );
  }
}

class _PayoutOptionTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final bool isSelected;
  final VoidCallback onTap;

  const _PayoutOptionTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10.r),
          border: Border.all(color: AppColors.divider),
        ),
        child: Row(
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 18.w,
              height: 18.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isSelected ? AppColors.primary : Colors.white,
                border: Border.all(
                  color:
                      isSelected ? AppColors.primary : AppColors.textSecondary,
                  width: 2,
                ),
              ),
              child: isSelected
                  ? Center(
                      child: Container(
                        width: 6.w,
                        height: 6.w,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white,
                        ),
                      ),
                    )
                  : null,
            ),
            SizedBox(width: 12.w),
            Container(
              width: 32.w,
              height: 32.w,
              decoration: BoxDecoration(
                color: AppColors.primary50,
                borderRadius: BorderRadius.circular(6.r),
              ),
              child: Icon(icon, size: 16.sp, color: AppColors.primary),
            ),
            SizedBox(width: 10.w),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontFamily: 'Helvetica',
                    fontSize: 13.sp,
                    color: AppColors.textPrimary,
                  ),
                ),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontFamily: 'Helvetica',
                    fontSize: 11.sp,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
