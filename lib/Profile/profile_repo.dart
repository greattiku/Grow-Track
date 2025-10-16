// lib/repositories/profile_repository.dart
import 'package:hive/hive.dart';
import 'package:smart_habit_tracker/Authentication/token_storage.dart';
import 'package:hive_flutter/hive_flutter.dart';


class ProfileRepository {
  static const _profileImagePathKey = 'profileImagePath';
  final Box _userBox = Hive.box('userSettings');

  Future<void> saveProfileImagePath(String path) async {
    await _userBox.put(_profileImagePathKey, path);
  }

  String? getProfileImagePath() {
    return _userBox.get(_profileImagePathKey);
  }

  Future<void> clearProfileImage() async {
    await _userBox.delete(_profileImagePathKey);
  }

  bool get isLoggedIn => _userBox.get('isLoggedIn', defaultValue: false);
  bool get hasOnboarded => _userBox.get('hasOnboarded', defaultValue: false);

  void setLoggedIn(bool value) => _userBox.put('isLoggedIn', value);
  void setOnboarded(bool value) => _userBox.put('hasOnboarded', value);

  void logout() async {
    _userBox.put('isLoggedIn', false);
  //  await clearProfileImage();
    await TokenStorage.clearToken();
   // setOnboarded(true);
  }
}
