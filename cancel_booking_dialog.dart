import 'package:flutter/material.dart';

class CancelBookingDialog {
  static void show({
    required BuildContext context,

    required double bookingAmount,

    required Function(double refundAmount) onRefund,
  }) {
    showDialog(
      context: context,

      builder: (context) {
        double cancellationFee = bookingAmount * 0.10;

        double refundAmount = bookingAmount - cancellationFee;

        return AlertDialog(
          backgroundColor: const Color(0xFF151515),

          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),

          title: const Text(
            "Cancel Booking",

            style: TextStyle(color: Colors.white),
          ),

          content: Column(
            mainAxisSize: MainAxisSize.min,

            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              const Text(
                "10% cancellation fee will be charged.",

                style: TextStyle(color: Colors.white70),
              ),

              const SizedBox(height: 20),

              Text(
                "Booking Amount : ₹${bookingAmount.toStringAsFixed(0)}",

                style: const TextStyle(color: Colors.white),
              ),

              const SizedBox(height: 10),

              Text(
                "Cancellation Fee : ₹${cancellationFee.toStringAsFixed(0)}",

                style: const TextStyle(color: Colors.red),
              ),

              const SizedBox(height: 10),

              Text(
                "Refund to Wallet : ₹${refundAmount.toStringAsFixed(0)}",

                style: const TextStyle(
                  color: Colors.green,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),

          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },

              child: const Text("Keep Booking"),
            ),

            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),

              onPressed: () {
                onRefund(refundAmount);

                Navigator.pop(context);
              },

              child: const Text("Cancel Booking"),
            ),
          ],
        );
      },
    );
  }
}
