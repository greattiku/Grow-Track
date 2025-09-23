import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smart_habit_tracker/Habits/controllers/habit_controller.dart';


class NotificationPage extends StatelessWidget {
  const NotificationPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<HabitController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Notifications"),
        actions: [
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
      body: Obx(() {
        final items = controller.notifications;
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
      }),
    );
  }
}
