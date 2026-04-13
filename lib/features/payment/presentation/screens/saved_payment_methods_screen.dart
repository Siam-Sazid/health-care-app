import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import '../../../../../core/utils/app_colors.dart';
import '../../../../../shared/widgets/custom_app_bar.dart';
import '../../domain/entities/payment_method_entity.dart';
import '../controller/saved_payment_controller.dart';

class SavedPaymentMethodsScreen extends GetView<SavedPaymentController> {
  const SavedPaymentMethodsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const CustomAppBar(title: 'Payment Method'),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Obx(
                () => ListView.builder(
                  itemCount: controller.paymentMethods.length,
                  itemBuilder: (context, index) {
                    final method = controller.paymentMethods[index];
                    return Obx(() => _PaymentCard(
                          method: method,
                          isSelected:
                              controller.selectedMethodId.value == method.id,
                          onTap: () => controller.onMethodSelected(method.id),
                        ));
                  },
                ),
              ),
            ),
            SizedBox(height: 16.h),
            Align(
              alignment: Alignment.centerLeft,
              child: TextButton.icon(
                onPressed: controller.onAddPayment,
                style: TextButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  padding:
                      EdgeInsets.symmetric(horizontal: 14.w, vertical: 8.h),
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                ),
                icon: Icon(Icons.add, size: 14.sp),
                label: Text(
                  'Add Payment',
                  style: TextStyle(
                    fontFamily: 'Helvetica',
                    fontSize: 12.sp,
                  ),
                ),
              ),
            ),
            SizedBox(height: 24.h),
          ],
        ),
      ),
    );
  }
}

class _PaymentCard extends StatelessWidget {
  final PaymentMethodEntity method;
  final bool isSelected;
  final VoidCallback onTap;

  const _PaymentCard({
    required this.method,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.only(bottom: 12.h),
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.primary.withValues(alpha: 0.06)
              : Colors.white,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(
            color: isSelected ? AppColors.primary : AppColors.divider,
            width: isSelected ? 1.5 : 1,
          ),
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(6.r),
              child: method.imagePath.endsWith('.svg')
                  ? SvgPicture.asset(
                      method.imagePath,
                      width: (method.iconSize ?? 36).w,
                      height: (method.iconSize ?? 36).w,
                      fit: BoxFit.contain,
                    )
                  : Image.asset(
                      method.imagePath,
                      width: (method.iconSize ?? 36).w,
                      height: (method.iconSize ?? 36).w,
                      fit: BoxFit.contain,
                      errorBuilder: (context, _, __) => Container(
                        width: 36.w,
                        height: 36.w,
                        color: Colors.grey[300],
                        child: Icon(Icons.broken_image, size: 20.w),
                      ),
                    ),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: Text(
                method.name,
                style: TextStyle(
                  fontFamily: 'Helvetica',
                  fontSize: 14.sp,
                  color: AppColors.textPrimary,
                ),
              ),
            ),
            if (isSelected)
              Icon(Icons.check_circle_rounded,
                  size: 20.sp, color: AppColors.primary),
          ],
        ),
      ),
    );
  }
}
