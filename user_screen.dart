import 'package:flutter/material.dart';

import 'booking_screen.dart';
import 'help_support_screen.dart';
import 'login_screen.dart';
import 'payment_screen.dart';
import 'settings_screen.dart';
import 'wallet_screen.dart';
import 'favorite_screen.dart';

class UserScreen extends StatelessWidget {
  const UserScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                /// TITLE
                const Text(
                  "Profile",

                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 35),

                /// PROFILE IMAGE
                Center(
                  child: Container(
                    height: 150,
                    width: 150,

                    decoration: const BoxDecoration(
                      color: Colors.amber,
                      shape: BoxShape.circle,
                    ),

                    child: const Icon(
                      Icons.person,
                      size: 80,
                      color: Colors.black,
                    ),
                  ),
                ),

                const SizedBox(height: 25),

                /// NAME
                const Center(
                  child: Text(
                    "USER",

                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 42,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                const SizedBox(height: 45),

                /// MY BOOKINGS
                profileTile(
                  context: context,

                  icon: Icons.calendar_month,

                  title: "My Bookings",

                  onTap: () {
                    Navigator.push(
                      context,

                      MaterialPageRoute(builder: (_) => const BookingScreen()),
                    );
                  },
                ),

                /// WALLET
                profileTile(
                  context: context,

                  icon: Icons.account_balance_wallet,

                  title: "My Wallet",

                  onTap: () {
                    Navigator.push(
                      context,

                      MaterialPageRoute(builder: (_) => const WalletScreen()),
                    );
                  },
                ),

                /// FAVORITE WASH CENTERS
                profileTile(
                  context: context,

                  icon: Icons.favorite,

                  title: "Favorite Wash Centers",

                  onTap: () {
                    Navigator.push(
                      context,

                      MaterialPageRoute(builder: (_) => const FavoriteScreen()),
                    );
                  },
                ),

                /// PAYMENT METHODS
                profileTile(
                  context: context,

                  icon: Icons.credit_card,

                  title: "Payment Methods",

                  onTap: () {
                    Navigator.push(
                      context,

                      MaterialPageRoute(
                        builder: (_) => const PaymentMethodsScreen(),
                      ),
                    );
                  },
                ),

                /// SETTINGS
                profileTile(
                  context: context,

                  icon: Icons.settings,

                  title: "Settings",

                  onTap: () {
                    Navigator.push(
                      context,

                      MaterialPageRoute(builder: (_) => const SettingsScreen()),
                    );
                  },
                ),

                /// HELP SUPPORT
                profileTile(
                  context: context,

                  icon: Icons.help_outline,

                  title: "Help & Support",

                  onTap: () {
                    Navigator.push(
                      context,

                      MaterialPageRoute(
                        builder: (_) => const HelpSupportScreen(),
                      ),
                    );
                  },
                ),

                const SizedBox(height: 35),

                /// LOGOUT BUTTON
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,

                    minimumSize: const Size(double.infinity, 65),

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(22),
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
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                const SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget profileTile({
    required BuildContext context,

    required IconData icon,

    required String title,

    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,

      child: Container(
        margin: const EdgeInsets.only(bottom: 20),

        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 22),

        decoration: BoxDecoration(
          color: const Color(0xFF111111),

          borderRadius: BorderRadius.circular(24),

          border: Border.all(color: Colors.white10),
        ),

        child: Row(
          children: [
            Icon(icon, color: Colors.amber, size: 32),

            const SizedBox(width: 20),

            Expanded(
              child: Text(
                title,

                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),

            const Icon(Icons.arrow_forward_ios, color: Colors.white54),
          ],
        ),
      ),
    );
  }
}
