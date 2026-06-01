import 'package:flutter/material.dart';
import 'booking_details_screen.dart';

class BikeWashDetailsScreen extends StatefulWidget {
  final String centerName;
  final String image;
  final String rating;
  final String distance;

  const BikeWashDetailsScreen({
    super.key,
    required this.centerName,
    required this.image,
    required this.rating,
    required this.distance,
  });

  @override
  State<BikeWashDetailsScreen> createState() => _BikeWashDetailsScreenState();
}

class _BikeWashDetailsScreenState extends State<BikeWashDetailsScreen> {
  int selectedPackage = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                GestureDetector(
                  onTap: () => Navigator.pop(context),

                  child: Container(
                    height: 55,
                    width: 55,

                    decoration: BoxDecoration(
                      color: const Color(0xFF151515),
                      borderRadius: BorderRadius.circular(18),
                    ),

                    child: const Icon(
                      Icons.arrow_back_ios_new,
                      color: Colors.amber,
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                Text(
                  widget.centerName,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 12),

                Row(
                  children: [
                    const Icon(Icons.star, color: Colors.amber),

                    const SizedBox(width: 5),

                    Text(
                      widget.rating,
                      style: const TextStyle(color: Colors.white, fontSize: 18),
                    ),

                    const SizedBox(width: 8),

                    const Text(
                      "(120 Reviews)",
                      style: TextStyle(color: Colors.white54),
                    ),

                    const SizedBox(width: 20),

                    const Icon(Icons.location_on, color: Colors.amber),

                    const SizedBox(width: 5),

                    Text(
                      widget.distance,
                      style: const TextStyle(color: Colors.white, fontSize: 18),
                    ),
                  ],
                ),

                const SizedBox(height: 40),

                const Text(
                  "SERVICES",
                  style: TextStyle(
                    color: Colors.white70,
                    letterSpacing: 4,
                    fontSize: 15,
                  ),
                ),

                const SizedBox(height: 25),

                serviceTile(Icons.two_wheeler, "Bike Foam Wash"),

                serviceTile(Icons.cleaning_services, "Chain Cleaning"),

                serviceTile(Icons.tire_repair, "Tyre Polish"),

                serviceTile(Icons.checkroom, "Seat Cleaning"),

                const SizedBox(height: 40),

                const Text(
                  "PACKAGES",
                  style: TextStyle(
                    color: Colors.white70,
                    letterSpacing: 4,
                    fontSize: 15,
                  ),
                ),

                const SizedBox(height: 20),

                Row(
                  children: [
                    Expanded(
                      child: packageCard(
                        title: "Basic Bike Wash",
                        price: "₹149",
                        index: 0,
                      ),
                    ),

                    const SizedBox(width: 15),

                    Expanded(
                      child: packageCard(
                        title: "Premium Bike Wash",
                        price: "₹249",
                        index: 1,
                        bestChoice: true,
                      ),
                    ),
                  ],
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

                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => BookingDetailsScreen(
                            centerName: widget.centerName,
                            image: widget.image,
                            packageName: selectedPackage == 0
                                ? "Basic Bike Wash"
                                : "Premium Bike Wash",
                            price: selectedPackage == 0 ? "149" : "249",
                          ),
                        ),
                      );
                    },

                    child: const Text(
                      "Continue",
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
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
      margin: const EdgeInsets.only(bottom: 16),

      child: Row(
        children: [
          Container(
            height: 60,
            width: 60,

            decoration: BoxDecoration(
              color: const Color(0xFF151515),
              borderRadius: BorderRadius.circular(16),
            ),

            child: Icon(icon, color: Colors.amber),
          ),

          const SizedBox(width: 20),

          Expanded(
            child: Text(
              title,
              style: const TextStyle(color: Colors.white, fontSize: 20),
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
    required int index,
    bool bestChoice = false,
  }) {
    bool isSelected = selectedPackage == index;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedPackage = index;
        });
      },

      child: Container(
        height: 160,

        decoration: BoxDecoration(
          color: const Color(0xFF151515),

          borderRadius: BorderRadius.circular(20),

          border: Border.all(
            color: isSelected ? Colors.amber : Colors.white10,
            width: 2,
          ),
        ),

        child: Stack(
          children: [
            if (bestChoice)
              Positioned(
                right: 0,
                top: 0,

                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 8,
                  ),

                  decoration: const BoxDecoration(
                    color: Colors.amber,

                    borderRadius: BorderRadius.only(
                      topRight: Radius.circular(20),
                      bottomLeft: Radius.circular(20),
                    ),
                  ),

                  child: const Text(
                    "BEST\nCHOICE",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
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
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 15),

                  Text(
                    price,
                    style: const TextStyle(
                      color: Colors.amber,
                      fontSize: 32,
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
