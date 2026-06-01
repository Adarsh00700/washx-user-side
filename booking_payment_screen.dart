import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'booking_success_screen.dart';

class BookingPaymentScreen extends StatefulWidget {
  final String centerName;
  final String packageName;
  final String price;
  final String date;
  final String time;
  final String vehicle;

  const BookingPaymentScreen({
    super.key,
    required this.centerName,
    required this.packageName,
    required this.price,
    required this.date,
    required this.time,
    required this.vehicle,
  });

  @override
  State<BookingPaymentScreen> createState() => _BookingPaymentScreenState();
}

class _BookingPaymentScreenState extends State<BookingPaymentScreen> {
  int selectedPayment = 0;

  @override
  Widget build(BuildContext context) {
    final int serviceFee = int.tryParse(widget.price) ?? 0;

    const int platformFee = 50;
    const int tax = 50;

    final int total = serviceFee + platformFee + tax;

    return Scaffold(
      backgroundColor: Colors.black,

      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        title: const Text("Payment", style: TextStyle(color: Colors.white)),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            /// BOOKING SUMMARY
            Container(
              padding: const EdgeInsets.all(18),

              decoration: BoxDecoration(
                color: const Color(0xFF111111),

                borderRadius: BorderRadius.circular(20),
              ),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          widget.centerName,

                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),

                      Text(
                        "₹${widget.price}",

                        style: const TextStyle(
                          color: Colors.amber,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 15),

                  Text(
                    widget.packageName,

                    style: const TextStyle(color: Colors.white70),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    "📅 ${widget.date}",

                    style: const TextStyle(color: Colors.white70),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    "⏰ ${widget.time}",

                    style: const TextStyle(color: Colors.white70),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    "🚗 ${widget.vehicle}",

                    style: const TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            const Text(
              "SELECT PAYMENT METHOD",

              style: TextStyle(color: Colors.white70, letterSpacing: 3),
            ),

            const SizedBox(height: 15),

            paymentTile(
              title: "UPI Payment",
              icon: Icons.account_balance,
              index: 0,
            ),

            paymentTile(
              title: "Card Payment",
              icon: Icons.credit_card,
              index: 1,
            ),

            paymentTile(
              title: "Cash On Service",
              icon: Icons.payments,
              index: 2,
            ),

            const SizedBox(height: 25),

            /// PRICE DETAILS
            Container(
              padding: const EdgeInsets.all(20),

              decoration: BoxDecoration(
                color: const Color(0xFF111111),

                borderRadius: BorderRadius.circular(20),
              ),

              child: Column(
                children: [
                  priceRow("Service Fee", "₹$serviceFee"),

                  const SizedBox(height: 12),

                  priceRow("Platform Fee", "₹$platformFee"),

                  const SizedBox(height: 12),

                  priceRow("Tax", "₹$tax"),

                  const Divider(color: Colors.white24, height: 35),

                  priceRow("Total Amount", "₹$total", isTotal: true),
                ],
              ),
            ),

            const SizedBox(height: 35),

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

                onPressed: () async {
                  final bookingsBox = Hive.box('bookings');

                  final bookingId =
                      "WX${DateTime.now().millisecondsSinceEpoch}";

                  String currentUserEmail = Hive.box(
                    'users',
                  ).get('currentUser', defaultValue: 'adarsh@gmail.com');

                  List userBookings = bookingsBox.get(
                    currentUserEmail,
                    defaultValue: [],
                  );

                  userBookings.add({
                    "bookingId": bookingId,
                    "center": widget.centerName,
                    "package": widget.packageName,
                    "price": total,
                    "date": widget.date,
                    "time": widget.time,
                    "vehicle": widget.vehicle,
                    "payment": selectedPayment == 0
                        ? "UPI"
                        : selectedPayment == 1
                        ? "Card"
                        : "Cash",
                    "status": "Pending",
                  });

                  await bookingsBox.put(currentUserEmail, userBookings);

                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (_) => BookingSuccessScreen(
                        bookingId: bookingId,
                        centerName: widget.centerName,
                        date: widget.date,
                        time: widget.time,
                      ),
                    ),
                  );
                },

                child: const Text(
                  "CONFIRM & PAY",
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget paymentTile({
    required String title,
    required IconData icon,
    required int index,
  }) {
    bool selected = selectedPayment == index;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedPayment = index;
        });
      },

      child: Container(
        margin: const EdgeInsets.only(bottom: 15),

        padding: const EdgeInsets.all(18),

        decoration: BoxDecoration(
          color: const Color(0xFF111111),

          borderRadius: BorderRadius.circular(18),

          border: Border.all(
            color: selected ? Colors.amber : Colors.white12,
            width: 2,
          ),
        ),

        child: Row(
          children: [
            Icon(icon, color: Colors.amber),

            const SizedBox(width: 15),

            Expanded(
              child: Text(
                title,

                style: const TextStyle(color: Colors.white, fontSize: 18),
              ),
            ),

            Icon(
              selected ? Icons.radio_button_checked : Icons.radio_button_off,

              color: selected ? Colors.amber : Colors.white38,
            ),
          ],
        ),
      ),
    );
  }

  Widget priceRow(String title, String value, {bool isTotal = false}) {
    return Row(
      children: [
        Text(
          title,

          style: TextStyle(
            color: isTotal ? Colors.white : Colors.white70,

            fontSize: isTotal ? 18 : 16,

            fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
          ),
        ),

        const Spacer(),

        Text(
          value,

          style: TextStyle(
            color: isTotal ? Colors.amber : Colors.white,

            fontSize: isTotal ? 24 : 16,

            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}
