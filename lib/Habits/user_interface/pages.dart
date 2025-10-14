import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:smart_habit_tracker/Authentication/auth_controller.dart';
import 'package:smart_habit_tracker/Habits/controllers/bottom_nav_controller.dart';
import 'package:get/get.dart';
import 'package:smart_habit_tracker/Habits/controllers/habit_controller.dart';
import 'package:smart_habit_tracker/Habits/user_interface/habits_page.dart';
import 'package:smart_habit_tracker/Habits/user_interface/home_page.dart';
import 'package:smart_habit_tracker/Habits/user_interface/progress_page.dart';
import 'package:smart_habit_tracker/Habits/user_interface/habits_list_page.dart';
import 'package:smart_habit_tracker/Habits/widgets/custom_buttom_navbar.dart';
import 'package:smart_habit_tracker/Profile/profile%20controller.dart';
import 'package:smart_habit_tracker/routes/pages_route.dart';
import 'package:smart_habit_tracker/Profile/account_profile.dart';
import 'package:smart_habit_tracker/utils/helper_utility.dart';

import '../../controllers/theme_controller.dart';

class Pages extends StatelessWidget {
  Pages({super.key});

  final List<Widget> pages = [
    HomePage(),
    ProgressPage(), // your progress page
    HabitsPage(),
    AccountScreen(),
  ];

  /// Titles for each page
  final List<String> titles = [
    "",
    "Progress",
    "Habits",
    "Profile",
  ];

  @override
  Widget build(BuildContext context) {
    final themeController = Get.find<ThemeController>();
    final isDarkMode = themeController.isDarkMode.value;

    final habitCtrl = Get.find<HabitController>();

    final BottomNavController bottomNavController =
        Get.find<BottomNavController>();

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        centerTitle: true,
        title: Obx(() {
          final currentIndex = bottomNavController.selectedIndex.value;
          return Text(
            titles[currentIndex], //dynamic title
            style: Theme.of(context).textTheme.titleLarge,
          );
        }),
        leading:
            // Padding(
            //   padding: const EdgeInsets.only(left: 10,),
            //   child: Container(
            //     decoration: BoxDecoration(
            //       borderRadius: BorderRadius.circular(30)
            //     ),
            //     child:
            //     GestureDetector(
            //       onTap: (){
            //         Get.toNamed(Routes.profileDetails);
            //       },
            //       child: Image.asset(AppImages.avatar, height: 80, width: 80,)),
            //   ),
            // ),
            Padding(
              padding: const EdgeInsets.only(left: 10),
              child: GestureDetector(
                onTap: () {
                  Get.toNamed(Routes.profileDetails);
                },
                child: Obx(() {
                  final authController = Get.find<AuthController>();
                  final profileController = Get.find<ProfileController>();
                  final file = profileController.profileImage.value;

                  if (file != null) {
                    // ✅ Show selected profile image
                    return CircleAvatar(
                      radius: 24,
                      backgroundImage: FileImage(file),
                    );
                  } else {
                    //  No image? Show initials
                    final user = authController.userDetails.value;
                    final initials = getInitials(user?.fullName ?? "");

                    return CircleAvatar(
                      radius: 24,
                      backgroundColor: Theme.of(context).colorScheme.primary,
                      child: Text(
                        initials,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    );
                  }
                }),
              ),
            ),
            actions: [
              Obx(() {
                final habitCtrl = Get.find<HabitController>();
                final unread = habitCtrl.unreadCount.value;
                return Stack(
                  children: [
                    GestureDetector(
                      onTap: () {
                        habitCtrl.markAllAsRead();
                        Get.toNamed(Routes.notificationsPage);
                      },
                      child: Padding(
                        padding: const EdgeInsets.only(right: 25),
                        child: Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(30),
                            color: isDarkMode? Color(0xFF303236): Color(0xFFEBF3FE),
                          ),
                          child: Icon(Icons.notifications, color: Color(0xFF6888E5)),
                        ),
                      ),
                    ),
                    if (unread > 0)
                      Positioned(
                        right: 20,
                        top: 6,
                        child: CircleAvatar(
                          radius: 8,
                          backgroundColor: Colors.red,
                          child: Text(
                            unread.toString(),
                            style: const TextStyle(color: Colors.white, fontSize: 10),
                          ),
                        ),
                      ),
                  ],
                );
              }),
          ],
          ),
          body: Obx(
              () => IndexedStack(
            index: bottomNavController.selectedIndex.value,
            children: pages,
          ),
        ),
        floatingActionButton: Transform.translate(
        offset: const Offset(0, 18), // tweak: 6–12
        child: Padding(
          padding: const EdgeInsets.only(top: 40),
          child: FloatingActionButton(
            onPressed: () {
              habitCtrl.clearForm();
              Get.toNamed(Routes.habitForm);
              // Create new habit
              //Get.to(() => const HabitForm());
          
              // Edit existing habit
              //Get.to(() => HabitForm(habitToEdit: existingHabit));
            },
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30),
            ),
            child: Icon(Icons.add, size: 30),
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: CustomBottomNavBar(),
    );
        

      
  }
}





//ValueListenableBuilder(
//   valueListenable: Hive.box('notificationBox').listenable(),
//   builder: (context, Box box, _) {
//     Future.microtask(() => habitCtrl.loadNotifications());
//     return Obx(() {
//       final habitCtrl = Get.find<HabitController>();
//       final unread = habitCtrl.unreadCount.value;
//       return Stack(
//         children: [
//           GestureDetector(
//             onTap: () {
//               habitCtrl.markAllAsRead();
//               Get.toNamed(Routes.notificationsPage);
//             },
//             child: Padding(
//               padding: const EdgeInsets.only(right: 25),
//               child: Container(
//                 padding: const EdgeInsets.all(10),
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(30),
//                   color: Theme.of(context).colorScheme.onSecondaryContainer,
//                 ),
//                 child: Icon(Icons.notifications, color: Color(0xFF6888E5)),
//               ),
//             ),
//           ),
//           if (unread > 0)
//             Positioned(
//               right: 20,
//               top: 6,
//               child: CircleAvatar(
//                 radius: 8,
//                 backgroundColor: Colors.red,
//                 child: Text(
//                   unread.toString(),
//                   style: const TextStyle(color: Colors.white, fontSize: 10),
//                 ),
//               ),
//             ),
//         ],
//       );
//     });
//   }
// ),
