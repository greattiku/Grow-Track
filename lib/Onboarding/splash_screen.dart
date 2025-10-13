import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:smart_habit_tracker/Authentication/token_storage.dart';
import 'package:smart_habit_tracker/Authentication/user_model.dart';
import 'package:smart_habit_tracker/Profile/profile_repo.dart';
import 'package:smart_habit_tracker/routes/pages_route.dart';
import 'package:smart_habit_tracker/utils/colors.dart';
import 'package:smart_habit_tracker/utils/images.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _animationController;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..forward();

    _decideRoute();
  }


   Future<void> _decideRoute() async {
    final profileRepo = Get.find<ProfileRepository>();
    final token = await TokenStorage.getToken();

    if (token == null) {
      // Not logged in
      if (profileRepo.hasOnboarded) {
        Get.offAllNamed(Routes.signIn); // Already onboarded → SignIn
        print('has onboarded ${profileRepo.hasOnboarded}===========true');
      } else {
        Get.offAllNamed(Routes.onboarding); // First time → Onboarding
         print('has onboarded ${profileRepo.hasOnboarded}===========false');
      }
    } else {
      // Logged in (token exists)
      Get.offAllNamed(Routes.pages); // Go to main app
    }
   // Get.toNamed(Routes.home);
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: Center(
        child: ScaleTransition(
          scale: Tween<double>(begin: 0.0, end: 1.0).animate(
            CurvedAnimation(parent: _animationController, curve: Curves.linear),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SvgPicture.asset(AppImages.logo),
              Text(
                'GrowTrack',
                style: GoogleFonts.inter(
                  fontWeight: FontWeight.w700,
                  fontSize: 48,
                  color: AppColors.whiteTextColor,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

