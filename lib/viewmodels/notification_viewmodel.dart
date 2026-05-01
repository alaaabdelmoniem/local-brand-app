import 'package:flutter/material.dart';
import '../models/notification.model.dart';

class NotificationViewModel extends ChangeNotifier {
  final List<AppNotification> _notifications = [
    AppNotification(
      id: '1',
      title: 'New Order Received! 📦',
      body: 'You have a new order (#ORD-1042) from Sara Ahmed.',
      timestamp: DateTime.now().subtract(const Duration(minutes: 5)),
      type: NotificationType.order,
    ),
    AppNotification(
      id: '2',
      title: 'Payment Confirmed',
      body: 'Payment for order #ORD-1041 has been settled.',
      timestamp: DateTime.now().subtract(const Duration(hours: 2)),
      type: NotificationType.order,
    ),
  ];

  List<AppNotification> get notifications => _notifications;
  int get unreadCount => _notifications.where((n) => !n.isRead).length;

  void markAsRead(String id) {
    final index = _notifications.indexWhere((n) => n.id == id);
    if (index != -1) {
      _notifications[index].isRead = true;
      notifyListeners();
    }
  }

  void addNotification(AppNotification notification) {
    _notifications.insert(0, notification);
    notifyListeners();
  }

  void clearAll() {
    _notifications.clear();
    notifyListeners();
  }
}
