import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AccountAboutus extends StatelessWidget {
  const AccountAboutus({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Get.back();
          },
          icon: Icon(Icons.arrow_back),
        ),
        centerTitle: true,
        title: Text(
          'About Us',
          style: theme.textTheme.headlineMedium?.copyWith(
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      body: Column(
        children: [
          Text(
            'At GrowTrack, we believe that small, consistent steps create the biggest transformations. \n Our mission is simple: to help you build better habits \nand live a more focused, motivated, and balanced life',
            style: theme.textTheme.headlineSmall?.copyWith(
              fontSize: 14,
              fontWeight: FontWeight.w400,
            ),
          ),
          SizedBox(height: 10),
          Text(
            'We designed this app to be your daily companion — \nreminding you at the right time, celebrating your progress, \nand keeping you motivated through streaks, \nbadges, and rewards. Whether you’re building \nhealthier routines, learning new skills, or simply \nstaying consistent, we’ve got your back..',
           style: theme.textTheme.headlineSmall?.copyWith(
              fontSize: 14,
              fontWeight: FontWeight.w400,
            ),
          ),
          SizedBox(height: 10),
          Text(
            'Our team is passionate about blending science, \ndesign, and motivation to make habit tracking \neffortless and enjoyable. Every feature — from smart \nreminders to streak charts — is crafted to empower \nyou to stick with your goals and see real results.',
          style: theme.textTheme.headlineSmall?.copyWith(
              fontSize: 14,
              fontWeight: FontWeight.w400,
            ),
          ),
          SizedBox(height: 10),
          Text(
            'Because at the end of the day, it’s not just about \ntracking habits. \nIt’s about creating a lifestyle you love, one day at a time.',
           style: theme.textTheme.headlineSmall?.copyWith(
              fontSize: 14,
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }
}
