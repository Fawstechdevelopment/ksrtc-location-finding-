// screens/notifications_screen.dart
import 'package:flutter/material.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications & Alerts'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          NotificationCard(
            title: 'Route Change Alert',
            message: 'Route 123 via MG Road diverted due to construction',
            time: '10 min ago',
            type: 'alert',
          ),
          NotificationCard(
            title: 'Bus Delay',
            message: 'Bus KL-15-1234 delayed by 15 minutes due to traffic',
            time: '1 hour ago',
            type: 'delay',
          ),
          NotificationCard(
            title: 'Service Update',
            message: 'New buses added on Kochi-Trivandrum route',
            time: '2 hours ago',
            type: 'info',
          ),
        ],
      ),
    );
  }
}

class NotificationCard extends StatelessWidget {
  final String title;
  final String message;
  final String time;
  final String type;

  const NotificationCard({
    super.key,
    required this.title,
    required this.message,
    required this.time,
    required this.type,
  });

  Color getColor() {
    switch (type) {
      case 'alert':
        return Colors.orange;
      case 'delay':
        return Colors.red;
      case 'info':
        return Colors.blue;
      default:
        return Colors.grey;
    }
  }

  IconData getIcon() {
    switch (type) {
      case 'alert':
        return Icons.warning;
      case 'delay':
        return Icons.schedule;
      case 'info':
        return Icons.info;
      default:
        return Icons.notifications;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: getColor().withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(getIcon(), color: getColor(), size: 20),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(message),
                  const SizedBox(height: 8),
                  Text(
                    time,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}