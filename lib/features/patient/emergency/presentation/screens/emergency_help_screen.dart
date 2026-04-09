import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../../core/utils/app_colors.dart';
import '../../../../../shared/widgets/custom_app_bar.dart';
import '../../shared/widgets/emergency_service_card_widget.dart';
import '../../shared/widgets/share_location_card_widget.dart';
import '../controller/emergency_controller.dart';

class EmergencyHelpScreen extends GetView<EmergencyController> {
  const EmergencyHelpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const CustomAppBar(title: 'Emergency Help'),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Emergency Services',
              style: TextStyle(
                fontFamily: 'Helvetica',
                fontSize: 14.sp,
                color: AppColors.neutral1000,
              ),
            ),
            SizedBox(height: 12.h),
            Obx(() => Column(
                  children: controller.services
                      .map((service) => Padding(
                            padding: EdgeInsets.only(bottom: 10.h),
                            child: EmergencyServiceCardWidget(
                              service: service,
                              onTap: () => controller.onServiceTapped(service),
                            ),
                          ))
                      .toList(),
                )),
            SizedBox(height: 10.h),
            Obx(() => ShareLocationCardWidget(
                  isShared: controller.isLocationShared.value,
                  onShare: controller.onShareLocation,
                )),
          ],
        ),
      ),
    );
  }
}
