import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:smart_habit_tracker/Habits/controllers/bottom_nav_controller.dart';
import 'package:get/get.dart';
import 'package:smart_habit_tracker/Habits/controllers/habit_controller.dart';
import 'package:smart_habit_tracker/Habits/user_interface/habit_form.dart';
import 'package:smart_habit_tracker/Habits/user_interface/habits_page_old.dart';
import 'package:smart_habit_tracker/Habits/user_interface/habits_page.dart';
import 'package:smart_habit_tracker/Habits/user_interface/home_page.dart';
import 'package:smart_habit_tracker/Habits/user_interface/home_page_old.dart';
import 'package:smart_habit_tracker/Habits/user_interface/profile_page.dart';
import 'package:smart_habit_tracker/Habits/user_interface/progress_page.dart';
import 'package:smart_habit_tracker/Habits/user_interface/habits_list_page.dart';
import 'package:smart_habit_tracker/Habits/widgets/custom_buttom_navbar.dart';
import 'package:smart_habit_tracker/routes/pages_route.dart';
import 'package:smart_habit_tracker/utils/images.dart';
import 'package:uuid/uuid.dart';

import '../models/app_notification.dart';



class Pages extends StatelessWidget {
  Pages({super.key});

  final List<Widget> pages = [
    HomePage(),
    ProgressPage(), // your progress page
    HabitsPage(),
    ProfilePage(),
  ];

  /// Titles for each page
  final List<String> titles = [
    "Home",
    "Progress",
    "Habits",
    "Profile",
  ];

  @override
  Widget build(BuildContext context) {

    final habitCtrl = Get.find<HabitController>();

    final BottomNavController bottomNavController = Get.find<BottomNavController>();



      return Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        appBar: AppBar(
          centerTitle: true,
          title: Obx((){
            final currentIndex = bottomNavController.selectedIndex.value;
            return Text(
              titles[currentIndex], //dynamic title
              style: Theme.of(context).textTheme.titleLarge,
            );},
          ),
          leading: Padding(
            padding: const EdgeInsets.only(left: 10,),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30)
              ),
              child: Image.asset(AppImages.avatar, height: 80, width: 80,),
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
                          color: Theme.of(context).colorScheme.onSecondaryContainer,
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
          offset: const Offset(0, 28), // tweak: 6–12
          child: FloatingActionButton(
            onPressed: (){

              habitCtrl.clearForm();
              Get.toNamed(Routes.habitForm);

              // Create new habit
              //Get.to(() => const HabitForm());

              // Edit existing habit
              //Get.to(() => HabitForm(habitToEdit: existingHabit));
            },
            elevation: 0,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30)
            ),
            child: Icon(Icons.add, size: 30,),
          ),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
        bottomNavigationBar: CustomBottomNavBar(),
      );}


}

