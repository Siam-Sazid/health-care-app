import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../../core/routes/route_names.dart';
import '../../../../../core/utils/app_images.dart';
import '../../../../../shared/screens/success_screen.dart';
import '../../../patient/doctor_detail/domain/entities/doctor_entity.dart';
import '../../../patient/set_appointment/domain/entities/family_member_entity.dart';
import '../../data/models/payment_method_model.dart';
import '../../domain/entities/payment_method_entity.dart';

class PaymentController extends GetxController {
  late final DoctorEntity doctor;
  late final DateTime selectedDate;
  late final String selectedTime;
  late final FamilyMemberEntity selectedMember;
  late final String contactNumber;

  final paymentMethods = <PaymentMethodEntity>[].obs;
  final selectedMethodId = ''.obs;
  final savePaymentMethod = false.obs;

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments as Map<String, dynamic>;
    doctor = args['doctor'] as DoctorEntity;
    selectedDate = args['selectedDate'] as DateTime;
    selectedTime = args['selectedTime'] as String;
    selectedMember = args['selectedMember'] as FamilyMemberEntity;
    contactNumber = args['contactNumber'] as String? ?? '';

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

  void toggleSavePaymentMethod(bool value) {
    savePaymentMethod.value = value;
  }

  void onReadyToPayment() {
    Get.toNamed(RouteNames.paymentMethod, arguments: Get.arguments);
  }

  void onProceed() {
    if (selectedMethodId.value.isEmpty) return;
    Get.offAllNamed(
      RouteNames.success,
      arguments: const SuccessScreenArgs(
        title: 'Succesfully Booked Yur Consultation',
        subtitle: '',
        buttonText: 'Back to My Appointment',
        nextRoute: RouteNames.setAppointment,
      ),
    );
  }

  String get formattedDate {
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
    ];
    return '${months[selectedDate.month - 1]} ${selectedDate.day}, ${selectedDate.year} at $selectedTime';
  }
}
