import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../../core/utils/app_colors.dart';

class SpokenLanguagesField extends StatelessWidget {
  final List<String> availableLanguages;
  final RxList<String> selectedLanguages;
  final void Function(String) onAdd;
  final void Function(String) onRemove;

  const SpokenLanguagesField({
    super.key,
    required this.availableLanguages,
    required this.selectedLanguages,
    required this.onAdd,
    required this.onRemove,
  });

  void _showLanguagePicker(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
      ),
      builder: (_) => Obx(() {
        final unselected = availableLanguages
            .where((l) => !selectedLanguages.contains(l))
            .toList();
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(height: 12.h),
            Container(
              width: 40.w,
              height: 4.h,
              decoration: BoxDecoration(
                color: AppColors.divider,
                borderRadius: BorderRadius.circular(2.r),
              ),
            ),
            SizedBox(height: 12.h),
            Text(
              'Select a Language',
              style: TextStyle(
                fontFamily: 'Helvetica',
                fontSize: 15.sp,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
            SizedBox(height: 8.h),
            Flexible(
              child: unselected.isEmpty
                  ? Padding(
                      padding: EdgeInsets.all(24.h),
                      child: Text(
                        'All languages added',
                        style: TextStyle(
                          fontFamily: 'Helvetica',
                          fontSize: 14.sp,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    )
                  : ListView.separated(
                      shrinkWrap: true,
                      padding: EdgeInsets.symmetric(
                          horizontal: 16.w, vertical: 8.h),
                      itemCount: unselected.length,
                      separatorBuilder: (_, __) =>
                          Divider(height: 1, color: AppColors.divider),
                      itemBuilder: (_, i) => ListTile(
                        dense: true,
                        contentPadding:
                            EdgeInsets.symmetric(horizontal: 8.w),
                        title: Text(
                          unselected[i],
                          style: TextStyle(
                            fontFamily: 'Helvetica',
                            fontSize: 14.sp,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        onTap: () {
                          onAdd(unselected[i]);
                          Navigator.pop(context);
                        },
                      ),
                    ),
            ),
            SizedBox(height: 16.h),
          ],
        );
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Spoken Languages',
          style: TextStyle(
            fontFamily: 'Helvetica',
            fontSize: 13.sp,
            color: AppColors.textPrimary,
          ),
        ),
        SizedBox(height: 6.h),
        Obx(() => Container(
              width: double.infinity,
              constraints: BoxConstraints(minHeight: 50.h),
              padding:
                  EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
              decoration: BoxDecoration(
                border: Border.all(color: AppColors.divider),
                borderRadius: BorderRadius.circular(8.r),
              ),
              child: Wrap(
                spacing: 8.w,
                runSpacing: 8.h,
                children: [
                  ...selectedLanguages.map(
                    (lang) => _LanguageChip(
                      label: lang,
                      onRemove: () => onRemove(lang),
                    ),
                  ),
                  GestureDetector(
                    onTap: () => _showLanguagePicker(context),
                    child: Container(
                      padding: EdgeInsets.symmetric(
                          horizontal: 12.w, vertical: 6.h),
                      decoration: BoxDecoration(
                        border: Border.all(
                            color: AppColors.primary, width: 1.2),
                        borderRadius: BorderRadius.circular(20.r),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.add,
                              size: 14.sp, color: AppColors.primary),
                          SizedBox(width: 4.w),
                          Text(
                            'Add Language',
                            style: TextStyle(
                              fontFamily: 'Helvetica',
                              fontSize: 12.sp,
                              color: AppColors.primary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            )),
      ],
    );
  }
}

class _LanguageChip extends StatelessWidget {
  final String label;
  final VoidCallback onRemove;

  const _LanguageChip({required this.label, required this.onRemove});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: AppColors.primary50,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: AppColors.primary200),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: TextStyle(
              fontFamily: 'Helvetica',
              fontSize: 12.sp,
              color: AppColors.primary800,
            ),
          ),
          SizedBox(width: 6.w),
          GestureDetector(
            onTap: onRemove,
            child: Icon(
              Icons.close,
              size: 14.sp,
              color: AppColors.primary800,
            ),
          ),
        ],
      ),
    );
  }
}
