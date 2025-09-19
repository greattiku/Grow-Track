import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AccountPrivacy extends StatelessWidget {
  const AccountPrivacy({super.key});

  @override
  Widget build(BuildContext context) {
       final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Get.back();
          },
          icon: Icon(Icons.arrow_back),
        ),
        centerTitle: true,
        title: Text(
          'Privacy Policy',
          style: theme.textTheme.headlineMedium?.copyWith(
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}