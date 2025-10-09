// lib/controllers/profile_controller.dart
import 'dart:io';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:smart_habit_tracker/Profile/profile_repo.dart';


// class ProfileController extends GetxController {
// //   final ProfileRepository _profileRepository;  ProfileController(this._profileRepository);
// //  final _profileRepo =Get.find<Profil>
// final ProfileRepository _profileRepository; 
// ProfileController(this._profileRepository);
//   final ImagePicker _picker = ImagePicker();

//   var profileImage = Rxn<File>();

//   @override
//   void onInit() {
//     super.onInit();
//     _loadProfileImage();
//   }


  

//   void _loadProfileImage() {
//     final savedPath = _profileRepository.getProfileImagePath();
//     if (savedPath != null) {
//       profileImage.value = File(savedPath);
//     }
//   }

//   Future<void> pickProfileImage() async {
//     final XFile? image = await _picker.pickImage(source: ImageSource.camera);
//     if (image != null) {
//       final newImageFile = File(image.path);
//       profileImage.value = newImageFile;
//       await _profileRepository.saveProfileImagePath(image.path);
//     }
//   }
// }


import 'dart:io' show File; // Only for mobile
import 'package:flutter/foundation.dart' show kIsWeb;
import 'dart:io';
import 'dart:typed_data';

// class ProfileController extends GetxController {
//   final ProfileRepository _profileRepository;
//   ProfileController(this._profileRepository);

//   final ImagePicker _picker = ImagePicker();

//   // For mobile/desktop (File-based)
//   var profileImage = Rxn<File>();

//   // For web (Uint8List-based)
//   var profileImageWeb = Rxn<Uint8List>();

//   @override
//   void onInit() {
//     super.onInit();
//     _loadProfileImage();
//   }

//   void _loadProfileImage() {
//     final savedPath = _profileRepository.getProfileImagePath();
//     if (savedPath != null && !kIsWeb) {
//       profileImage.value = File(savedPath);
//     }
//     // On web, you could load from local storage/base64 if you saved it that way
//   }

//   Future<void> pickProfileImage() async {
//     final XFile? image = await _picker.pickImage(source: ImageSource.camera);

//     if (image != null) {
//       if (kIsWeb) {
//         // Web: read as bytes
//         final bytes = await image.readAsBytes();
//         profileImageWeb.value = bytes;
//         // Optionally save as base64 instead of file path
//       } else {
//         // Mobile/Desktop: save as file
//         final newImageFile = File(image.path);
//         profileImage.value = newImageFile;
//         await _profileRepository.saveProfileImagePath(image.path);
//       }
//     }
//   }
// }
// class ProfileController extends GetxController {
//   final ProfileRepository _profileRepository;
//   ProfileController(this._profileRepository);

//   final ImagePicker _picker = ImagePicker();

//   var profileImage = Rxn<File>();
//   var profileImageWeb = Rxn<Uint8List>();

//   @override
//   void onInit() {
//     super.onInit();
//     loadSavedImage(); // ✅ always load from Hive when controller starts
//   }

//   void loadSavedImage() {
//     if (kIsWeb) {
//       final bytes = _profileRepository.getProfileImageBytes();
//       if (bytes != null) {
//         profileImageWeb.value = bytes;
//       }
//     } else {
//       final savedPath = _profileRepository.getProfileImagePath();
//       if (savedPath != null) {
//         profileImage.value = File(savedPath);
//       }
//     }
//   }

//   Future<void> pickProfileImage() async {
//     final XFile? image = await _picker.pickImage(source: ImageSource.gallery);

//     if (image != null) {
//       if (kIsWeb) {
//         final bytes = await image.readAsBytes();
//         profileImageWeb.value = bytes;
//         await _profileRepository.saveProfileImageBytes(bytes);
//       } else {
//         final newImageFile = File(image.path);
//         profileImage.value = newImageFile;
//         await _profileRepository.saveProfileImagePath(image.path);
//       }
//     }
//   }
// }




class ProfileController extends GetxController {
  final ProfileRepository _profileRepository;
  ProfileController(this._profileRepository);

  final ImagePicker _picker = ImagePicker();

  var profileImage = Rxn<File>();

  @override
  void onInit() {
    super.onInit();
    loadSavedImage();
  }

  void loadSavedImage() {
    final savedPath = _profileRepository.getProfileImagePath();
    if (savedPath != null && File(savedPath).existsSync()) {
      profileImage.value = File(savedPath);
    }
  }

  /// Pick from gallery or camera
  Future<void> pickProfileImage({bool fromCamera = false}) async {
    final XFile? image = await _picker.pickImage(
      source: fromCamera ? ImageSource.camera : ImageSource.gallery,
      imageQuality: 85, // reduce size a bit
    );

    if (image != null) {
      final newImageFile = File(image.path);
      profileImage.value = newImageFile;
      await _profileRepository.saveProfileImagePath(image.path);
    }
  }

  /// Remove/reset the profile picture
  Future<void> removeProfileImage() async {
    profileImage.value = null;
    await _profileRepository.clearProfileImage();
  }
}
