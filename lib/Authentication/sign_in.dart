import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smart_habit_tracker/Authentication/auth_controller.dart';
import 'package:smart_habit_tracker/Widgets/custom_textField.dart';
import 'package:smart_habit_tracker/Widgets/rounded_button.dart';
import 'package:smart_habit_tracker/routes/pages_route.dart';

class SignInPage extends StatelessWidget {
  final _authController = Get.find<AuthController>();

  SignInPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 12),
            child: Text(
              'Welcome Back!',
              style: Theme.of(context).textTheme.titleLarge,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Ready to continue your progress? Let\'s pick up where you left off.',
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              fontSize: 14,
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: 48),
          Obx(() {
            if (_authController.feedback.value.isNotEmpty) {
              return Padding(
                padding: EdgeInsets.only(bottom: 12),
                child: Text(
                  _authController.feedback.value,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).colorScheme.error,
                    fontSize: 14,
                  ),
                ),
              );
            }
            return SizedBox.shrink();
          }),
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
          Obx(
            () => CustomTextfield(
              label: 'Password',
              isPassword: true,
              controller: _authController.passwordController,
              errorText: _authController.passwordError.value,
            ),
          ),
          const SizedBox(height: 14),
          Row(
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
              Text(
                'Remember me',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(context).colorScheme.onSurface,
                  fontWeight: FontWeight.w400,
                  fontSize: 12,
                ),
              ),
              const Spacer(),
              TextButton(
                onPressed: () {
                  Get.toNamed(Routes.forgotPassword);
                },
                child: Text(
                  'Forgot Password?',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Theme.of(context).colorScheme.primary,
                    fontWeight: FontWeight.w400,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 35),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Don\'t have an account?',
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
                onPressed: () => Get.toNamed(Routes.signUp),
                child: Text(
                  ' Sign Up',
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: Theme.of(context).colorScheme.primary,
                    fontWeight: FontWeight.w400,
                    fontSize: 14,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 230),
          Obx(
            () => RoundedButton(
              text: 'Sign In',
              onPressed: () => _authController.signIn(),
              isLoading: _authController.isLoading.value,
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smart_habit_tracker/Authentication/auth_controller.dart';
import 'package:smart_habit_tracker/Widgets/custom_textField.dart';
import 'package:smart_habit_tracker/Widgets/rounded_button.dart';
import 'package:smart_habit_tracker/routes/pages_route.dart';

class SignInPage extends StatelessWidget {
  final _authController = Get.find<AuthController>();

  SignInPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 12),
                child: Text(
                  'Welcome Back!',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Ready to continue your progress? Let\'s pick up where you left off.',
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  fontSize: 14,
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
              const SizedBox(height: 48),
              Obx(() {
                if (_authController.feedback.value.isNotEmpty) {
                  return Padding(
                    padding: EdgeInsets.only(bottom: 12),
                    child: Text(
                      _authController.feedback.value,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Theme.of(context).colorScheme.error,
                        fontSize: 14,
                      ),
                    ),
                  );
                }
                return SizedBox.shrink();
              }),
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
              Obx(
                () => CustomTextfield(
                  label: 'Password',
                  isPassword: true,
                  controller: _authController.passwordController,
                  errorText: _authController.passwordError.value,
                ),
              ),
              const SizedBox(height: 14),
              Row(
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
                  Text(
                    'Remember me',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Theme.of(context).colorScheme.onSurface,
                      fontWeight: FontWeight.w400,
                      fontSize: 12,
                    ),
                  ),
                  const Spacer(),
                  TextButton(
                    onPressed: () {
                      Get.toNamed(Routes.forgotPassword);
                    },
                    child: Text(
                      'Forgot Password?',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Theme.of(context).colorScheme.primary,
                        fontWeight: FontWeight.w400,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 35),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Don\'t have an account?',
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
                    onPressed: () => Get.toNamed(Routes.signUp),
                    child: Text(
                      ' Sign Up',
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: Theme.of(context).colorScheme.primary,
                        fontWeight: FontWeight.w400,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 230),
              Obx(
                () => RoundedButton(
                  text: 'Sign In',
                  onPressed: () => _authController.signIn(),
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
