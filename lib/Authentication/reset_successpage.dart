// lib/screens/auth/reset_success_page.dart (or wherever your auth pages are)
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:smart_habit_tracker/routes/pages_route.dart';
import 'package:smart_habit_tracker/utils/images.dart';
import 'package:smart_habit_tracker/widgets/rounded_button.dart'; // Assuming you have this for consistency

class ResetSuccessPage extends StatelessWidget {
  const ResetSuccessPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // The thumbs-up icon
            Padding(
              padding: const EdgeInsets.only(top: 200),
              child: SvgPicture.asset(AppImages.handsSure),
            ),
            const SizedBox(height: 32),
            Text(
              'You\'re All Set!',
              style: Theme.of(
                context,
              ).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            Text(
              'Your password has been successfully updated',
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: Theme.of(context).colorScheme.onSurface,
              ),
              textAlign: TextAlign.center,
            ),
            Padding(
              padding: const EdgeInsets.only(top: 180),
              child: RoundedButton(
                text: 'Go to Homepage',
                onPressed: () {
                  Get.offAllNamed(
                    Routes.home,
                  ); // Navigate to your main app home page
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
