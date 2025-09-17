import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smart_habit_tracker/Authentication/auth_controller.dart';
import 'package:smart_habit_tracker/Authentication/required_passwordfield.dart';
import 'package:smart_habit_tracker/Widgets/custom_textField.dart';
import 'package:smart_habit_tracker/Widgets/rounded_button.dart';
import 'package:smart_habit_tracker/routes/pages_route.dart';

class SignUpPage extends StatelessWidget {
  final AuthController _authController = Get.find<AuthController>();

  SignUpPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,

        body: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Start Your Journey',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 8),
              Text(
                'Create your account and begin building better habits, one day at a time',
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  fontSize: 14,
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
              const SizedBox(height: 32),
              Obx(
                () => CustomTextfield(
                  label: 'Full Name',
                  controller: _authController.fullNameController,
                  errorText: _authController.fullNameError.value,
                  onChanged: (value) {
                    // if (_authController.validateFullName(value)) {
                    _authController.validateFullName(value);
                    //  }
                  },
                ),
              ),
              const SizedBox(height: 16),
              Obx(
                () => CustomTextfield(
                  label: 'Email',
                  controller: _authController.emailController,
                  errorText: _authController.emailError.value,
                  onChanged: (value) {
                    // if (_authController.validateFullName(value)) {
                    _authController.validateEmail(value);
                    //  }
                  },
                ),
              ),
              const SizedBox(height: 16),
              PasswordFieldWithRequirements(authController: _authController),
              const SizedBox(height: 16),
              Obx(
                () => CustomTextfield(
                  label: 'Confirm Password',
                  isPassword: true,
                  controller: _authController.confirmPasswordController,
                  errorText: _authController.confirmPasswordError.value,
                ),
              ),
              const SizedBox(height: 8),

              SizedBox(
                child: Row(
                  // mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Obx(
                      () => Checkbox(
                        value: _authController.isChecked.value,
                        onChanged: (value) {
                          _authController.toggleIsChecked();
                        },
                        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        visualDensity: VisualDensity.compact,
                      ),
                    ),
                    // const SizedBox(width: 8),
                    Text(
                      'I agree to GrowTrack\'s',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        fontWeight: FontWeight.w400,
                        fontSize: 12,
                        color: Theme.of(context).colorScheme.onSurface,
                      ),
                    ),
                    //SizedBox(width: 1,)
                    TextButton(
                      style: TextButton.styleFrom(
                        padding: EdgeInsets.zero,
                        minimumSize: Size.zero,
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                      onPressed: () {},
                      child: Text(
                        ' Terms & Conditions',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Theme.of(context).colorScheme.primary,
                          fontWeight: FontWeight.w400,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 35),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Already have an account?',
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: Theme.of(context).colorScheme.onSurface,
                      fontWeight: FontWeight.w400,
                      fontSize: 14,
                    ),
                  ),
                  TextButton(
                    style: TextButton.styleFrom(
                      padding: EdgeInsets.zero,
                      minimumSize: Size.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    onPressed: () => Get.toNamed(Routes.signIn),
                    child: Text(
                      ' Sign In',
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: Theme.of(context).colorScheme.primary,
                        fontWeight: FontWeight.w400,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 130),
              Obx(
                () => RoundedButton(
                  text: 'Sign Up',
                  onPressed: () => _authController.signUp(),
                  isLoading: _authController.isLoading.value,
                  
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}
