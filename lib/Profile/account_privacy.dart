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
          icon: Icon(Icons.arrow_back, color: theme.colorScheme.onSecondary),
        ),
        centerTitle: true,
        title: Text(
          'Privacy Policy',
          style: theme.textTheme.headlineMedium?.copyWith(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: theme.colorScheme.onSecondary,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'At GrowTrack, we respect your privacy and are committed to protecting your personal information. This policy explains how we collect, use, and safeguard your data.',
              style: theme.textTheme.headlineSmall?.copyWith(
                fontSize: 14,
                fontWeight: FontWeight.w400,
                color: theme.colorScheme.onSecondary,
              ),
            ),
            SizedBox(height: 40),
            Text(
              'Information We Collect:',
              style: theme.textTheme.headlineSmall?.copyWith(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: theme.colorScheme.onSecondary,
              ),
            ),

            Text(
              ' We collect only the data necessary to provide our services, such as account details, habits you create, progress records, and reminder settings.',
              style: theme.textTheme.headlineSmall?.copyWith(
                fontSize: 14,
                fontWeight: FontWeight.w400,
                color: theme.colorScheme.onSecondary,
              ),
            ),
            SizedBox(height: 40),

            Text(
              'How We Use Your Data:',
              style: theme.textTheme.headlineSmall?.copyWith(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: theme.colorScheme.onSecondary,
              ),
            ),

            Text(
              ' Your information is used solely to deliver core app features, personalize your experience, and improve app performance. We do not sell, rent, or share your data with third parties.',
              style: theme.textTheme.headlineSmall?.copyWith(
                fontSize: 14,
                fontWeight: FontWeight.w400,
                color: theme.colorScheme.onSecondary,
              ),
            ),
            SizedBox(height: 40),

            Text(
              'Data Security:',
              style: theme.textTheme.headlineSmall?.copyWith(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: theme.colorScheme.onSecondary,
              ),
            ),

            Text(
              ' We apply industry-standard measures to keep your data safe and ensure secure storage.',
              style: theme.textTheme.headlineSmall?.copyWith(
                fontSize: 14,
                fontWeight: FontWeight.w400,
                color: theme.colorScheme.onSecondary,
              ),
            ),

            SizedBox(height: 40),

            Text(
              'Your Control:',
              style: theme.textTheme.headlineSmall?.copyWith(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: theme.colorScheme.onSecondary,
              ),
            ),

            Text(
              ' You can access, update, or delete your information at any time through your account settings.',
              style: theme.textTheme.headlineSmall?.copyWith(
                fontSize: 14,
                fontWeight: FontWeight.w400,
                color: theme.colorScheme.onSecondary,
              ),
            ),

            SizedBox(height: 12),
            Text(
              'For full details, please visit the complete Privacy Policy on our website.',
              style: theme.textTheme.headlineSmall?.copyWith(
                fontSize: 14,
                fontWeight: FontWeight.w400,
                color: theme.colorScheme.onSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
