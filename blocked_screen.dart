import 'package:flutter/material.dart';
import 'login_screen.dart';

class BlockedScreen extends StatelessWidget {
  const BlockedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),

          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,

              children: [
                /// BLOCK ICON
                Container(
                  height: 130,
                  width: 130,

                  decoration: BoxDecoration(
                    color: Colors.red.withOpacity(0.15),
                    shape: BoxShape.circle,
                  ),

                  child: const Icon(Icons.block, color: Colors.red, size: 70),
                ),

                const SizedBox(height: 30),

                /// TITLE
                const Text(
                  "Account Blocked",

                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 15),

                /// MESSAGE
                const Text(
                  "Your WashX account has been temporarily blocked by the administrator.",

                  textAlign: TextAlign.center,

                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 16,
                    height: 1.5,
                  ),
                ),

                const SizedBox(height: 10),

                const Text(
                  "Please contact support for more information.",

                  textAlign: TextAlign.center,

                  style: TextStyle(color: Colors.amber, fontSize: 15),
                ),

                const SizedBox(height: 40),

                /// CONTACT INFO
                Container(
                  width: double.infinity,

                  padding: const EdgeInsets.all(18),

                  decoration: BoxDecoration(
                    color: const Color(0xFF111111),

                    borderRadius: BorderRadius.circular(20),

                    border: Border.all(color: Colors.white10),
                  ),

                  child: const Column(
                    children: [
                      Row(
                        children: [
                          Icon(Icons.email, color: Colors.amber),

                          SizedBox(width: 10),

                          Text(
                            "support@washx.com",

                            style: TextStyle(color: Colors.white),
                          ),
                        ],
                      ),

                      SizedBox(height: 15),

                      Row(
                        children: [
                          Icon(Icons.phone, color: Colors.amber),

                          SizedBox(width: 10),

                          Text(
                            "+91 9876543210",

                            style: TextStyle(color: Colors.white),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 35),

                /// CONTACT ADMIN BUTTON
                SizedBox(
                  width: double.infinity,

                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.amber,

                      minimumSize: const Size(double.infinity, 60),

                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                      ),
                    ),

                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Contact support: support@washx.com"),
                        ),
                      );
                    },

                    icon: const Icon(Icons.support_agent, color: Colors.black),

                    label: const Text(
                      "Contact Admin",

                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 15),

                /// LOGOUT BUTTON
                SizedBox(
                  width: double.infinity,

                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,

                      minimumSize: const Size(double.infinity, 60),

                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                      ),
                    ),

                    onPressed: () {
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(builder: (_) => const LoginScreen()),
                        (route) => false,
                      );
                    },

                    child: const Text(
                      "Logout",

                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
