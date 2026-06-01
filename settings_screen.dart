import 'package:flutter/material.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      appBar: AppBar(
        backgroundColor: Colors.black,

        elevation: 0,

        title: const Text(
          "Settings",

          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),

        iconTheme: const IconThemeData(color: Colors.white),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [
            settingsTile(icon: Icons.dark_mode, title: "Dark Theme"),

            settingsTile(icon: Icons.language, title: "Language"),

            settingsTile(icon: Icons.lock, title: "Privacy & Security"),

            settingsTile(icon: Icons.info, title: "About App"),
          ],
        ),
      ),
    );
  }

  Widget settingsTile({required IconData icon, required String title}) {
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
          Icon(icon, color: Colors.amber, size: 30),

          const SizedBox(width: 18),

          Expanded(
            child: Text(
              title,

              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),

          const Icon(Icons.arrow_forward_ios, color: Colors.white54),
        ],
      ),
    );
  }
}
