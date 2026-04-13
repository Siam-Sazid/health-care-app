import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../data/models/wallet_account_model.dart';
import '../../data/repositories/wallet_repository_impl.dart';
import '../../domain/entities/wallet_account_entity.dart';
import '../widgets/add_account_bottom_sheet.dart';

class WalletController extends GetxController {
  final _repo = WalletRepositoryImpl();

  final accounts = <WalletAccountEntity>[].obs;
  final selectedType = PayoutType.mobileMoney.obs;

  final mobileNumberController = TextEditingController();
  final bankNameController = TextEditingController();
  final bankAccountNumberController = TextEditingController();

  @override
  void onClose() {
    mobileNumberController.dispose();
    bankNameController.dispose();
    bankAccountNumberController.dispose();
    super.onClose();
  }

  void onAddAccountTapped() {
    selectedType.value = PayoutType.mobileMoney;
    mobileNumberController.clear();
    bankNameController.clear();
    bankAccountNumberController.clear();
    Get.bottomSheet(
      const AddAccountBottomSheet(),
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
    );
  }

  void selectType(PayoutType type) => selectedType.value = type;

  void addAccount() {
    final type = selectedType.value;
    if (type == PayoutType.mobileMoney) {
      final number = mobileNumberController.text.trim();
      if (number.isEmpty) return;
      _addEntry(
        type: type,
        label: 'Mobile Money',
        accountNumber: number,
      );
    } else {
      final bankName = bankNameController.text.trim();
      final accountNum = bankAccountNumberController.text.trim();
      if (bankName.isEmpty || accountNum.isEmpty) return;
      _addEntry(
        type: type,
        label: bankName,
        accountNumber: accountNum,
        bankName: bankName,
      );
    }
    Get.back();
  }

  void _addEntry({
    required PayoutType type,
    required String label,
    required String accountNumber,
    String? bankName,
  }) {
    final account = WalletAccountModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      type: type,
      label: label,
      accountNumber: accountNumber,
      bankName: bankName,
    );
    _repo.addAccount(account);
    accounts.add(account);
  }

  void removeAccount(String id) {
    _repo.removeAccount(id);
    accounts.removeWhere((a) => a.id == id);
  }
}
