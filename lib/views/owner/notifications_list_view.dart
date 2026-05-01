import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme.dart';
import '../../viewmodels/notification_viewmodel.dart';
import '../../models/notification.model.dart';
import 'package:intl/intl.dart';

class NotificationsListView extends StatelessWidget {
  const NotificationsListView({super.key});

  @override
  Widget build(BuildContext context) {
    final notificationVM = context.watch<NotificationViewModel>();

    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        title: const Text('Notifications', style: TextStyle(fontFamily: 'Playfair Display', fontWeight: FontWeight.bold)),
        backgroundColor: AppTheme.white,
        foregroundColor: AppTheme.dark,
        elevation: 0,
        actions: [
          TextButton(
            onPressed: () => notificationVM.clearAll(),
            child: const Text('Clear All', style: TextStyle(color: AppTheme.pink)),
          ),
        ],
      ),
      body: notificationVM.notifications.isEmpty
          ? const Center(child: Text('No notifications yet', style: TextStyle(color: AppTheme.gray)))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: notificationVM.notifications.length,
              itemBuilder: (context, index) {
                final n = notificationVM.notifications[index];
                return GestureDetector(
                  onTap: () => notificationVM.markAsRead(n.id),
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: n.isRead ? AppTheme.white : AppTheme.pink.withOpacity(0.03),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: n.isRead ? AppTheme.grayLight : AppTheme.pink.withOpacity(0.2)),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 42,
                          height: 42,
                          decoration: BoxDecoration(
                            color: n.type == NotificationType.order ? AppTheme.pink.withOpacity(0.1) : AppTheme.grayLight,
                            shape: BoxShape.circle,
                          ),
                          child: Center(
                            child: Text(
                              n.type == NotificationType.order ? '📦' : '🔔',
                              style: const TextStyle(fontSize: 20),
                            ),
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(n.title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                              const SizedBox(height: 4),
                              Text(n.body, style: const TextStyle(color: AppTheme.gray, fontSize: 13)),
                              const SizedBox(height: 8),
                              Text(
                                DateFormat('MMM dd, hh:mm a').format(n.timestamp),
                                style: const TextStyle(color: AppTheme.gray, fontSize: 11),
                              ),
                            ],
                          ),
                        ),
                        if (!n.isRead)
                          Container(
                            width: 8,
                            height: 8,
                            decoration: const BoxDecoration(color: AppTheme.pink, shape: BoxShape.circle),
                          ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
