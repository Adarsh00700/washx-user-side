import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

class MessageScreen extends StatelessWidget {
  final String bookingId;

  const MessageScreen({super.key, required this.bookingId});

  @override
  Widget build(BuildContext context) {
    final messagesBox = Hive.box('messages');

    return Scaffold(
      backgroundColor: Colors.black,

      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,

        title: const Text(
          "Service Updates",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),

        iconTheme: const IconThemeData(color: Colors.amber),
      ),

      body: ValueListenableBuilder(
        valueListenable: messagesBox.listenable(),

        builder: (context, box, child) {
          List messages = box.get(bookingId, defaultValue: []);

          if (messages.isEmpty) {
            return const Center(
              child: Text(
                "No Updates Yet",
                style: TextStyle(color: Colors.white54, fontSize: 18),
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: messages.length,

            itemBuilder: (context, index) {
              final message = messages[index];

              return Container(
                margin: const EdgeInsets.only(bottom: 15),

                padding: const EdgeInsets.all(16),

                decoration: BoxDecoration(
                  color: const Color(0xFF111111),
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: Colors.white10),
                ),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    Row(
                      children: [
                        const CircleAvatar(
                          backgroundColor: Colors.amber,

                          child: Icon(Icons.support_agent, color: Colors.black),
                        ),

                        const SizedBox(width: 10),

                        const Text(
                          "Wash Center",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),

                        const Spacer(),

                        Text(
                          message["time"] ?? "",
                          style: const TextStyle(
                            color: Colors.white54,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 12),

                    Text(
                      message["message"] ?? "",
                      style: const TextStyle(color: Colors.white, fontSize: 16),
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
