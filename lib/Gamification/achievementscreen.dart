// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:smart_habit_tracker/Gamification/achievement.dart';
// import 'package:smart_habit_tracker/Gamification/game_controller.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:smart_habit_tracker/utils/app_constant.dart';

// class AchievementsScreen extends StatelessWidget {
//   AchievementsScreen({super.key});

//   final GameController controller = Get.find<GameController>();
//git pull origin gamification --allow-unrelated-histories 
//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);
//     return Scaffold(
//       body: Column(
//         crossAxisAlignment: CrossAxisAlignment.stretch,
//         children: [
//           Row(children: [
//             IconButton(onPressed: (){
//               Get.back();
//             }, icon: Icon(Icons.arrow_back)),
//             Text(
//                   "Achievement",
//                   style: theme.textTheme.bodyMedium?.copyWith(
//                     color: theme.colorScheme.onPrimary,
//                   ),
//                 ),
//           ],),
//           // --- Current Achievement Card ---
       

//                Container(
//                 width: 100,
//                 height: 100,
//                 margin: const EdgeInsets.all(16),
//                 padding: const EdgeInsets.all(20),
//                 decoration: BoxDecoration(
//                   color: theme.colorScheme.primary,
//                   borderRadius: BorderRadius.circular(16),
//                 ),
//                 alignment: Alignment.center,
//                 child: Text(
//                   "No achievement yet",
//                   style: theme.textTheme.bodyMedium?.copyWith(
//                     color: theme.colorScheme.onPrimary,
//                   ),
//                 ),
//           ),
        

//             //  Container(
//             //   margin: const EdgeInsets.all(16),
//             //   padding: const EdgeInsets.all(20),
//             //   decoration: BoxDecoration(
//             //     color: theme.colorScheme.primary,
//             //     borderRadius: BorderRadius.circular(16),
//             //   ),
//             //   child: Column(
//             //     children: [
//             //       if (imagePath != null && imagePath.endsWith(".svg"))
//             //         SvgPicture.asset(imagePath, height: 80)
//             //       else
//             //         Container(
//             //           height: 80,
//             //           width: 80,
//             //           decoration: BoxDecoration(
//             //             color: theme.colorScheme.primary,
//             //             borderRadius: BorderRadius.circular(40),
//             //           ),
//             //           child: Icon(Icons.star, color: theme.colorScheme.onPrimary, size: 40),
//             //         ),
//             //       const SizedBox(height: 12),
//             //       Text(
//             //         title,
//             //         style: theme.textTheme.titleLarge?.copyWith(
//             //           color: theme.colorScheme.onSurface,
//             //         ),
//             //       ),
//             //       const SizedBox(height: 4),
//             //       Text(
//             //         desc,
//             //         style: theme.textTheme.bodySmall?.copyWith(
//             //           color: theme.colorScheme.onSurface.withOpacity(0.6),
//             //         ),
//             //         textAlign: TextAlign.center,
//             //       ),
//             //     ],
//             //   ),
//             // );
         

//           // --- Tabs for Badges & Milestones ---
//           Expanded(
//             child: DefaultTabController(
//               length: 2,
//               child: Column(
//                 children: [
//                   TabBar(
//                     labelColor: theme.colorScheme.primary,
//                     unselectedLabelColor: theme.colorScheme.onSurface.withOpacity(0.6),
//                     indicatorColor: theme.colorScheme.primary,
//                     tabs: const [
//                       Tab(text: "Badges"),
//                       Tab(text: "Milestones"),
//                     ],
//                   ),
//                   Expanded(
//                     child: TabBarView(
//                       children: [
//                         // Grid of Badges
//                         Obx(() {
                          
//                           return GridView.builder(
//                             padding: const EdgeInsets.all(16),
//                             gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//                               crossAxisCount: 3,
//                               mainAxisSpacing: 12,
//                               crossAxisSpacing: 12,
//                               childAspectRatio: 0.8,
//                             ),
//                             itemCount: AppConstants.initialBadges,
//                             itemBuilder: (_, i) {
//                               final b = badges[i];
//                               return AchievementCard(
//                                 title: b.title ?? "",
//                                 description: b.description ?? "",
//                                 iconPath: b.iconPath,
//                                 unlocked: b.unlockedAt,
//                                 requirement: ,
//                               );
//                             },
//                           );
//                         }),

//                         // Grid of Milestones
//                         Obx(() {
//                           final milestones = controller.milestones;
//                           if (milestones.isEmpty) {
//                             return Container(
//                               alignment: Alignment.center,
//                               child: Text(
//                                 "No achievement yet",
//                                 style: theme.textTheme.bodyMedium?.copyWith(
//                                   color: theme.colorScheme.onSurface.withOpacity(0.6),
//                                 ),
//                               ),
//                             );
//                           }
//                           return GridView.builder(
//                             padding: const EdgeInsets.all(16),
//                             gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//                               crossAxisCount: 3,
//                               mainAxisSpacing: 12,
//                               crossAxisSpacing: 12,
//                               childAspectRatio: 0.8,
//                             ),
//                             itemCount: milestones.length,
//                             itemBuilder: (_, i) {
//                               final m = milestones[i];
//                               return _AchievementCard(
//                                 title: m.title ?? "",
//                                 description: m.description ?? "",
//                                 iconPath: m.iconPath,
//                                 unlocked: m.unlockedAt,
//                               );
//                             },
//                           );
//                         }),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }






// // class AchievementsScreen extends StatelessWidget {
// //   AchievementsScreen({super.key});

// //   final GameController controller = Get.find<GameController>();

