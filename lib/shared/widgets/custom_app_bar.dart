import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../core/utils/app_colors.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final List<Widget>? actions;

  const CustomAppBar({
    super.key,
    this.title = '',
    this.actions,
  });

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      automaticallyImplyLeading: false,
      actions: actions,
      titleSpacing: 0,
      title: Padding(
        padding: EdgeInsets.only(left: 8.w),
        child: Row(
          children: [
            IconButton(
              onPressed: () => Get.back(),
              icon: Padding(
                padding: EdgeInsets.all(8.w),
                child: Icon(
                  Icons.arrow_back_ios,
                  size: 20.sp,
                  color: AppColors.textPrimary,
                ),
              ),
            ),
            SizedBox(width: 4.w),
            if (title.isNotEmpty)
              Text(
                title,
                style: TextStyle(
                  fontFamily: 'Helvetica',
                  fontSize: 16.sp,
                  color: AppColors.textPrimary,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
