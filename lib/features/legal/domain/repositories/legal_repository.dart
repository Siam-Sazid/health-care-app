import '../entities/legal_entity.dart';

abstract class LegalRepository {
  LegalEntity getAboutUs();
  LegalEntity getPrivacyPolicy();
  LegalEntity getTermsAndConditions();
}
