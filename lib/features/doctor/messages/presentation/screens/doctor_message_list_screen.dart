import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../../core/utils/app_colors.dart';
import '../../../home/shared/widgets/doctor_bottom_nav_bar.dart';
import '../../shared/widgets/patient_message_item_widget.dart';
import '../controller/doctor_message_list_controller.dart';

class DoctorMessageListScreen extends GetView<DoctorMessageListController> {
  const DoctorMessageListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(),
            SizedBox(height: 16.h),
            _buildSearchBar(),
            SizedBox(height: 8.h),
            Expanded(child: _buildMessageList()),
          ],
        ),
      ),
      bottomNavigationBar: Obx(() => DoctorBottomNavBar(
            currentIndex: controller.currentNavIndex.value,
            onTap: controller.onNavTapped,
          )),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: EdgeInsets.fromLTRB(20.w, 20.h, 20.w, 0),
      child: Text(
        'Message',
        style: TextStyle(
          fontFamily: 'Helvetica',
          fontSize: 22.sp,
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
        ),
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Container(
        height: 46.h,
        decoration: BoxDecoration(
          color: AppColors.paleGrey,
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Row(
          children: [
            SizedBox(width: 14.w),
            Icon(Icons.search, size: 20.sp, color: AppColors.textSecondary),
            SizedBox(width: 8.w),
            Expanded(
              child: TextField(
                controller: controller.searchController,
                style: TextStyle(
                  fontFamily: 'Helvetica',
                  fontSize: 14.sp,
                  color: AppColors.textPrimary,
                ),
                decoration: InputDecoration(
                  hintText: 'Search patients name',
                  hintStyle: TextStyle(
                    fontFamily: 'Helvetica',
                    fontSize: 14.sp,
                    color: AppColors.textSecondary,
                  ),
                  border: InputBorder.none,
                  isDense: true,
                  contentPadding: EdgeInsets.zero,
                ),
              ),
            ),
            SizedBox(width: 14.w),
          ],
        ),
      ),
    );
  }

  Widget _buildMessageList() {
    return Obx(() {
      final messages = controller.filteredMessages;
      if (messages.isEmpty) {
        return Center(
          child: Text(
            'No patients found',
            style: TextStyle(
              fontFamily: 'Helvetica',
              fontSize: 14.sp,
              color: AppColors.textSecondary,
            ),
          ),
        );
      }
      return ListView.builder(
        padding: EdgeInsets.only(top: 8.h, bottom: 16.h),
        itemCount: messages.length,
        itemBuilder: (_, i) => PatientMessageItemWidget(
          message: messages[i],
          onTap: () => controller.openChat(messages[i]),
        ),
      );
    });
  }
}
