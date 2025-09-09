import 'package:flutter/material.dart';
import 'package:smart_habit_tracker/Authentication/sign_in.dart';

class SignInScreen extends StatelessWidget {
  const SignInScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(body: SingleChildScrollView(child: SignInPage())),
    );
  }
}
