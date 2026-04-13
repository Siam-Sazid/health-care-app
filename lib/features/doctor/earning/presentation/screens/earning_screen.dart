import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../../core/utils/app_colors.dart';
import '../../../../../shared/widgets/custom_app_bar.dart';
import '../../domain/entities/consultation_entity.dart';
import '../controller/earning_controller.dart';

class EarningScreen extends GetView<EarningController> {
  const EarningScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const CustomAppBar(title: 'Earning Withdraw'),
      body: SingleChildScrollView(
        physics: BouncingScrollPhysics(),
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
        child: Obx(() {
          final e = controller.earning.value;
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _BalanceCard(
                balance: controller.formatAmount(e.availableBalance),
                onRequestPayout: controller.onRequestPayout,
              ),
              SizedBox(height: 16.h),
              Row(
                children: [
                  Expanded(
                    child: _EarningStatCard(
                      icon: Icons.trending_up_rounded,
                      iconColor: AppColors.lightBlue,
                      label: 'Total Earned',
                      value: controller.formatAmount(e.totalEarned),
                      valueColor: AppColors.primary,
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: _EarningStatCard(
                      icon: Icons.file_download_outlined,
                      iconColor: AppColors.secondary500,
                      label: 'Paid Out',
                      value: controller.formatAmount(e.paidOut),
                      valueColor: AppColors.secondary500,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20.h),
              Text(
                'Recent Consultations',
                style: TextStyle(
                  fontFamily: 'Helvetica',
                  fontSize: 15.sp,

                  color: AppColors.textPrimary,
                ),
              ),
              SizedBox(height: 12.h),
              ...e.recentConsultations.map(
                (c) => Padding(
                  padding: EdgeInsets.only(bottom: 10.h),
                  child: _ConsultationItem(
                    patientName: c.patientName,
                    date: controller.formatDate(c.date),
                    amount: '+${controller.formatAmount(c.amount)}',
                    status: c.status,
                  ),
                ),
              ),
            ],
          );
        }),
      ),
    );
  }
}

// ─── Balance card ─────────────────────────────────────────────────────────────

class _BalanceCard extends StatelessWidget {
  final String balance;
  final VoidCallback onRequestPayout;

  const _BalanceCard({required this.balance, required this.onRequestPayout});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(20.w, 20.h, 20.w, 24.h),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF1B759F), Color(0xFF2A9FCC)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Available Balance',
                style: TextStyle(
                  fontFamily: 'Helvetica',
                  fontSize: 13.sp,
                  color: Colors.white.withValues(alpha: 0.85),
                ),
              ),
              Icon(Icons.attach_money_rounded,
                  size: 22.sp, color: Colors.white),
            ],
          ),
          SizedBox(height: 8.h),
          Text(
            balance,
            style: TextStyle(
              fontFamily: 'Helvetica',
              fontSize: 26.sp,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
          SizedBox(height: 18.h),
          GestureDetector(
            onTap: onRequestPayout,
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(vertical: 12.h),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(100.r),
              ),
              child: Text(
                'Request Payout',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: 'Helvetica',
                  fontSize: 14.sp,
                  color: AppColors.textPrimary,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Stat card ────────────────────────────────────────────────────────────────

class _EarningStatCard extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String label;
  final String value;
  final Color valueColor;

  const _EarningStatCard({
    required this.icon,
    required this.iconColor,
    required this.label,
    required this.value,
    required this.valueColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 12.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: AppColors.divider),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 22.sp, color: iconColor),
          SizedBox(height: 6.h),
          Text(
            label,
            style: TextStyle(
              fontFamily: 'Helvetica',
              fontSize: 12.sp,
              color: AppColors.textSecondary,
            ),
          ),
          SizedBox(height: 4.h),
          Text(
            value,
            style: TextStyle(
              fontFamily: 'Helvetica',
              fontSize: 14.sp,
              color: valueColor,
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Consultation item ────────────────────────────────────────────────────────

class _ConsultationItem extends StatelessWidget {
  final String patientName;
  final String date;
  final String amount;
  final ConsultationStatus status;

  const _ConsultationItem({
    required this.patientName,
    required this.date,
    required this.amount,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    final isPending = status == ConsultationStatus.pending;
    final statusLabel = isPending ? 'Pending' : 'Completed';
    final statusBg =
        isPending ? AppColors.secondary50 : AppColors.primary50;
    final statusColor =
        isPending ? AppColors.secondary500 : AppColors.primary;

    return Container(
      padding: EdgeInsets.all(14.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: AppColors.divider),
      ),
      child: Row(
        children: [
          Container(
            width: 40.w,
            height: 40.w,
            decoration: BoxDecoration(
              color: AppColors.primary50,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Icon(Icons.attach_money_rounded,
                  size: 20.sp, color: AppColors.primary),
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  patientName,
                  style: TextStyle(
                    fontFamily: 'Helvetica',
                    fontSize: 14.sp,
                    color: AppColors.textPrimary,
                  ),
                ),
                SizedBox(height: 8.h),
                Row(
                  children: [
                    Icon(Icons.calendar_today_outlined,
                        size: 11.sp, color: AppColors.textSecondary),
                    SizedBox(width: 4.w),
                    Text(
                      date,
                      style: TextStyle(
                        fontFamily: 'Helvetica',
                        fontSize: 12.sp,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                amount,
                style: TextStyle(
                  fontFamily: 'Helvetica',
                  fontSize: 13.sp,
                  color: AppColors.green,
                ),
              ),
              SizedBox(height: 8.h),
              Container(
                padding:
                    EdgeInsets.symmetric(horizontal: 10.w, vertical: 3.h),
                decoration: BoxDecoration(
                  color: statusBg,
                  borderRadius: BorderRadius.circular(10.r),
                ),
                child: Text(
                  statusLabel,
                  style: TextStyle(
                    fontFamily: 'Helvetica',
                    fontSize: 10.sp,
                    color: statusColor,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
