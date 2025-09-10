import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smart_habit_tracker/Authentication/auth_controller.dart';
import 'package:smart_habit_tracker/Widgets/custom_textField.dart';
import 'package:smart_habit_tracker/Widgets/rounded_button.dart';
import 'package:smart_habit_tracker/routes/pages_route.dart';

class ForgotPasswordPage extends StatelessWidget {
  final AuthController _authController = Get.find<AuthController>();

  ForgotPasswordPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
              'Forgot Your Password?',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            Text(
              'No worries! Enter the email associated with your GrowTrack account to receive a password reset code.',
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                fontSize: 14,
                color: Theme.of(context).colorScheme.onSurface,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 32),
            Obx(
              () => CustomTextfield(
                label: 'Email',
                controller: _authController.emailController,
                errorText: _authController.emailError.value,
                icon: Icons.email,
                onChanged: (value) => _authController.validateEmail(value),
              ),
            ),
            const SizedBox(height: 370),
            Obx(
              () => RoundedButton(
                text: 'Send OTP',
                onPressed: _authController.isEmailValid.value
                    ? () {
                        if (_authController.validateEmail(
                          _authController.emailController.text,
                        )) {
                          // _authController.sendPasswordResetEmail();
                          Get.snackbar(
                            'Success',
                            'OTP reset email sent. Please check your inbox.',
                            snackPosition: SnackPosition.TOP,
                            backgroundColor: Theme.of(
                              context,
                            ).colorScheme.primary,
                            colorText: Theme.of(context).colorScheme.onPrimary,
                          );
                        }
                        Get.toNamed(Routes.otp);
                      }
                    : null,
                isLoading: _authController.isLoading.value,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
