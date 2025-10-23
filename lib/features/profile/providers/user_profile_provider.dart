import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lunara/features/profile/models/user_profile.dart';
import 'package:lunara/core/services/database_service.dart';

final userProfileProvider = StateNotifierProvider<UserProfileNotifier, UserProfile?>((ref) {
  return UserProfileNotifier();
});

class UserProfileNotifier extends StateNotifier<UserProfile?> {
  UserProfileNotifier() : super(null) {
    _loadProfile();
  }

  void _loadProfile() {
    state = DatabaseService.getUserProfile();
  }

  Future<void> saveProfile(UserProfile profile) async {
    await DatabaseService.saveUserProfile(profile);
    state = profile;
  }

  Future<void> updateProfile(UserProfile updatedProfile) async {
    await DatabaseService.saveUserProfile(updatedProfile);
    state = updatedProfile;
  }

  void clearProfile() {
    state = null;
  }
}
