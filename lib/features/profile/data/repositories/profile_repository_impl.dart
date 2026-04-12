import '../../../../core/utils/app_images.dart';
import '../../domain/entities/profile_entity.dart';
import '../../domain/repositories/profile_repository.dart';
import '../models/profile_model.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  @override
  ProfileEntity getProfile() {
    return const ProfileModel(
      id: 'user-001',
      name: 'Mohammod Jakuan',
      phone: '+880 189* ****',
      avatarPath: AppImages.mockDoctor1,
    );
  }

  @override
  void updateProfile(ProfileEntity profile) {
    // TODO: persist to backend
  }

  @override
  void logout() {
    // TODO: clear session/tokens
  }
}
