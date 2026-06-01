import 'package:flutter/material.dart';

class HelpSupportScreen extends StatelessWidget {
  const HelpSupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      appBar: AppBar(
        backgroundColor: Colors.black,

        elevation: 0,

        title: const Text(
          "Help & Support",

          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),

        iconTheme: const IconThemeData(color: Colors.white),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [
            supportTile(
              icon: Icons.call,
              title: "Contact Support",
              subtitle: "+91 9876543210",
            ),

            supportTile(
              icon: Icons.email,
              title: "Email Support",
              subtitle: "support@washx.com",
            ),

            supportTile(
              icon: Icons.help_center,
              title: "FAQs",
              subtitle: "Frequently Asked Questions",
            ),

            supportTile(
              icon: Icons.chat,
              title: "Live Chat",
              subtitle: "Chat with our support team",
            ),
          ],
        ),
      ),
    );
  }

  Widget supportTile({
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
            height: 58,
            width: 58,

            decoration: BoxDecoration(
              color: Colors.amber.withOpacity(0.15),

              borderRadius: BorderRadius.circular(16),
            ),

            child: Icon(icon, color: Colors.amber, size: 28),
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
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 6),

                Text(
                  subtitle,

                  style: const TextStyle(color: Colors.white60, fontSize: 14),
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
