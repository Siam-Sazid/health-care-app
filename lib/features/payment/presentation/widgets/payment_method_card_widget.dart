import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import '../../../../../core/utils/app_colors.dart';
import '../../domain/entities/payment_method_entity.dart';
import '../controller/payment_controller.dart';

class PaymentMethodCardWidget extends GetView<PaymentController> {
  final PaymentMethodEntity method;

  const PaymentMethodCardWidget({super.key, required this.method});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final isSelected = controller.selectedMethodId.value == method.id;
      return GestureDetector(
        onTap: () => controller.onMethodSelected(method.id),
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
                child:
                method.imagePath.endsWith('.svg')
                    ? SvgPicture.asset(method.imagePath, width: (method.iconSize ?? 36).w, height: (method.iconSize ?? 36).w, fit: BoxFit.contain)
                    : Image.asset(method.imagePath, width: (method.iconSize ?? 36).w, height: (method.iconSize ?? 36).w, fit: BoxFit.contain,
                      errorBuilder: (BuildContext context, Object exception, StackTrace? stackTrace) {
          return Container(
          width: 36.w,
          height: 36.w,
          color: Colors.grey[300],
          child: Icon(Icons.broken_image, size: 20.w),
        );
      },)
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
    });
  }
}
