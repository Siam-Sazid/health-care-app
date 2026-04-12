import 'package:get/get.dart';
import '../../data/repositories/legal_repository_impl.dart';
import '../../domain/entities/legal_entity.dart';

enum LegalType { aboutUs, privacyPolicy, termsAndConditions }

class LegalController extends GetxController {
  final _repo = LegalRepositoryImpl();
  late final Rx<LegalEntity> content;

  @override
  void onInit() {
    super.onInit();
    final type =
        Get.arguments is LegalType ? Get.arguments as LegalType : LegalType.aboutUs;

    LegalEntity entity;
    switch (type) {
      case LegalType.privacyPolicy:
        entity = _repo.getPrivacyPolicy();
        break;
      case LegalType.termsAndConditions:
        entity = _repo.getTermsAndConditions();
        break;
      default:
        entity = _repo.getAboutUs();
    }

    content = Rx<LegalEntity>(entity);
  }
}
