// lib/screens/auth/secure_account_page.dart (or wherever your auth pages are)
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smart_habit_tracker/Authentication/auth_controller.dart';
import 'package:smart_habit_tracker/Authentication/required_passwordfield.dart';
import 'package:smart_habit_tracker/routes/pages_route.dart';
import 'package:smart_habit_tracker/widgets/custom_textfield.dart';
import 'package:smart_habit_tracker/widgets/rounded_button.dart';

class SecureAccountPage extends StatelessWidget {
  final AuthController _authController = Get.find<AuthController>();

  SecureAccountPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          elevation: 0,
          leading: IconButton(
            icon: Icon(
              Icons.arrow_back_ios,
              color: Theme.of(context).colorScheme.onSurface,
            ),
            onPressed: () => Get.back(),
          ),
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Secure Your Account',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 8),
              Text(
                'Create a new password for your SmartHabit account, make sure it is secure and easy to remember.',
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
              const SizedBox(height: 32),
              PasswordFieldWithRequirements(authController: _authController),
              const SizedBox(height: 8),

              const SizedBox(height: 16),
              Obx(
                () => CustomTextfield(
                  label: 'Confirm New Password',
                  isPassword: true,
                  controller: _authController.confirmNewPasswordController,
                  errorText: _authController.confirmNewPasswordError.value,
                  onChanged: _authController.validateConfirmNewPassword,
                ),
              ),
              const SizedBox(height: 290),
              Obx(
                () => RoundedButton(
                  text: 'Save Password',
                  onPressed: () {
                    _authController.saveNewPassword();
                    Get.toNamed(Routes.resetSuccess);
                  },
                  isLoading: _authController.isLoading.value,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
