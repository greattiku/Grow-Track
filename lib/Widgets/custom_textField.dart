import 'package:flutter/material.dart';

class CustomTextfield extends StatefulWidget {
  final String? label;
  final bool isPassword;
  final String? errorText;
  final TextEditingController controller;
  final IconData? icon;
  final ValueChanged<String>? onChanged;
  final String? hintText;
  const CustomTextfield({
    super.key,
    this.label,
    this.isPassword = false,
    this.errorText,
    required this.controller,
    this.icon,
    this.onChanged,
    this.hintText
  });

  @override
  State<CustomTextfield> createState() => _CustomTextfieldState();
}

class _CustomTextfieldState extends State<CustomTextfield> {
  bool _obscureText = true;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      obscureText: widget.isPassword ? _obscureText : false,
      onChanged: widget.onChanged,
      style: Theme.of(context).textTheme.bodyLarge,
      decoration: InputDecoration(
<<<<<<< HEAD
        labelText: widget.label?? '',
        hintText: widget.hintText?? '',
=======
        labelText: widget.label,
        hintText: widget.hintText,
>>>>>>> 2f174197c58c69846eacc078fac82c67b39d42c4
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
