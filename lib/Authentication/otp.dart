import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:smart_habit_tracker/Authentication/auth_controller.dart';
import 'package:smart_habit_tracker/Widgets/custom_textField.dart';
import 'package:smart_habit_tracker/Widgets/rounded_button.dart';
import 'package:smart_habit_tracker/routes/pages_route.dart';

class OtpPage extends StatelessWidget {
  final AuthController _authController = Get.find<AuthController>();

  OtpPage({super.key});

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
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// === OTP SECTION ===
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Enter OTP Code',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'A secure code was sent to your email, \nenter the code below to continue.',
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: Theme.of(context).colorScheme.onSurface,
                      fontSize: 14,
                      // fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 32),

                  // OTP Fields
                  Padding(
                    padding: const EdgeInsets.only(left: 10, right: 10),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: List.generate(
                        4,
                        (index) => _buildOtpUi(context, index),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Obx(
                    () => _authController.otpErrorMessage.value.isNotEmpty
                        ? Text(
                            _authController.otpErrorMessage.value,
                            style: TextStyle(
                              color: Theme.of(context).colorScheme.error,
                            ),
                          )
                        : const SizedBox(),
                  ),
                  // Timer
                  Obx(
                    () => _authController.isTimerRunning.value
                        ? buildTimer(context)
                        : const SizedBox.shrink(),
                  ),
                  const SizedBox(height: 10),
                  // Resend button
                  Center(
                    child: TextButton(
                      onPressed: _authController.isTimerRunning.value
                          ? null
                          : _authController.resetTimer,
                      child: Text(
                        'Resend Code',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w400,
                          color: Theme.of(context).colorScheme.primary,
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              /// Push everything down
              const Spacer(),

              /// === VERIFY BUTTON ===
              Obx(
                () => RoundedButton(
                  text: 'Send Verify',
                  onPressed: _authController.isLoading.value
                      ? null
                      : () => _authController.verifyOtp(),
                  isLoading: _authController.isLoading.value,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildTimer(BuildContext context) {
    return Center(
      child: SizedBox(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'You can resend the code in ',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            Obx(
              () => Text(
                _authController.timeLeft.value.toString(),
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(context).colorScheme.primary,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
            Text(' seconds', style: Theme.of(context).textTheme.bodyMedium),
          ],
        ),
      ),
    );
  }

  Widget _buildOtpUi(BuildContext context, int index) {
    return Column(
      children: [
        SizedBox(
          height: 64,
          width: 64,
          child: Obx(
            () => TextFormField(
              onTap: () {
                _authController.otpError.value = false;
                _authController.isOtpCorrect.value = false;
                _authController.otpErrorMessage.value = '';
              },
              controller: _authController.otpControllers[index],
              cursorColor: Theme.of(context).colorScheme.primary,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              onChanged: (value) {
                _authController.otpErrorMessage.value = '';
                if (value.length == 1) {
                  FocusScope.of(context).nextFocus();
                } else if (value.isEmpty) {
                  FocusScope.of(context).previousFocus();
                }
              },
              keyboardType: TextInputType.number,
              textAlign: TextAlign.center,
              inputFormatters: [
                LengthLimitingTextInputFormatter(1),
                FilteringTextInputFormatter.digitsOnly,
              ],
              decoration: InputDecoration(
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: _authController.isOtpCorrect.value
                        ? Colors.green
                        : _authController.otpError.value
                        ? Theme.of(context).colorScheme.error
                        : Theme.of(context).colorScheme.secondary,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
                errorBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: Theme.of(context).colorScheme.error,
                  ),
                ),
                focusedErrorBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: Theme.of(context).colorScheme.error,
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
