import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smart_habit_tracker/Widgets/rounded_button.dart';
import 'package:smart_habit_tracker/routes/pages_route.dart';
import 'package:smart_habit_tracker/utils/images.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:flutter_svg/flutter_svg.dart';

class OnboardingScreen extends StatefulWidget {
  OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<Map<String, String>> pages = [
    {
      'images': AppImages.onboardingImage1,
      'title': 'Welcome to GrowTrack',
      'description':
          'Start your journey to self-improvement. Easily create and customize the habits that matter most to you.',
    },

    {
      'images': AppImages.onboardingImage2,
      'title': 'Track Your Progress',
      'description':
          'Stay motivated by tracking your completion streaks and viewing your progress with insightful, easy-to-read charts.',
    },

    {
      'images': AppImages.onboardingImage3,
      'title': 'Smart Reminders',
      'description':
          'Never miss a habit with intelligent notifications tailored to your schedule.',
    },

    {
      'images': AppImages.onboardingImage4,
      'title': 'Make Improvement Rewarding',
      'description':
          'Unlock achievements and earn points for your consistency. Make building habits a fun and rewarding game!',
    },
  ];

  @override
  void initState() {
    super.initState();
    _pageController.addListener(() {
      setState(() {
        _currentPage = _pageController.page?.round() ?? 0;
      });
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: PageView.builder(
              controller: _pageController,
              itemCount: pages.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    children: [
                      const Spacer(flex: 2),
                      SizedBox(
                        width: 250,
                        height: 250,
                        //color: Theme.of(context).colorScheme.secondary,
                        child: Center(
                          child: pages[index]['images'] != null
                              ? SvgPicture.asset(
                                  pages[index]['images']!,
                                  fit: BoxFit.contain,
                                )
                              : Icon(Icons.error),
                          // child: Icon(
                          //   Icons.check_circle_outline,
                          //   size: 100,
                          //   color: Theme.of(context).colorScheme.primary,
                          // ),
                        ),
                        // pages[index]['images'] != null
                        //       ? Image.asset(
                        //           pages[index]['images']!,
                        //           fit: BoxFit.contain,
                        //         )
                        //       : null,
                      ),
                      const Spacer(),
                      Text(
                        pages[index]['title']!,
                        style: Theme.of(context).textTheme.headlineMedium,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        pages[index]['description']!,
                        style: Theme.of(context).textTheme.bodyLarge,
                        textAlign: TextAlign.center,
                      ),
                      const Spacer(),
                    ],
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
            child: Column(
              children: [
                SmoothPageIndicator(
                  controller: _pageController,
                  count: pages.length,
                  effect: ExpandingDotsEffect(
                    dotColor: Theme.of(
                      context,
                    ).colorScheme.onSurface.withOpacity(0.3),
                    activeDotColor: Theme.of(context).colorScheme.primary,
                  ),
                ),
                const SizedBox(height: 32),
                Row(
                  children: [
                    Expanded(
                      child: TextButton(
                        onPressed: () => Get.toNamed(Routes.SIGN_UP),
                        style: TextButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                        ),
                        child: Text(
                          'Skip',
                          style: Theme.of(context).textTheme.bodyLarge
                              ?.copyWith(
                                color: Theme.of(context).colorScheme.onSurface,
                              ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: RoundedButton(
                        text: _currentPage == pages.length - 1
                            ? 'Get Started'
                            : 'Next',
                        onPressed: () {
                          if (_currentPage == pages.length - 1) {
                            Get.toNamed(Routes.SIGN_UP);
                          } else {
                            _pageController.nextPage(
                              duration: const Duration(milliseconds: 400),
                              curve: Curves.easeIn,
                            );
                          }
                        },
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
