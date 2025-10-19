import 'package:hive_flutter/hive_flutter.dart';
import '../models/app_notification.dart';

class NotificationRepository {
  final Box _notificationBox;

  NotificationRepository(this._notificationBox);

  /// Get all notifications
  List<AppNotification> getAllNotifications() {
    return _notificationBox.values
        .map((element) => AppNotification.fromJson(
        Map<String, dynamic>.from(element)))
        .toList();
  }
  Stream watchNotifications() {
    return _notificationBox.watch();
  }

  /// Add a notification
  Future<void> addNotification(AppNotification notification) async {
    //print("addNotification called");
    await _notificationBox.put(notification.id, notification.toJson());
    // ✅ Debug here
    //print("Saved into box");
    //print("Box values: ${_notificationBox.values.toList()}");
  }

  /// Get one notification by id
  AppNotification? getById(String id) {
    final data = _notificationBox.get(id);
    if (data == null) return null;
    return AppNotification.fromJson(Map<String, dynamic>.from(data));
  }

  /// Mark as read
  Future<void> markAsRead(String id) async {
    final raw = _notificationBox.get(id);
    if (raw == null) return;
    final data = Map<String, dynamic>.from(raw);
    data['read'] = true;
    await _notificationBox.put(id, data);
  }

  Future<void> markAllAsRead() async {
    for (final key in _notificationBox.keys) {
      final raw = _notificationBox.get(key);
      if (raw == null) continue;
      final data = Map<String, dynamic>.from(raw);
      if (data['read'] == true) continue;
      data['read'] = true;
      await _notificationBox.put(key, data);
    }
  }

  /// Unread count
  int getUnreadCount() {
    return _notificationBox.values
        .map((e) => AppNotification.fromJson(Map<String, dynamic>.from(e)))
        .where((n) => !n.read)
        .length;
  }

  /// Delete notification
  Future<void> deleteNotification(String id) async {
    await _notificationBox.delete(id);
  }

  /// Clear all
  Future<void> clearAll() async => await _notificationBox.clear();
}
