import 'package:flutter/material.dart';

class CustomTextfield extends StatefulWidget {
  final String? label;
  final bool isPassword;
  final String? errorText;
  final TextEditingController controller;
  final IconData? icon;
  final ValueChanged<String>? onChanged;
  final String? hintText;
  final String? initialValue;
  final TextInputType? keyboardType;
  const CustomTextfield({
    super.key,
    this.label,
    this.isPassword = false,
    this.errorText,
    required this.controller,
    this.icon,
    this.onChanged,
    this.initialValue,
    this.hintText,
    this.keyboardType,
  });

  @override
  State<CustomTextfield> createState() => _CustomTextfieldState();
}

class _CustomTextfieldState extends State<CustomTextfield> {
  bool _obscureText = true;
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return TextFormField(
      controller: widget.controller,
      keyboardType: widget.keyboardType,
      obscureText: widget.isPassword ? _obscureText : false,
      onChanged: widget.onChanged,
      style: Theme.of(context).textTheme.bodyLarge,
      decoration: InputDecoration(
        
                        labelStyle: TextStyle(fontStyle: FontStyle.normal,
  color: theme.colorScheme.onSecondary,
  fontWeight: FontWeight.w400,
  fontSize: 14,

                        ),
        labelText: widget.label,
        hintText: widget.hintText,
        errorText: widget.errorText,
        prefixIcon: widget.icon != null
            ? Icon(widget.icon, color: Theme.of(context).colorScheme.secondary)
            : null,
        suffixIcon: widget.isPassword
            ? IconButton(
                icon: Icon(
                  _obscureText ? Icons.visibility : Icons.visibility_off,
                  color: Theme.of(context).colorScheme.onSurface,
                ),
                onPressed: () {
                  setState(() {
                    _obscureText = !_obscureText;
                  });
                },
              )
            : null,
        border: OutlineInputBorder(
          // Border subtle
        ),
      ),
    );
  }
}
