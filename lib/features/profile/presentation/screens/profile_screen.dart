import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../core/utils/app_colors.dart';
import '../../../../shared/widgets/custom_bottom_nav_bar.dart';
import '../../../../shared/widgets/diaspora_bottom_nav_bar.dart';
import '../../../doctor/home/shared/widgets/doctor_bottom_nav_bar.dart';
import '../../shared/widgets/profile_menu_item_widget.dart';
import '../../shared/widgets/profile_user_card_widget.dart';
import '../controller/profile_controller.dart';

class ProfileScreen extends GetView<ProfileController> {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
        body: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 20.h),
                      Text(
                        'Profile',
                        style: TextStyle(
                          fontFamily: 'Helvetica',
                          fontSize: 22.sp,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      SizedBox(height: 16.h),

                      Obx(() => ProfileUserCardWidget(
                        name: controller.profile.value.name,
                        phone: controller.profile.value.phone,
                        avatarPath: controller.profile.value.avatarPath,
                        onEdit: controller.onEdit,
                      )),

                      SizedBox(height: 8.h),

                      Expanded( // 👈 scrollable content only
                        child: SingleChildScrollView(
                          child: Column(
                            children: [
                              _buildRoleSpecificMenus(),
                              SizedBox(height: 12.h),
                              _buildCommonGroup(),
                              SizedBox(height: 12.h),
                              _buildSingleItem('Language', controller.onLanguage),
                            ],
                          ),
                        ),
                      ),

                      SizedBox(height: 12.h),

                      // 👇 Logout stays at bottom
                      _buildLogoutButton(),

                      SizedBox(height: 12.h),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      bottomNavigationBar: Obx(() {
        final idx = controller.currentNavIndex.value;
        if (controller.isDoctor) {
          return DoctorBottomNavBar(
            currentIndex: idx,
            onTap: controller.onNavTapped,
          );
        } else if (controller.isDiaspora) {
          return DiasporaBottomNavBar(
            currentIndex: 2,
            onTap: controller.onNavTapped,
          );
        } else {
          return CustomBottomNavBar(
            currentIndex: idx,
            onTap: controller.onNavTapped,
          );
        }
      }),
    );
  }

  Widget _buildRoleSpecificMenus() {
    if (controller.isDoctor) {
      return Column(
        children: [
          _buildSingleItem('My Wallet', controller.onMyWallet),
          SizedBox(height: 8.h),
          _buildSingleItem('Webinar', controller.onWebinar),
        ],
      );
    }
    if (controller.isDiaspora) return const SizedBox.shrink();
    return _buildMenuGroup([
      ProfileMenuItemWidget(title: 'Family Member', onTap: controller.onFamilyMember),
      ProfileMenuItemWidget(title: 'Payment Method', onTap: controller.onPaymentMethod),
    ]);
  }

  Widget _buildCommonGroup() {
    return _buildMenuGroup([
      ProfileMenuItemWidget(title: 'Change Password', onTap: controller.onChangePassword),
      ProfileMenuItemWidget(title: 'About Us', onTap: controller.onAboutUs),
      ProfileMenuItemWidget(title: 'Terms & Conditions', onTap: controller.onTermsAndConditions),
      ProfileMenuItemWidget(title: 'Privacy & Policy', onTap: controller.onPrivacyPolicy),
    ]);
  }

  Widget _buildMenuGroup(List<Widget> items) {
    return Column(children: items);
  }

  Widget _buildSingleItem(String title, VoidCallback onTap) {
    return ProfileMenuItemWidget(title: title, onTap: onTap);
  }

  Widget _buildLogoutButton() {
    return GestureDetector(
      onTap: controller.onLogout,
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(vertical: 14.h),
        decoration: BoxDecoration(
          color: AppColors.white,
          border: Border.all(color: AppColors.divider),
          borderRadius: BorderRadius.circular(8.r),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.logout, size: 18.sp, color: AppColors.error),
            SizedBox(width: 8.w),
            Text(
              'Log out',
              style: TextStyle(
                fontFamily: 'Helvetica',
                fontSize: 15.sp,
                color: AppColors.error,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
