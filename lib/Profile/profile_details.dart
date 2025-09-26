// lib/screens/profile_screen.dart
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smart_habit_tracker/Authentication/auth_controller.dart';
import 'package:smart_habit_tracker/Authentication/required_passwordfield.dart';
import 'package:smart_habit_tracker/Widgets/custom_textField.dart';
import 'package:smart_habit_tracker/utils/helper_utility.dart';

import 'profile controller.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});


  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final authController = Get.find<AuthController>();
    final profileController = Get.find<ProfileController>();

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back,
            color: Theme.of(context).colorScheme.onSecondary,
          ),
          onPressed: () => Get.back(),
        ),
        title: Text('Profile', style: theme.textTheme.titleLarge),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(
              Icons.check,
              color: Theme.of(context).colorScheme.primary,
            ),
            onPressed: () async {
              await authController.updateProfile();
            },
          ),
        ],
        backgroundColor: theme.scaffoldBackgroundColor,
        elevation: 0,
      ),
      body: Obx(() {
        if (authController.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        final user = authController.userDetails.value;
        if (user == null) {
          return const Center(child: Text("No user data available"));
        }

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // GestureDetector(
              //   onTap: profileController.pickProfileImage,
              //   child: buildProfileAvatar(
              //     profileController: profileController,
              //     theme: theme,
              //     fullName: user.fullName,
              //     radius: 60, // optional
              //   ),
              // ),
              GestureDetector(
  onTap: () {
    showModalBottomSheet(
      context: context,
      builder: (_) {
        return SafeArea(
          child: Wrap(
            children: [
              ListTile(
                leading: const Icon(Icons.photo_camera),
                title: const Text("Take Photo"),
                onTap: () {
                  profileController.pickProfileImage(fromCamera: true);
                  Get.back();
                },
              ),
              ListTile(
                leading: const Icon(Icons.photo_library),
                title: const Text("Choose from Gallery"),
                onTap: () {
                  profileController.pickProfileImage(fromCamera: false);
                  Get.back();
                },
              ),
              if (profileController.profileImage.value != null)
                ListTile(
                  leading: const Icon(Icons.delete),
                  title: const Text("Remove Photo"),
                  onTap: () {
                    profileController.removeProfileImage();
                    Get.back();
                  },
                ),
            ],
          ),
        );
      },
    );
  },
  child: buildProfileAvatar(
    profileController: profileController,
    theme: theme,
    fullName: user.fullName,
    radius: 60,
  ),
),


              const SizedBox(height: 16),

              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // User Information Section
                  _buildSectionTitle(context, 'User Information'),
                  SizedBox(height: 15),
                  Obx(
                    () => TextFormField(
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.onSecondary,
                        fontWeight: FontWeight.w400,
                        fontSize: 16,
                      ),
                      initialValue:
                          authController.userDetails.value?.fullName ?? "",
                      onChanged: (value){
                         authController.fullNameController.text = value;
                         authController.validateFullName(value);
                      },
                         
                      decoration: InputDecoration(
                        errorText: authController.fullNameError.value,
                        labelText: "Full Name",
                        labelStyle: TextStyle(
                          fontStyle: FontStyle.normal,
                          color: theme.colorScheme.onSecondary,
                          fontWeight: FontWeight.w400,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ),
                
          const SizedBox(height: 16),
                  Obx(
                    () => TextFormField(
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.onSecondary,
                        fontWeight: FontWeight.w400,
                        fontSize: 16,
                      ),
                      initialValue:
                          authController.userDetails.value?.email ?? "",
                      onChanged: (value) {
                        authController.emailController.text = value;
                        authController.validateEmail(value);
                      },
                          
                      decoration: InputDecoration(
                        labelText: "Email Address",
                        errorText: authController.emailError.value,

                        labelStyle: TextStyle(
                          fontStyle: FontStyle.normal,
                          color: theme.colorScheme.onSecondary,
                          fontWeight: FontWeight.w400,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 15),

                  Text(
                    'Change Password',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSecondary,
                      fontWeight: FontWeight.w700,
                      fontSize: 16,
                    ),
                  ),
                  SizedBox(height: 15),
                  
          PasswordFieldWithRequirements(authController: authController,hintText: 'Enter new Password',),
                ],
              ),
            ],
          ),
        );
      }),
    );
  }


  Widget buildProfileAvatar({
  required ProfileController profileController,
  required ThemeData theme,
  required String fullName,
  double radius = 60,
}) {
  

  return Obx(() {
    final profileImageFile = profileController.profileImage.value;

    return Stack(
      alignment: Alignment.center,
      children: [
        CircleAvatar(
          radius: radius,
          backgroundColor: profileImageFile == null
              ? theme.colorScheme.primary.withOpacity(0.5)
              : Colors.transparent,
          child: profileImageFile != null
              ? ClipOval(
                  child: Image.file(
                    profileImageFile,
                    fit: BoxFit.cover,
                    width: radius * 2,
                    height: radius * 2,
                  ),
                )
              : Text(
                  getInitials(fullName),
                  style: theme.textTheme.headlineMedium!.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
        ),

        // Camera icon overlay
        // Positioned(
        //   bottom: 4,
        //   right: 4,
        //   child: GestureDetector(
        //     onTap: profileController.pickProfileImage,
        //     child: Container(
        //       padding: const EdgeInsets.all(6),
        //       decoration: BoxDecoration(
        //         border: Border.all(color: theme.primaryColorDark,),
        //         color: theme.scaffoldBackgroundColor,
        //         shape: BoxShape.circle,
        //         boxShadow: [
        //           BoxShadow(
        //             color: Colors.black.withOpacity(0.2),
        //             blurRadius: 4,
        //             offset: const Offset(0, 2),
        //           ),
        //         ],
        //       ),
        //       child:  Icon(
        //         Icons.camera_alt,
        //         size: 18,
        //         color: theme.primaryColorDark,
        //       ),
        //     ),
        //   ),
        // ),

        // Camera icon overlay
Positioned(
  bottom: 4,
  right: 4,
  child: GestureDetector(
    onTap: () {
      showModalBottomSheet(
        context: Get.context!, // ✅ safe to use Get.context
        builder: (_) {
          return SafeArea(
            child: Wrap(
              children: [
                ListTile(
                  leading: const Icon(Icons.photo_camera),
                  title: const Text("Take Photo"),
                  onTap: () {
                    profileController.pickProfileImage(fromCamera: true);
                    Get.back();
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.photo_library),
                  title: const Text("Choose from Gallery"),
                  onTap: () {
                    profileController.pickProfileImage(fromCamera: false);
                    Get.back();
                  },
                ),
                if (profileController.profileImage.value != null)
                  ListTile(
                    leading: const Icon(Icons.delete),
                    title: const Text("Remove Photo"),
                    onTap: () {
                      profileController.removeProfileImage();
                      Get.back();
                    },
                  ),
              ],
            ),
          );
        },
      );
    },
    child: Container(
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        border: Border.all(color: theme.primaryColorDark),
        color: theme.scaffoldBackgroundColor,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Icon(
        Icons.camera_alt,
        size: 18,
        color: theme.primaryColorDark,
      ),
    ),
  ),
),

      ],
    );
  });
}


  Widget _buildSectionTitle(BuildContext context, String title) {
    return Container(
      alignment: Alignment.centerLeft,
      margin: const EdgeInsets.only(top: 16),
      child: Text(
        title,
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
          color: Theme.of(context).colorScheme.onSecondary,
          fontWeight: FontWeight.w700,
          fontSize: 16,
        ),
      ),
    );
  }
}