// //   @override
// //   Widget build(BuildContext context) {
// //     final theme = Theme.of(context);
// //     return Scaffold(
// //       body: Column(
// //         crossAxisAlignment: CrossAxisAlignment.stretch,
// //         children: [
// //           // --- Current Achievement Card ---
// //           Obx(() {
// //             final currentBadge = controller.currentBadge;
// //             final currentMilestone = controller.currentMilestone;

// //             if (currentBadge == null && currentMilestone == null) {
// //               return Container(
// //                 margin: const EdgeInsets.all(16),
// //                 padding: const EdgeInsets.all(20),
// //                 decoration: BoxDecoration(
// //                   color: theme.colorScheme.primary,
// //                   borderRadius: BorderRadius.circular(16),
// //                 ),
// //                 alignment: Alignment.center,
// //                 child: Text(
// //                   "No achievement yet",
// //                   style: theme.textTheme.bodyMedium?.copyWith(
// //                     color: theme.colorScheme.onPrimary,
// //                   ),
// //                 ),
// //               );
// //             }

// //             final imagePath = currentBadge?.iconPath ?? currentMilestone?.iconPath;
// //             final title = currentBadge?.title ?? currentMilestone?.title ?? "";
// //             final desc = currentBadge?.description ?? currentMilestone?.description ?? "";

// //             return Container(
// //               margin: const EdgeInsets.all(16),
// //               padding: const EdgeInsets.all(20),
// //               decoration: BoxDecoration(
// //                 color: theme.colorScheme.primary,
// //                 borderRadius: BorderRadius.circular(16),
// //               ),
// //               child: Column(
// //                 children: [
// //                   if (imagePath != null && imagePath.endsWith(".svg"))
// //                     SvgPicture.asset(imagePath, height: 80)
// //                   else
// //                     Container(
// //                       height: 80,
// //                       width: 80,
// //                       decoration: BoxDecoration(
// //                         color: theme.colorScheme.primary,
// //                         borderRadius: BorderRadius.circular(40),
// //                       ),
// //                       child: Icon(Icons.star, color: theme.colorScheme.onPrimary, size: 40),
// //                     ),
// //                   const SizedBox(height: 12),
// //                   Text(
// //                     title,
// //                     style: theme.textTheme.titleLarge?.copyWith(
// //                       color: theme.colorScheme.onSurface,
// //                     ),
// //                   ),
// //                   const SizedBox(height: 4),
// //                   Text(
// //                     desc,
// //                     style: theme.textTheme.bodySmall?.copyWith(
// //                       color: theme.colorScheme.onSurface.withOpacity(0.6),
// //                     ),
// //                     textAlign: TextAlign.center,
// //                   ),
// //                 ],
// //               ),
// //             );
// //           }),

// //           // --- Tabs for Badges & Milestones ---
// //           Expanded(
// //             child: DefaultTabController(
// //               length: 2,
// //               child: Column(
// //                 children: [
// //                   TabBar(
// //                     labelColor: theme.colorScheme.primary,
// //                     unselectedLabelColor: theme.colorScheme.onSurface.withOpacity(0.6),
// //                     indicatorColor: theme.colorScheme.primary,
// //                     tabs: const [
// //                       Tab(text: "Badges"),
// //                       Tab(text: "Milestones"),
// //                     ],
// //                   ),
// //                   Expanded(
// //                     child: TabBarView(
// //                       children: [
// //                         // Grid of Badges
// //                         Obx(() {
// //                           final badges = controller.badges;
// //                           if (badges.isEmpty) {
// //                             return Container(
// //                               alignment: Alignment.center,
// //                               child: Text(
// //                                 "No achievement yet",
// //                                 style: theme.textTheme.bodyMedium?.copyWith(
// //                                   color: theme.colorScheme.onSurface.withOpacity(0.6),
// //                                 ),
// //                               ),
// //                             );
// //                           }
// //                           return GridView.builder(
// //                             padding: const EdgeInsets.all(16),
// //                             gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
// //                               crossAxisCount: 3,
// //                               mainAxisSpacing: 12,
// //                               crossAxisSpacing: 12,
// //                               childAspectRatio: 0.8,
// //                             ),
// //                             itemCount: badges.length,
// //                             itemBuilder: (_, i) {
// //                               final b = badges[i];
// //                               return _AchievementCard(
// //                                 title: b.title ?? "",
// //                                 description: b.description ?? "",
// //                                 iconPath: b.iconPath,
// //                                 unlocked: b.unlockedAt,
// //                               );
// //                             },
// //                           );
// //                         }),

// //                         // Grid of Milestones
// //                         Obx(() {
// //                           final milestones = controller.milestones;
// //                           if (milestones.isEmpty) {
// //                             return Container(
// //                               alignment: Alignment.center,
// //                               child: Text(
// //                                 "No achievement yet",
// //                                 style: theme.textTheme.bodyMedium?.copyWith(
// //                                   color: theme.colorScheme.onSurface.withOpacity(0.6),
// //                                 ),
// //                               ),
// //                             );
// //                           }
// //                           return GridView.builder(
// //                             padding: const EdgeInsets.all(16),
// //                             gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
// //                               crossAxisCount: 3,
// //                               mainAxisSpacing: 12,
// //                               crossAxisSpacing: 12,
// //                               childAspectRatio: 0.8,
// //                             ),
// //                             itemCount: milestones.length,
// //                             itemBuilder: (_, i) {
// //                               final m = milestones[i];
// //                               return _AchievementCard(
// //                                 title: m.title ?? "",
// //                                 description: m.description ?? "",
// //                                 iconPath: m.iconPath,
// //                                 unlocked: m.unlockedAt,
// //                               );
// //                             },
// //                           );
// //                         }),
// //                       ],
// //                     ),
// //                   ),
// //                 ],
// //               ),
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }
