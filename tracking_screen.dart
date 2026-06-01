import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'message_screen.dart';
import 'rating_screen.dart';

class TrackingScreen extends StatelessWidget {
  final String bookingId;

  const TrackingScreen({super.key, required this.bookingId});

  @override
  Widget build(BuildContext context) {
    final bookingsBox = Hive.box('bookings');

    String currentUserEmail = Hive.box(
      'users',
    ).get('currentUser', defaultValue: '');

    return Scaffold(
      backgroundColor: Colors.black,

      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,

        title: const Text(
          "Track Service",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),

      body: ValueListenableBuilder(
        valueListenable: bookingsBox.listenable(),

        builder: (context, box, child) {
          List bookings = box.get(currentUserEmail, defaultValue: []);

          Map<String, dynamic>? booking;

          for (var item in bookings) {
            if (item["bookingId"] == bookingId) {
              booking = Map<String, dynamic>.from(item);
              break;
            }
          }

          if (booking == null) {
            return const Center(
              child: Text(
                "Booking Not Found",
                style: TextStyle(color: Colors.white),
              ),
            );
          }

          String currentStatus = booking["status"] ?? "Pending";

          List<String> statuses = [
            "Pending",
            "Vehicle Received",
            "Washing Started",
            "Foaming Started",
            "Interior Cleaning",
            "Final Inspection",
            "Completed",
          ];

          int currentIndex = statuses.indexOf(currentStatus);

          if (currentIndex == -1) {
            currentIndex = 0;
          }

          if (currentStatus == "Completed" && booking["reviewed"] != true) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              showDialog(
                context: context,
                barrierDismissible: false,
                builder: (_) => AlertDialog(
                  backgroundColor: Colors.black,

                  title: const Text(
                    "Wash Completed ⭐",
                    style: TextStyle(color: Colors.white),
                  ),

                  content: const Text(
                    "Please rate your experience.",
                    style: TextStyle(color: Colors.white70),
                  ),

                  actions: [
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.amber,
                      ),
                      onPressed: () {
                        Navigator.pop(context);

                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                RatingScreen(centerName: booking!["center"]),
                          ),
                        );
                      },
                      child: const Text(
                        "Rate Now",
                        style: TextStyle(color: Colors.black),
                      ),
                    ),
                  ],
                ),
              );
            });
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(20),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Container(
                  width: double.infinity,

                  padding: const EdgeInsets.all(20),

                  decoration: BoxDecoration(
                    color: const Color(0xFF151515),

                    borderRadius: BorderRadius.circular(24),
                  ),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      Text(
                        booking["center"],
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 10),

                      Text(
                        booking["package"],

                        style: const TextStyle(color: Colors.amber),
                      ),

                      const SizedBox(height: 10),

                      Text(
                        "Status : $currentStatus",

                        style: const TextStyle(color: Colors.white70),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 30),

                const Text(
                  "Service Progress",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 20),

                ...List.generate(statuses.length, (index) {
                  bool completed = index <= currentIndex;

                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      Column(
                        children: [
                          Icon(
                            completed
                                ? Icons.check_circle
                                : Icons.radio_button_unchecked,
                            color: completed ? Colors.green : Colors.grey,
                          ),

                          if (index != statuses.length - 1)
                            Container(
                              width: 2,
                              height: 45,
                              color: completed ? Colors.green : Colors.grey,
                            ),
                        ],
                      ),

                      const SizedBox(width: 15),

                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.only(top: 2),
                          child: Text(
                            statuses[index],
                            style: TextStyle(
                              color: completed ? Colors.white : Colors.white54,
                              fontSize: 16,
                            ),
                          ),
                        ),
                      ),
                    ],
                  );
                }),

                const SizedBox(height: 30),

                SizedBox(
                  width: double.infinity,
                  height: 55,

                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.amber,
                    ),

                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => MessageScreen(bookingId: bookingId),
                        ),
                      );
                    },

                    icon: const Icon(Icons.message, color: Colors.black),

                    label: const Text(
                      "View Service Updates",
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
