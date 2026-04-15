import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../../core/utils/app_colors.dart';
import '../../../../../shared/widgets/custom_bottom_nav_bar.dart';
import '../../../../../shared/widgets/diaspora_bottom_nav_bar.dart';
import '../../../../../core/routes/route_names.dart';
import '../../../../../shared/widgets/pick_attachment_widget.dart';
import '../../../../../shared/widgets/camera_capture_card_widget.dart';
import '../../shared/widgets/document_tab_widget.dart';
import '../../shared/widgets/uploaded_document_item_widget.dart';
import '../../shared/widgets/vault_prescription_item_widget.dart';
import '../controller/my_document_controller.dart';

class MyDocumentScreen extends GetView<MyDocumentController> {
  final bool isDiaspora;
  const MyDocumentScreen({super.key, this.isDiaspora = false});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      bottomNavigationBar: isDiaspora
          ? DiasporaBottomNavBar(
              currentIndex: 1,
              onTap: (index) {
                if (index == 0) Get.offNamed(RouteNames.diasporaMyAppointment);
                if (index == 2) Get.offNamed(RouteNames.profile);
              },
            )
          : CustomBottomNavBar(
              currentIndex: 2,
              onTap: (index) {
                if (index == 0) Get.offNamed(RouteNames.patientHome);
                if (index == 1) Get.offNamed(RouteNames.myAppointment);
                if (index == 3) Get.offNamed(RouteNames.profile);
              },
            ),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(),
            _buildTabs(),
            Expanded(
              child: Obx(() => controller.selectedTab.value == 0
                  ? _buildYourDocuments()
                  : _buildMedicalVault()),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      color: Colors.white,
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
      child: Text(
        'My Documents',
        style: TextStyle(
          fontFamily: 'Helvetica',
          fontSize: 20.sp,
          color: AppColors.neutral1000,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Widget _buildTabs() {
    return Container(
      color: Colors.white,
      padding: EdgeInsets.fromLTRB(20.w, 0, 20.w, 14.h),
      child: Obx(() => DocumentTabWidget(
            selectedIndex: controller.selectedTab.value,
            onTabChanged: controller.selectTab,
          )),
    );
  }

  Widget _buildYourDocuments() {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Medical Document',
            style: TextStyle(
              fontFamily: 'Helvetica',
              fontSize: 16.sp,
              color: AppColors.neutral1000,
            ),
          ),
          SizedBox(height: 12.h),
          Obx(() {
            final docs = controller.uploadedDocuments;
            if (docs.isEmpty) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  PickAttachmentWidget(
                    attachmentPath: controller.selectedFileName,
                    onTap: controller.pickAttachment,
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    'Upload any previous report or prescriptions if you have. (Maximum file Size 5 MB )',
                    style: TextStyle(
                      fontFamily: 'Helvetica',
                      fontSize: 12.sp,
                      color: AppColors.neutral800,
                    ),
                  ),
                  SizedBox(height: 20.h),
                  _buildOrDivider(),
                  SizedBox(height: 12.h),
                  CameraCaptureCardWidget(onTap: controller.captureFromCamera),
                ],
              );
            }

            return Column(
              children: [
                ...docs.map((doc) => Padding(
                      padding: EdgeInsets.only(bottom: 12.h),
                      child: UploadedDocumentItemWidget(
                        document: doc,
                        onView: () => controller.viewDocument(doc),
                        onDelete: () => controller.deleteDocument(doc.id),
                      ),
                    )),
                SizedBox(height: 4.h),
                _buildUploadButton(),
                SizedBox(height: 16.h),
                _buildOrDivider(),
                SizedBox(height: 12.h),
                CameraCaptureCardWidget(onTap: controller.captureFromCamera),
              ],
            );
          }),
        ],
      ),
    );
  }

  Widget _buildUploadButton() {
    return GestureDetector(
      onTap: controller.pickAttachment,
      child: Container(
        width: double.infinity,
        height: 48.h,
        decoration: BoxDecoration(
          color: AppColors.primary,
          borderRadius: BorderRadius.circular(10.r),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.file_upload_outlined, size: 18.sp, color: Colors.white),
            SizedBox(width: 8.w),
            Text(
              'Upload Your Medical Document',
              style: TextStyle(
                fontFamily: 'Helvetica',
                fontSize: 14.sp,
                color: Colors.white,

              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOrDivider() {
    return Center(
      child: Text(
        'OR',
        style: TextStyle(
          fontFamily: 'Helvetica',
          fontSize: 13.sp,
          color: AppColors.textSecondary,
        ),
      ),
    );
  }

  Widget _buildMedicalVault() {
    return Obx(() {
      final prescriptions = controller.vaultPrescriptions;
      if (prescriptions.isEmpty) {
        return Center(
          child: Text(
            'No prescriptions found',
            style: TextStyle(
              fontFamily: 'Helvetica',
              fontSize: 14.sp,
              color: AppColors.textSecondary,
            ),
          ),
        );
      }
      return ListView.separated(
        physics: const BouncingScrollPhysics(),
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
        itemCount: prescriptions.length,
        separatorBuilder: (_, __) => SizedBox(height: 10.h),
        itemBuilder: (_, i) => VaultPrescriptionItemWidget(
          prescription: prescriptions[i],
          onTap: () => controller.onPrescriptionTapped(prescriptions[i]),
        ),
      );
    });
  }
}
