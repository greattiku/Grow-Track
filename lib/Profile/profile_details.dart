// // lib/screens/profile_screen.dart
// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';

// import 'profile controller.dart';

// class ProfileScreen extends StatelessWidget {
//   const ProfileScreen({super.key});

//   // A helper function to get initials from a full name
//   String _getInitials(String fullName) {
//     if (fullName.isEmpty) {
//       return '';
//     }
//     final List<String> parts = fullName.split(' ');
//     String initials = '';
//     if (parts.isNotEmpty) {
//       initials += parts[0][0].toUpperCase();
//       if (parts.length > 1) {
//         initials += parts.last[0].toUpperCase();
//       }
//     }
//     return initials;
//   }

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);
//     final ProfileController profileController = Get.put(ProfileController());
    
//     // This should be populated from your UserModel instance
//     final UserModel user = UserModel(
//       fullName: 'Andrew Nwachukwu',
//       email: 'andrewnwan@example.mail',
//     );

//     return Scaffold(
//       appBar: AppBar(
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back),
//           onPressed: () => Get.back(),
//         ),
//         title: Text('Profile', style: theme.textTheme.titleLarge),
//         centerTitle: true,
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.check),
//             onPressed: () {
//               // Handle saving changes
//             },
//           ),
//         ],
//         backgroundColor: theme.scaffoldBackgroundColor,
//         elevation: 0,
//       ),
//       body: SingleChildScrollView(
//         child: Padding(
//           padding: const EdgeInsets.all(16.0),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.center,
//             children: [
//               // User Profile Picture
//               GestureDetector(
//                 onTap: profileController.pickProfileImage,
//                 child: Obx(() {
//                   final profileImageFile = profileController.profileImage.value;
//                   return CircleAvatar(
//                     radius: 60,
//                     backgroundColor: profileImageFile == null
//                         ? theme.colorScheme.primary.withOpacity(0.5)
//                         : Colors.transparent,
//                     child: profileImageFile != null
//                         ? ClipOval(
//                             child: Image.file(
//                               profileImageFile,
//                               fit: BoxFit.cover,
//                               width: 120,
//                               height: 120,
//                             ),
//                           )
//                         : Text(
//                             _getInitials(user.fullName),
//                             style: theme.textTheme.headlineMedium!.copyWith(
//                               color: Colors.white,
//                               fontWeight: FontWeight.bold,
//                             ),
//                           ),
//                   );
//                 }),
//               ),
//               const SizedBox(height: 16),
              
//               // Camera Icon Overlay
//               Container(
//                 alignment: Alignment.center,
//                 transform: Matrix4.translationValues(40, -40, 0),
//                 child: const CircleAvatar(
//                   radius: 20,
//                   backgroundColor: Colors.white,
//                   child: Icon(Icons.camera_alt, size: 24, color: Colors.blue),
//                 ),
//               ),
//               const SizedBox(height: 16),

//               // User Information Section
//               _buildSectionTitle(context, 'User Information'),
//               _buildTextField(context, 'Full Name', user.fullName, readOnly: false),
//               _buildTextField(context, 'Email Address', user.email, readOnly: true),
//               _buildTextField(context, 'Password', '••••••••', obscureText: true),
//               const SizedBox(height: 24),

//               // Change Password Section
//               _buildSectionTitle(context, 'Change Password'),
//               _buildTextField(context, 'Password', '••••••••', obscureText: true),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   // Helper widget for section titles
//   Widget _buildSectionTitle(BuildContext context, String title) {
//     return Container(
//       alignment: Alignment.centerLeft,
//       child: Text(
//         title,
//         style: Theme.of(context).textTheme.titleSmall!.copyWith(
//           fontWeight: FontWeight.bold,
//           color: Colors.grey[700],
//         ),
//       ),
//     );
//   }

//   // Helper widget for text fields
//   Widget _buildTextField(BuildContext context, String label, String value, {bool readOnly = false, bool obscureText = false}) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 8.0),
//       child: TextField(
//         controller: TextEditingController(text: value),
//         readOnly: readOnly,
//         obscureText: obscureText,
//         decoration: InputDecoration(
//           labelText: label,
//           labelStyle: TextStyle(color: Colors.grey[600]),
//           border: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(12),
//             borderSide: BorderSide(color: Colors.grey[300]!),
//           ),
//           focusedBorder: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(12),
//             borderSide: BorderSide(color: Theme.of(context).colorScheme.primary, width: 2),
//           ),
//           suffixIcon: obscureText ? Icon(Icons.remove_red_eye_outlined, color: Colors.grey[600]) : null,
//         ),
//         style: Theme.of(context).textTheme.bodyLarge,
//       ),
//     );
//   }
// }