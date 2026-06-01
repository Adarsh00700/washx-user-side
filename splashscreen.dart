import 'dart:async';

import 'package:flutter/material.dart';

import 'login_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    Timer(const Duration(seconds: 5), () {
      Navigator.pushReplacement(
        context,

        MaterialPageRoute(builder: (_) => const LoginScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      body: Stack(
        fit: StackFit.expand,

        children: [
          Image.asset("assets/images/m3.png", fit: BoxFit.cover),

          Container(color: Colors.black.withValues(alpha: 0.75)),

          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,

              children: [
                Container(
                  height: 220,
                  width: 220,

                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(40),

                    boxShadow: [
                      BoxShadow(
                        color: Colors.amber.withValues(alpha: 0.25),

                        blurRadius: 30,
                        spreadRadius: 2,
                      ),
                    ],
                  ),

                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(40),

                    child: Image.asset(
                      "assets/images/washx_logo.png",

                      fit: BoxFit.cover,
                    ),
                  ),
                ),

                const SizedBox(height: 40),

                const Text(
                  "Premium Care for Every Ride.",

                  style: TextStyle(
                    color: Colors.amber,

                    fontSize: 20,

                    letterSpacing: 2,

                    fontWeight: FontWeight.w500,
                  ),
                ),

                const SizedBox(height: 80),

                const CircularProgressIndicator(color: Colors.amber),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
