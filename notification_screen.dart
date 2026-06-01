import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final notificationsBox = Hive.box('notifications');

    String currentUserEmail = Hive.box(
      'users',
    ).get('currentUser', defaultValue: '');

    return Scaffold(
      backgroundColor: Colors.black,

      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,

        title: const Text(
          "Notifications",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),

        iconTheme: const IconThemeData(color: Colors.amber),
      ),

      body: ValueListenableBuilder(
        valueListenable: notificationsBox.listenable(),

        builder: (context, box, child) {
          List notifications = box.get(currentUserEmail, defaultValue: []);

          if (notifications.isEmpty) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,

                children: [
                  Icon(
                    Icons.notifications_off,
                    color: Colors.white30,
                    size: 70,
                  ),

                  SizedBox(height: 15),

                  Text(
                    "No Notifications Yet",
                    style: TextStyle(
                      color: Colors.white54,
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),

            itemCount: notifications.length,

            itemBuilder: (context, index) {
              final notification = notifications[index];

              return Container(
                margin: const EdgeInsets.only(bottom: 15),

                padding: const EdgeInsets.all(16),

                decoration: BoxDecoration(
                  color: const Color(0xFF151515),

                  borderRadius: BorderRadius.circular(22),

                  border: Border.all(color: Colors.white10),
                ),

                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    Container(
                      height: 60,
                      width: 60,

                      decoration: BoxDecoration(
                        color: Colors.amber.withValues(alpha: 0.15),

                        borderRadius: BorderRadius.circular(16),
                      ),

                      child: const Icon(
                        Icons.notifications_active,
                        color: Colors.amber,
                        size: 30,
                      ),
                    ),

                    const SizedBox(width: 15),

                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,

                        children: [
                          Text(
                            notification["title"] ?? "Notification",

                            style: const TextStyle(
                              color: Colors.white,

                              fontSize: 18,

                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 6),

                          Text(
                            notification["message"] ?? "",

                            style: const TextStyle(
                              color: Colors.white70,

                              fontSize: 15,
                            ),
                          ),

                          const SizedBox(height: 8),

                          Text(
                            notification["time"] ?? "",

                            style: const TextStyle(
                              color: Colors.white38,

                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
