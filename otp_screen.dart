import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'bottom_nav_screen.dart';
import 'blocked_screen.dart';

class OtpScreen extends StatefulWidget {
  final String email;
  final String name;

  const OtpScreen({super.key, required this.email, required this.name});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  final otp1 = TextEditingController();
  final otp2 = TextEditingController();
  final otp3 = TextEditingController();
  final otp4 = TextEditingController();
  final otp5 = TextEditingController();
  final otp6 = TextEditingController();

  final focus1 = FocusNode();
  final focus2 = FocusNode();
  final focus3 = FocusNode();
  final focus4 = FocusNode();
  final focus5 = FocusNode();
  final focus6 = FocusNode();

  @override
  void dispose() {
    otp1.dispose();
    otp2.dispose();
    otp3.dispose();
    otp4.dispose();
    otp5.dispose();
    otp6.dispose();

    focus1.dispose();
    focus2.dispose();
    focus3.dispose();
    focus4.dispose();
    focus5.dispose();
    focus6.dispose();

    super.dispose();
  }

  Future<void> verifyOtp() async {
    String otp =
        otp1.text + otp2.text + otp3.text + otp4.text + otp5.text + otp6.text;

    if (otp.length != 6) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Enter complete OTP")));
      return;
    }

    try {
      await Supabase.instance.client.auth.verifyOTP(
        email: widget.email,
        token: otp,
        type: OtpType.email,
      );

      final usersBox = Hive.box('users');

      if (!usersBox.containsKey(widget.email)) {
        usersBox.put(widget.email, {
          "name": widget.name,
          "email": widget.email,
          "status": true,
          "image": "https://randomuser.me/api/portraits/men/1.jpg",
        });
      }

      final userData = usersBox.get(widget.email);

      if (userData["status"] == false) {
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (_) => const BlockedScreen()),
          (route) => false,
        );
      } else {
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (_) => const BottomNavScreen()),
          (route) => false,
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Invalid OTP")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),

      body: Padding(
        padding: const EdgeInsets.all(24),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            const SizedBox(height: 20),

            const Text(
              "OTP Verification",
              style: TextStyle(
                color: Colors.white,
                fontSize: 38,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            Text(
              "Enter the OTP sent to ${widget.email}",
              style: const TextStyle(color: Colors.white70, fontSize: 16),
            ),

            const SizedBox(height: 50),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,

              children: [
                otpBox(
                  controller: otp1,
                  currentFocus: focus1,
                  nextFocus: focus2,
                ),

                otpBox(
                  controller: otp2,
                  currentFocus: focus2,
                  previousFocus: focus1,
                  nextFocus: focus3,
                ),

                otpBox(
                  controller: otp3,
                  currentFocus: focus3,
                  previousFocus: focus2,
                  nextFocus: focus4,
                ),

                otpBox(
                  controller: otp4,
                  currentFocus: focus4,
                  previousFocus: focus3,
                  nextFocus: focus5,
                ),

                otpBox(
                  controller: otp5,
                  currentFocus: focus5,
                  previousFocus: focus4,
                  nextFocus: focus6,
                ),

                otpBox(
                  controller: otp6,
                  currentFocus: focus6,
                  previousFocus: focus5,
                ),
              ],
            ),

            const SizedBox(height: 50),

            SizedBox(
              width: double.infinity,
              height: 60,

              child: ElevatedButton(
                onPressed: verifyOtp,

                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.amber,

                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                ),

                child: const Text(
                  "Verify OTP",
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 25),

            Center(
              child: TextButton(
                onPressed: () async {
                  try {
                    await Supabase.instance.client.auth.signInWithOtp(
                      email: widget.email,
                    );

                    ScaffoldMessenger.of(
                      context,
                    ).showSnackBar(const SnackBar(content: Text("OTP Resent")));
                  } catch (e) {
                    ScaffoldMessenger.of(
                      context,
                    ).showSnackBar(SnackBar(content: Text(e.toString())));
                  }
                },

                child: const Text(
                  "Resend OTP",
                  style: TextStyle(color: Colors.amber, fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget otpBox({
    required TextEditingController controller,
    required FocusNode currentFocus,
    FocusNode? previousFocus,
    FocusNode? nextFocus,
  }) {
    return SizedBox(
      width: 50,
      height: 65,

      child: TextField(
        controller: controller,
        focusNode: currentFocus,

        keyboardType: TextInputType.number,
        textAlign: TextAlign.center,
        maxLength: 1,

        style: const TextStyle(
          color: Colors.white,
          fontSize: 26,
          fontWeight: FontWeight.bold,
        ),

        onChanged: (value) {
          if (value.length == 1 && nextFocus != null) {
            FocusScope.of(context).requestFocus(nextFocus);
          }

          if (value.isEmpty && previousFocus != null) {
            FocusScope.of(context).requestFocus(previousFocus);
          }
        },

        decoration: InputDecoration(
          counterText: "",
          filled: true,
          fillColor: const Color(0xFF111111),

          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(18),
            borderSide: BorderSide.none,
          ),

          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(18),
            borderSide: BorderSide.none,
          ),

          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(18),
            borderSide: const BorderSide(color: Colors.amber, width: 2),
          ),
        ),
      ),
    );
  }
}
