// lib/controllers/profile_controller.dart
import 'dart:io';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:smart_habit_tracker/Profile/profile_repo.dart';


class ProfileController extends GetxController {
  final ProfileRepository _profileRepository = ProfileRepository();
  final ImagePicker _picker = ImagePicker();

  var profileImage = Rxn<File>();

  @override
  void onInit() {
    super.onInit();
    _loadProfileImage();
  }

  void _loadProfileImage() {
    final savedPath = _profileRepository.getProfileImagePath();
    if (savedPath != null) {
      profileImage.value = File(savedPath);
    }
  }

  Future<void> pickProfileImage() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.camera);
    if (image != null) {
      final newImageFile = File(image.path);
      profileImage.value = newImageFile;
      await _profileRepository.saveProfileImagePath(image.path);
    }
  }
}