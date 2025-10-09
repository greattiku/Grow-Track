import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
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
   final user = User;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: Duration(seconds: 3),
    );
    _animationController.forward();
    // Future.delayed(Duration(second
//     Future.delayed(Duration(seconds: 3), (){//Duration.zero
// final profileRepo = Get.find<ProfileRepository>();
//     if (!profileRepo.isLoggedIn) {
//       // No account yet → go signup
//       Get.offAllNamed(Routes.signUp);
//     } else {
//       // User exists → check if onboarded
//       if (profileRepo.hasOnboarded) {
//         Get.offAllNamed(Routes.pages);
//       } else {
//         Get.offAllNamed(Routes.habitPreselection);
//         }
//   }}); // splash delay
  Future.delayed(Duration(seconds: 4), () {
  final profileRepo = Get.find<ProfileRepository>();
  print("DEBUG: isLoggedIn = ${profileRepo.isLoggedIn}, hasOnboarded = ${profileRepo.hasOnboarded}");

  if (!profileRepo.isLoggedIn) {
    Get.offAllNamed(Routes.signUp);
  } else {
    if (profileRepo.hasOnboarded) {
      Get.offAllNamed(Routes.pages);
    } else {
      Get.offAllNamed(Routes.habitPreselection);
    }
  }
});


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
