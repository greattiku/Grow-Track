import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smart_habit_tracker/Profile/profile_repo.dart';
import 'package:smart_habit_tracker/routes/pages_route.dart';
import 'package:smart_habit_tracker/utils/colors.dart';
import 'package:smart_habit_tracker/utils/images.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:flutter_svg/flutter_svg.dart';

class OnboardingView extends StatefulWidget {
  const OnboardingView({super.key});

  @override
  State<OnboardingView> createState() => _OnboardingViewState();
}

class _OnboardingViewState extends State<OnboardingView> {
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
    final hasonboarded = Get.find<ProfileRepository>();
     hasonboarded.setOnboarded(true);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
        Color applyOpacity(Color color, double opacity) {
  assert(opacity >= 0 && opacity <= 1);
  // convert to 0-255 alpha to avoid precision loss
  return color.withAlpha((opacity * 255).round());
}
    return Column(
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
                      ),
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
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        fontSize: 14,
                        // fontWeight: FontWeight.bold,
                        color: Theme.of(context).colorScheme.onSurface,
                      ),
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
                  dotColor: applyOpacity(Theme.of(context).colorScheme.onSurface, 0.3),
                  //Theme.of(
                  //   context,
                  // ).colorScheme.onSurface.withOpacity(0.3),
                  activeDotColor: Theme.of(context).colorScheme.primary,
                ),
              ),
              const SizedBox(height: 32),
              Row(
                children: [
                  Expanded(
                    child: TextButton(
                      onPressed: () => Get.toNamed(Routes.signUp),
                      style: TextButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                       // padding: const EdgeInsets.symmetric(vertical: 16),
                      //  maximumSize: Size.fromWidth(10),
                        minimumSize: Size.fromHeight(48),
                        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
                        side: BorderSide(
                          color: Theme.of(context).colorScheme.primary,
                        ),
                      ),
                      child: Text(
                        'Skip',
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: Theme.of(context).colorScheme.primary,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: TextButton(
                        onPressed: () {
                        if (_currentPage == pages.length - 1) {
                          Get.toNamed(Routes.signUp);
                        } else {
                          _pageController.nextPage(
                            duration: const Duration(milliseconds: 400),
                            curve: Curves.easeIn,
                          );
                        }
                      },
                        style: TextButton.styleFrom(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                         // padding: const EdgeInsets.symmetric(vertical: 16),
                          minimumSize: Size.fromHeight(48),
                          backgroundColor: Theme.of(context).colorScheme.primary,
                        ),
                        child: Text(
                           _currentPage == pages.length - 1
                          ? 'Get Started'
                          : 'Next',
                          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            color: AppColors.whiteTextColor,
                          ),
                        ),
                      ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
