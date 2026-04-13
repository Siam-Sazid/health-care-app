import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../../core/utils/app_images.dart';
import '../../data/models/payment_method_model.dart';
import '../../domain/entities/payment_method_entity.dart';

class SavedPaymentController extends GetxController {
  final paymentMethods = <PaymentMethodEntity>[].obs;
  final selectedMethodId = ''.obs;

  @override
  void onInit() {
    super.onInit();
    _loadPaymentMethods();
  }

  void _loadPaymentMethods() {
    paymentMethods.assignAll([
      const PaymentMethodModel(
        id: 'orange_money',
        name: 'Orange Money',
        imagePath: AppImages.orangeMoney,
      ),
      const PaymentMethodModel(
        id: 'mtn_money',
        name: 'MTN Money',
        imagePath: AppImages.mtnMoney,
      ),
      PaymentMethodModel(
        id: 'card_payment',
        name: 'Card Payment',
        imagePath: AppImages.cardPayment,
        iconSize: 26.sp,
      ),
      const PaymentMethodModel(
        id: 'stripe',
        name: 'Stripe',
        imagePath: AppImages.stripe,
      ),
    ]);
  }

  void onMethodSelected(String id) {
    selectedMethodId.value = id;
  }

  void onAddPayment() {
    // TODO: open add-payment-method flow
  }
}
