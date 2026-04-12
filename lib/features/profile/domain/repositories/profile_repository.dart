import '../entities/profile_entity.dart';

abstract class ProfileRepository {
  ProfileEntity getProfile();
  void updateProfile(ProfileEntity profile);
  void logout();
}
