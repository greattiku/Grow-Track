// lib/repositories/profile_repository.dart
import 'package:hive/hive.dart';

class ProfileRepository {
  static const _profileImagePathKey = 'profileImagePath';
  final Box _userBox = Hive.box('userSettings');

  Future<void> saveProfileImagePath(String path) async {
    await _userBox.put(_profileImagePathKey, path);
  }

  String? getProfileImagePath() {
    return _userBox.get(_profileImagePathKey);
  }
}