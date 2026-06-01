import 'package:flutter/material.dart';

import 'booking_details_screen.dart';

class WashDetailsScreen extends StatefulWidget {
  final String centerName;
  final String image;
  final String rating;
  final String distance;
  final String basicPrice;
  final String premiumPrice;

  const WashDetailsScreen({
    super.key,
    required this.centerName,
    required this.image,
    required this.rating,
    required this.distance,
    required this.basicPrice,
    required this.premiumPrice,
  });

  @override
  State<WashDetailsScreen> createState() => _WashDetailsScreenState();
}

class _WashDetailsScreenState extends State<WashDetailsScreen> {
  int selectedPackage = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                /// BACK BUTTON
                GestureDetector(
                  onTap: () {
                    Navigator.pop(context);
                  },

                  child: Container(
                    height: 45,
                    width: 45,

                    decoration: BoxDecoration(
                      color: const Color(0xFF111111),

                      borderRadius: BorderRadius.circular(14),
                    ),

                    child: const Icon(
                      Icons.arrow_back_ios_new,
                      color: Colors.amber,
                      size: 20,
                    ),
                  ),
                ),

                const SizedBox(height: 25),

                /// CENTER NAME
                Text(
                  widget.centerName,

                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 38,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 15),

                /// RATING + DISTANCE
                Row(
                  children: [
                    const Icon(Icons.star, color: Colors.amber, size: 20),

                    const SizedBox(width: 5),

                    Text(
                      widget.rating,

                      style: const TextStyle(color: Colors.white, fontSize: 16),
                    ),

                    const SizedBox(width: 8),

                    const Text(
                      "(120 Reviews)",

                      style: TextStyle(color: Colors.white54),
                    ),

                    const SizedBox(width: 25),

                    const Icon(
                      Icons.location_on,
                      color: Colors.amber,
                      size: 20,
                    ),

                    const SizedBox(width: 5),

                    Text(
                      widget.distance,

                      style: const TextStyle(color: Colors.white, fontSize: 16),
                    ),
                  ],
                ),

                const SizedBox(height: 35),

                const Text(
                  "SERVICES",

                  style: TextStyle(
                    color: Colors.white70,
                    letterSpacing: 4,
                    fontSize: 14,
                  ),
                ),

                const SizedBox(height: 20),

                serviceTile(Icons.local_car_wash, "Exterior Wash"),

                serviceTile(Icons.cleaning_services, "Interior Cleaning"),

                serviceTile(Icons.water, "Foam Wash"),

                serviceTile(Icons.auto_fix_high, "Premium Detailing"),

                const SizedBox(height: 35),

                const Text(
                  "PACKAGES",

                  style: TextStyle(
                    color: Colors.white70,
                    letterSpacing: 4,
                    fontSize: 14,
                  ),
                ),

                const SizedBox(height: 20),

                Row(
                  children: [
                    Expanded(
                      child: packageCard(
                        title: "Basic Wash",
                        price: "₹299",
                        selected: selectedPackage == 0,

                        onTap: () {
                          setState(() {
                            selectedPackage = 0;
                          });
                        },
                      ),
                    ),

                    const SizedBox(width: 18),

                    Expanded(
                      child: packageCard(
                        title: "Premium Wash",
                        price: "₹499",

                        selected: selectedPackage == 1,

                        bestChoice: true,

                        onTap: () {
                          setState(() {
                            selectedPackage = 1;
                          });
                        },
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 40),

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
                      Navigator.push(
                        context,

                        MaterialPageRoute(
                          builder: (_) => BookingDetailsScreen(
                            centerName: widget.centerName,

                            image: widget.image,

                            packageName: selectedPackage == 0
                                ? "Basic Wash"
                                : "Premium Wash",

                            price: selectedPackage == 0 ? "299" : "499",
                          ),
                        ),
                      );
                    },

                    child: const Text(
                      "Continue",

                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 20,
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

  Widget serviceTile(IconData icon, String title) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),

      child: Row(
        children: [
          Container(
            height: 50,
            width: 50,

            decoration: BoxDecoration(
              color: const Color(0xFF111111),

              borderRadius: BorderRadius.circular(12),
            ),

            child: Icon(icon, color: Colors.amber),
          ),

          const SizedBox(width: 15),

          Expanded(
            child: Text(
              title,

              style: const TextStyle(color: Colors.white, fontSize: 18),
            ),
          ),

          const Icon(Icons.check_circle_outline, color: Colors.amber),
        ],
      ),
    );
  }

  Widget packageCard({
    required String title,
    required String price,
    required bool selected,
    bool bestChoice = false,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,

      child: Container(
        height: 130,

        decoration: BoxDecoration(
          color: const Color(0xFF111111),

          borderRadius: BorderRadius.circular(18),

          border: Border.all(
            color: selected ? Colors.amber : Colors.white10,
            width: 2,
          ),
        ),

        child: Stack(
          children: [
            if (bestChoice)
              Positioned(
                top: 0,
                right: 0,

                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),

                  decoration: const BoxDecoration(
                    color: Colors.amber,

                    borderRadius: BorderRadius.only(
                      topRight: Radius.circular(18),
                      bottomLeft: Radius.circular(18),
                    ),
                  ),

                  child: const Text(
                    "BEST\nCHOICE",

                    textAlign: TextAlign.center,

                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

            Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,

                children: [
                  Text(
                    title,

                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    price,

                    style: const TextStyle(
                      color: Colors.amber,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
