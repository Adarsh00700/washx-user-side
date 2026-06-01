import 'package:flutter/material.dart';

import 'bottom_nav_screen.dart';
import 'booking_screen.dart';

class BookingSuccessScreen extends StatelessWidget {
  final String bookingId;
  final String centerName;
  final String date;
  final String time;

  const BookingSuccessScreen({
    super.key,
    required this.bookingId,
    required this.centerName,
    required this.date,
    required this.time,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),

          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,

            children: [
              /// SUCCESS ICON
              Container(
                height: 120,
                width: 120,

                decoration: BoxDecoration(
                  color: Colors.green.withOpacity(0.15),
                  shape: BoxShape.circle,
                ),

                child: const Icon(
                  Icons.check_circle,
                  color: Colors.green,
                  size: 90,
                ),
              ),

              const SizedBox(height: 30),

              const Text(
                "Booking Confirmed 🎉",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              const Text(
                "Your booking has been successfully created",
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white70, fontSize: 16),
              ),

              const SizedBox(height: 40),

              /// BOOKING DETAILS
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),

                decoration: BoxDecoration(
                  color: const Color(0xFF111111),
                  borderRadius: BorderRadius.circular(20),
                ),

                child: Column(
                  children: [
                    detailRow("Booking ID", bookingId),

                    const SizedBox(height: 15),

                    detailRow("Wash Center", centerName),

                    const SizedBox(height: 15),

                    detailRow("Date", date),

                    const SizedBox(height: 15),

                    detailRow("Time", time),

                    const SizedBox(height: 15),

                    detailRow("Status", "Pending", valueColor: Colors.orange),
                  ],
                ),
              ),

              const SizedBox(height: 40),

              /// MY BOOKINGS
              SizedBox(
                width: double.infinity,
                height: 60,

                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.amber,

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                  ),

                  onPressed: () {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (_) => const BookingScreen()),
                      (route) => false,
                    );
                  },

                  child: const Text(
                    "View My Bookings",
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 15),

              /// HOME BUTTON
              SizedBox(
                width: double.infinity,
                height: 60,

                child: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: Colors.amber),

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                  ),

                  onPressed: () {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const BottomNavScreen(),
                      ),
                      (route) => false,
                    );
                  },

                  child: const Text(
                    "Go Home",
                    style: TextStyle(
                      color: Colors.amber,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget detailRow(
    String title,
    String value, {
    Color valueColor = Colors.white,
  }) {
    return Row(
      children: [
        Text(
          title,
          style: const TextStyle(color: Colors.white70, fontSize: 16),
        ),

        const Spacer(),

        Text(
          value,
          style: TextStyle(
            color: valueColor,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}
