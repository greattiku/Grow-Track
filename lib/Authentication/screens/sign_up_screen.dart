import 'package:flutter/material.dart';
import 'package:smart_habit_tracker/Authentication/sign_up.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        body: SignUpPage(),
      ),
    );
  }
}
