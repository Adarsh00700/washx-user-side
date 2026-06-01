import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'bottom_nav_screen.dart';

class BookingScreen extends StatefulWidget {
  const BookingScreen({super.key});

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  @override
  Widget build(BuildContext context) {
    final bookingsBox = Hive.box('bookings');

    String currentUserEmail = Hive.box(
      'users',
    ).get('currentUser', defaultValue: 'adarsh@gmail.com');

    List bookings = bookingsBox.get(currentUserEmail, defaultValue: []);

    return Scaffold(
      backgroundColor: Colors.black,

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),

          child: Column(
            children: [
              Row(
                children: [
                  IconButton(
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const BottomNavScreen(),
                        ),
                      );
                    },
                    icon: const Icon(Icons.arrow_back_ios, color: Colors.amber),
                  ),

                  const Expanded(
                    child: Text(
                      "My Bookings",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  const SizedBox(width: 40),
                ],
              ),

              const SizedBox(height: 20),

              Expanded(
                child: bookings.isEmpty
                    ? const Center(
                        child: Text(
                          "No Bookings Found",
                          style: TextStyle(color: Colors.white54, fontSize: 18),
                        ),
                      )
                    : ListView.builder(
                        itemCount: bookings.length,

                        itemBuilder: (context, index) {
                          final booking = bookings[index];

                          Color statusColor = Colors.orange;

                          if (booking["status"] == "Completed") {
                            statusColor = Colors.green;
                          }

                          if (booking["status"] == "Cancelled") {
                            statusColor = Colors.red;
                          }

                          return Container(
                            margin: const EdgeInsets.only(bottom: 20),

                            padding: const EdgeInsets.all(18),

                            decoration: BoxDecoration(
                              color: const Color(0xFF151515),

                              borderRadius: BorderRadius.circular(24),
                            ),

                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,

                              children: [
                                Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        booking["center"].toString(),

                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 20,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),

                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 12,
                                        vertical: 6,
                                      ),

                                      decoration: BoxDecoration(
                                        color: statusColor,

                                        borderRadius: BorderRadius.circular(12),
                                      ),

                                      child: Text(
                                        booking["status"].toString(),

                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),

                                const SizedBox(height: 15),

                                bookingDetail(
                                  Icons.local_car_wash,
                                  booking["package"].toString(),
                                ),

                                const SizedBox(height: 10),

                                bookingDetail(
                                  Icons.calendar_month,
                                  booking["date"].toString(),
                                ),

                                const SizedBox(height: 10),

                                bookingDetail(
                                  Icons.access_time,
                                  booking["time"].toString(),
                                ),

                                const SizedBox(height: 10),

                                bookingDetail(
                                  Icons.directions_car,
                                  booking["vehicle"].toString(),
                                ),

                                const SizedBox(height: 10),

                                bookingDetail(
                                  Icons.currency_rupee,
                                  "₹${booking["price"]}",
                                ),

                                if (booking["status"] == "Pending") ...[
                                  const SizedBox(height: 20),

                                  SizedBox(
                                    width: double.infinity,
                                    height: 55,

                                    child: ElevatedButton.icon(
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.red,

                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            18,
                                          ),
                                        ),
                                      ),

                                      onPressed: () async {
                                        bool? confirm = await showDialog(
                                          context: context,

                                          builder: (context) {
                                            return AlertDialog(
                                              backgroundColor: const Color(
                                                0xFF151515,
                                              ),

                                              title: const Text(
                                                "Cancel Booking",
                                                style: TextStyle(
                                                  color: Colors.white,
                                                ),
                                              ),

                                              content: const Text(
                                                "Are you sure you want to cancel this booking?",
                                                style: TextStyle(
                                                  color: Colors.white70,
                                                ),
                                              ),

                                              actions: [
                                                TextButton(
                                                  onPressed: () {
                                                    Navigator.pop(
                                                      context,
                                                      false,
                                                    );
                                                  },

                                                  child: const Text("No"),
                                                ),

                                                ElevatedButton(
                                                  onPressed: () {
                                                    Navigator.pop(
                                                      context,
                                                      true,
                                                    );
                                                  },

                                                  child: const Text("Yes"),
                                                ),
                                              ],
                                            );
                                          },
                                        );

                                        if (confirm == true) {
                                          bookings[index]["status"] =
                                              "Cancelled";

                                          await bookingsBox.put(
                                            currentUserEmail,
                                            bookings,
                                          );

                                          setState(() {});
                                        }
                                      },

                                      icon: const Icon(
                                        Icons.cancel,
                                        color: Colors.white,
                                      ),

                                      label: const Text(
                                        "Cancel Booking",
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget bookingDetail(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, color: Colors.amber, size: 18),

        const SizedBox(width: 12),

        Expanded(
          child: Text(
            text,
            style: const TextStyle(color: Colors.white70, fontSize: 16),
          ),
        ),
      ],
    );
  }
}
