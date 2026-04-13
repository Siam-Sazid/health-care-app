import 'package:get/get.dart';
import '../../data/repositories/earning_repository_impl.dart';
import '../../domain/entities/earning_entity.dart';
import '../widgets/request_payout_dialog.dart';

enum WithdrawMethod { mobileMoney, bankAccount }

class EarningController extends GetxController {
  final _repo = EarningRepositoryImpl();

  late final Rx<EarningEntity> earning;
  final selectedMethod = WithdrawMethod.mobileMoney.obs;

  @override
  void onInit() {
    super.onInit();
    earning = Rx<EarningEntity>(_repo.getEarnings());
  }

  String formatAmount(double amount) =>
      '${amount.toInt()} XAF';

  String formatDate(DateTime date) {
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
    ];
    return '${months[date.month - 1]} ${date.day}, ${date.year}';
  }

  void selectMethod(WithdrawMethod method) => selectedMethod.value = method;

  void onRequestPayout() {
    selectedMethod.value = WithdrawMethod.mobileMoney;
    Get.dialog(const RequestPayoutDialog());
  }

  void confirmPayout() {
    final method = selectedMethod.value == WithdrawMethod.mobileMoney
        ? 'Mobile Money'
        : 'Bank Account';
    _repo.requestPayout(
      amount: earning.value.availableBalance,
      method: method,
    );
    Get.back();
  }
}
