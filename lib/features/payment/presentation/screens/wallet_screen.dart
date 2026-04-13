import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/app_images.dart';
import '../../../../shared/widgets/custom_app_bar.dart';
import '../../domain/entities/wallet_account_entity.dart';
import '../controller/wallet_controller.dart';

class WalletScreen extends GetView<WalletController> {
  const WalletScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const CustomAppBar(title: 'Wallet'),
      body: Obx(() => controller.accounts.isEmpty
          ? _EmptyWallet(onAdd: controller.onAddAccountTapped)
          : _AccountList(
              accounts: controller.accounts,
              onRemove: controller.removeAccount,
              onAdd: controller.onAddAccountTapped,
            )),
    );
  }
}

// ─── Empty state ──────────────────────────────────────────────────────────────

class _EmptyWallet extends StatelessWidget {
  final VoidCallback onAdd;

  const _EmptyWallet({required this.onAdd});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 40.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SvgPicture.asset(
              AppImages.noPayment,
              width: 160.w,
            ),
            SizedBox(height: 20.h),
            Text(
              'No Payment Method Added',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: 'Helvetica',
                fontSize: 16.sp,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
            SizedBox(height: 6.h),
            Text(
              'You can add your payment Method',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: 'Helvetica',
                fontSize: 13.sp,
                color: AppColors.textSecondary,
              ),
            ),
            SizedBox(height: 24.h),
            _AddAccountButton(onTap: onAdd),
          ],
        ),
      ),
    );
  }
}

// ─── Accounts list ────────────────────────────────────────────────────────────

class _AccountList extends StatelessWidget {
  final List<WalletAccountEntity> accounts;
  final void Function(String) onRemove;
  final VoidCallback onAdd;

  const _AccountList({
    required this.accounts,
    required this.onRemove,
    required this.onAdd,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ...accounts.map((account) => Padding(
                padding: EdgeInsets.only(bottom: 12.h),
                child: _AccountCard(account: account, onRemove: onRemove),
              )),
          SizedBox(height: 4.h),
          _AddAccountButton(onTap: onAdd),
        ],
      ),
    );
  }
}

// ─── Account card ─────────────────────────────────────────────────────────────

class _AccountCard extends StatelessWidget {
  final WalletAccountEntity account;
  final void Function(String) onRemove;

  const _AccountCard({required this.account, required this.onRemove});

  @override
  Widget build(BuildContext context) {
    final isMobile = account.type == PayoutType.mobileMoney;
    final isOrange = account.label.toLowerCase().contains('orange') ||
        (account.accountNumber.startsWith('+237 6') &&
            account.type == PayoutType.mobileMoney);

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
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
              color: isMobile
                  ? (isOrange
                      ? const Color(0xFFFF6B00)
                      : const Color(0xFFFFCC00))
                  : AppColors.primary50,
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: isMobile
                ? _mobileIcon(isOrange)
                : Icon(Icons.credit_card_outlined,
                    size: 20.sp, color: AppColors.primary),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Text(
              isMobile
                  ? (isOrange ? 'Orange Money' : 'MTN Money')
                  : account.label,
              style: TextStyle(
                fontFamily: 'Helvetica',
                fontSize: 14.sp,
                color: AppColors.textPrimary,
              ),
            ),
          ),
          GestureDetector(
            onTap: () => onRemove(account.id),
            child:
                Icon(Icons.delete_outline, size: 20.sp, color: AppColors.error),
          ),
        ],
      ),
    );
  }

  Widget _mobileIcon(bool isOrange) {
    final path = isOrange ? AppImages.orangeMoney : AppImages.mtnMoney;
    return ClipRRect(
      borderRadius: BorderRadius.circular(8.r),
      child: path.endsWith('.svg')
          ? SvgPicture.asset(path,
              width: 40.w, height: 40.w, fit: BoxFit.cover)
          : Image.asset(path,
              width: 40.w, height: 40.w, fit: BoxFit.cover),
    );
  }
}

// ─── Add account button ───────────────────────────────────────────────────────

class _AddAccountButton extends StatelessWidget {
  final VoidCallback onTap;

  const _AddAccountButton({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
        decoration: BoxDecoration(
          color: AppColors.primary,
          borderRadius: BorderRadius.circular(8.r),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.add, size: 16.sp, color: Colors.white),
            SizedBox(width: 6.w),
            Text(
              'Add Account',
              style: TextStyle(
                fontFamily: 'Helvetica',
                fontSize: 13.sp,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
