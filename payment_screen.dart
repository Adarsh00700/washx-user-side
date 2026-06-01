import 'package:flutter/material.dart';

class PaymentMethodsScreen extends StatelessWidget {
  const PaymentMethodsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      appBar: AppBar(
        backgroundColor: Colors.black,

        elevation: 0,

        title: const Text(
          "Payment Methods",

          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),

        iconTheme: const IconThemeData(color: Colors.white),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [
            paymentCard(
              icon: Icons.credit_card,
              title: "Visa Card",
              subtitle: "**** **** **** 4587",
            ),

            paymentCard(
              icon: Icons.account_balance_wallet,
              title: "Google Pay",
              subtitle: "adarsh@gmail.com",
            ),

            paymentCard(
              icon: Icons.paypal,
              title: "PayPal",
              subtitle: "Connected",
            ),

            const SizedBox(height: 30),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.amber,

                minimumSize: const Size(double.infinity, 60),

                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
              ),

              onPressed: () {},

              child: const Text(
                "Add New Payment Method",

                style: TextStyle(
                  color: Colors.black,
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget paymentCard({
    required IconData icon,

    required String title,

    required String subtitle,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 18),

      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(
        color: const Color(0xFF151515),

        borderRadius: BorderRadius.circular(22),

        border: Border.all(color: Colors.white10),
      ),

      child: Row(
        children: [
          Container(
            height: 60,
            width: 60,

            decoration: BoxDecoration(
              color: Colors.amber.withOpacity(0.15),

              borderRadius: BorderRadius.circular(18),
            ),

            child: Icon(icon, color: Colors.amber, size: 30),
          ),

          const SizedBox(width: 18),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Text(
                  title,

                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 5),

                Text(
                  subtitle,

                  style: const TextStyle(color: Colors.white60, fontSize: 15),
                ),
              ],
            ),
          ),

          const Icon(Icons.arrow_forward_ios, color: Colors.white54),
        ],
      ),
    );
  }
}
