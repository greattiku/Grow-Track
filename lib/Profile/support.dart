import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smart_habit_tracker/utils/colors.dart';

class AccountSupport extends StatelessWidget {
  const AccountSupport({super.key});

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
          icon: Icon(Icons.arrow_back, color: theme.colorScheme.onSecondary,),
        ),
        centerTitle: true,
        title: Text(
          'Support',
          style: theme.textTheme.headlineMedium?.copyWith(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: theme.colorScheme.onSecondary,
          ),
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Column(
              children: [
                Icon(
                  Icons.support_agent,
                  color: AppColors.SecondryTextDark,
                  size: 100,
                ),
                Text('Need help? We’ve got you covered.',style: theme.textTheme.headlineMedium?.copyWith(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: theme.colorScheme.onSecondary,
          ),),
          SizedBox(height: 3,),
          Text('Contact us at smart_habit_tracker@outlook.com',style: theme.textTheme.bodyMedium?.copyWith(
            fontSize: 12,
            fontWeight: FontWeight.w400,
            color: theme.colorScheme.onSecondary,
          ),)
              ],
            ),
          ],
        ),
      ),
    );
  }
}
