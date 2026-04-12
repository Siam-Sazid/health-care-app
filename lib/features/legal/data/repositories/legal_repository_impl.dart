import '../../domain/entities/legal_entity.dart';
import '../../domain/repositories/legal_repository.dart';
import '../models/legal_model.dart';

const _loremIpsum =
    'Lorem ipsum dolor sit amet consectetur. Ultrices id feugiat venenatis '
    'habitant mattis viverra elementum purus volutpat. Lacus eu molestie '
    'pulvinar rhoncus integer proin elementum. Pretium sit fringilla massa '
    'tristique aenean commodo leo. Aliquet viverra amet sit porta elementum '
    'et pellentesque posuere. Ullamcorper viverra tortor lobortis viverra '
    'auctor egestas. Nulla condimentum ac metus quam turpis gravida ut velit. '
    'Porta justo lacus consequat sed platea. Ut dui massa quam elit faucibus '
    'consectetur sapien aenean auctor. Felis ipsum amet justo in. Netus amet '
    'in egestas sed auctor lorem. Justo ullamcorper velit habitasse lorem eu '
    'arcu. Non enim a elit urna eget nibh quisque donec condimentum. Elit ut '
    'pellentesque neque in quis at viverra. Nisl etiam tristique odio eget '
    'convallis.';

class LegalRepositoryImpl implements LegalRepository {
  @override
  LegalEntity getAboutUs() => const LegalModel(
        title: 'About Us',
        content: _loremIpsum,
      );

  @override
  LegalEntity getPrivacyPolicy() => const LegalModel(
        title: 'Privacy Policy',
        content: _loremIpsum,
      );

  @override
  LegalEntity getTermsAndConditions() => const LegalModel(
        title: 'Terms & Conditions',
        content: _loremIpsum,
      );
}
