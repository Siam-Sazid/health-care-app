import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../../core/utils/app_colors.dart';
import '../../../../../shared/widgets/custom_app_bar.dart';
import '../../shared/widgets/ambulance_card_widget.dart';
import '../controller/emergency_controller.dart';

class AmbulanceListScreen extends GetView<EmergencyController> {
  const AmbulanceListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const CustomAppBar(title: 'Ambulance List'),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 16.h),
            Text(
              'Nearby Ambulances List',
              style: TextStyle(
                fontFamily: 'Helvetica',
                fontSize: 13.sp,
                color: AppColors.textSecondary,
              ),
            ),
            SizedBox(height: 12.h),
            Expanded(
              child: Obx(() => ListView.builder(
                     physics: BouncingScrollPhysics(),
                    itemCount: controller.ambulances.length,
                    itemBuilder: (_, i) => AmbulanceCardWidget(
                      ambulance: controller.ambulances[i],
                      onCall: () => controller.onCallAmbulance(controller.ambulances[i]),
                    ),
                  )),
            ),
          ],
        ),
      ),
    );
  }
}
