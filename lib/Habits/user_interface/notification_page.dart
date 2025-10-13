import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:smart_habit_tracker/Habits/controllers/habit_controller.dart';

import '../models/app_notification.dart';
import 'package:uuid/uuid.dart';


class NotificationPage extends StatelessWidget {
  const NotificationPage({super.key});

  // Future<void> addTestNotification() async {
  //   final box = Hive.box('notificationBox');
  //
  //   final id = const Uuid().v4();
  //   final testNotification = AppNotification(
  //     id: id,
  //     title: "Test Notification",
  //     body: "This is a simulated notification.",
  //     timestamp: DateTime.now(),
  //     read: false,
  //   );
  //
  //   await box.put(id, testNotification.toJson());
  // }

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<HabitController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Notifications"),
        actions: [
          // IconButton(
          //   icon: const Icon(Icons.refresh),
          //   onPressed: () => controller.refreshNotifications(),
          // ),
          Obx(() {
            if (controller.notifications.isEmpty) return const SizedBox();
            return IconButton(
              icon: const Icon(Icons.delete_sweep),
              tooltip: "Clear all",
              onPressed: () => controller.clearAll(),
            );
          }),
        ],
      ),
      body: ValueListenableBuilder(
          valueListenable: Hive.box('notificationBox').listenable(),
          builder: (context, Box box, _) {
            // Trigger reload whenever box changes
            Future.microtask(() => controller.loadNotifications());
            return Obx(() {
              final items = controller.notifications;
              debugPrint('🔍 Rendering ${items.length} notifications from box with ${box.length} items');
              if (items.isEmpty) {
                return const Center(child: Text("No notifications yet"));
              }
              return ListView.builder(
                itemCount: items.length,
                itemBuilder: (context, index) {
                  final n = items[index];
                  return Dismissible(
                    key: Key(n.id),
                    direction: DismissDirection.endToStart,
                    background: Container(
                      color: Colors.red,
                      alignment: Alignment.centerRight,
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: const Icon(Icons.delete, color: Colors.white),
                    ),
                    onDismissed: (_) => controller.deleteNotification(n.id),
                    child: ListTile(
                      leading: Icon(
                        n.read ? Icons.notifications : Icons.notifications_active,
                        color: n.read ? Colors.grey : Colors.red,
                      ),
                      title: Text(n.title),
                      subtitle: Text(n.body),
                      trailing: Text(
                        n.timestamp.toLocal().toString().split('.')[0],
                        style: const TextStyle(fontSize: 12),
                      ),
                      onTap: () => controller.markAsRead(n),
                    ),
                  );
                },
              );
            });
          }
      ),
      // floatingActionButton: FloatingActionButton(
      //   onPressed: addTestNotification, // 👈 adds fake notification
      //   child: const Icon(Icons.add),
      // ),
    );
  }
}


// ValueListenableBuilder(
//   valueListenable: Hive.box('notificationBox').listenable(),
//   builder: (context, Box box, _) {
//     // Trigger reload whenever box changes
//     Future.microtask(() => controller.loadNotifications());
//     return Obx(() {
//       final items = controller.notifications;
//       debugPrint('🔍 Rendering ${items.length} notifications from box with ${box.length} items');
//       if (items.isEmpty) {
//         return const Center(child: Text("No notifications yet"));
//       }
//       return ListView.builder(
//         itemCount: items.length,
//         itemBuilder: (context, index) {
//           final n = items[index];
//           return Dismissible(
//             key: Key(n.id),
//             direction: DismissDirection.endToStart,
//             background: Container(
//               color: Colors.red,
//               alignment: Alignment.centerRight,
//               padding: const EdgeInsets.symmetric(horizontal: 20),
//               child: const Icon(Icons.delete, color: Colors.white),
//             ),
//             onDismissed: (_) => controller.deleteNotification(n.id),
//             child: ListTile(
//               leading: Icon(
//                 n.read ? Icons.notifications : Icons.notifications_active,
//                 color: n.read ? Colors.grey : Colors.red,
//               ),
//               title: Text(n.title),
//               subtitle: Text(n.body),
//               trailing: Text(
//                 n.timestamp.toLocal().toString().split('.')[0],
//                 style: const TextStyle(fontSize: 12),
//               ),
//               onTap: () => controller.markAsRead(n),
//             ),
//           );
//         },
//       );
//     });
//   }
// ),




