import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smart_habit_tracker/Authentication/auth_controller.dart';
import 'package:smart_habit_tracker/Widgets/custom_text_field.dart';

class PasswordFieldWithRequirements extends StatefulWidget {
  final AuthController authController;
  final String? hintText;
  const PasswordFieldWithRequirements({
    super.key,
    required this.authController,
     this.hintText,
  });

  @override
  _PasswordFieldWithRequirementsState createState() =>
      _PasswordFieldWithRequirementsState();
}

class _PasswordFieldWithRequirementsState
    extends State<PasswordFieldWithRequirements> {
  bool _isFocused = false;

  Widget _buildRequirement(String text, RxBool condition) {
    return Obx(
      () => Row(
        children: [
          Container(
            width: 18,
            height: 18,
            decoration: BoxDecoration(
              border: Border.all(
                color: condition.value
                    ? Theme.of(context).colorScheme.primary
                    : Theme.of(
                        context,
                      ).colorScheme.primary, // ✅ blue border when not valid
                width: 1,
              ),
              borderRadius: BorderRadius.circular(4), // 4 corners, not rounded
              color: condition.value
                  ? Theme.of(context).colorScheme.primary
                  : Color(0XFFB9C8F3),
            ),
            child: condition.value
                ? const Icon(
                    Icons.check,
                    size: 14,
                    color: Colors.white,
                  ) // white tick inside
                : null,
          ),
          const SizedBox(width: 6),
          Text(text, style: const TextStyle(fontSize: 13)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Focus(
          onFocusChange: (focused) {
            setState(() {
              _isFocused = focused;
            });
          },
          child: Obx(
            () => CustomTextfield(
              label: "Password",
              hintText: widget.hintText,
              isPassword: true, // 👈 this enables the eye icon
              controller: widget.authController.passwordController,
              errorText: widget.authController.passwordError.value,
              onChanged: (value) {
                widget.authController.passwordError.value = widget
                    .authController
                    .validatePassword(value);
              },
            ),
          ),
        ),
        const SizedBox(height: 8),

        // ✅ Checklist shows only while focused or invalid
        if (_isFocused || widget.authController.passwordError.value != null)
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildRequirement(
                "At least 8 characters",
                widget.authController.hasMinLength,
              ),
              SizedBox(height: 2),
              _buildRequirement(
                "One uppercase letter",
                widget.authController.hasUppercase,
              ),
              SizedBox(height: 2),
              _buildRequirement(
                "One lowercase letter",
                widget.authController.hasLowercase,
              ),
              SizedBox(height: 2),
              _buildRequirement("One number", widget.authController.hasNumber),
              SizedBox(height: 2),
              _buildRequirement(
                "One special character",
                widget.authController.hasSpecialChar,
              ),
            ],
          ),
      ],
    );
  }
}
