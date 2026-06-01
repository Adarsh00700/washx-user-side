import 'package:flutter/material.dart';

import '../widgets/category_card.dart';
import '../widgets/wash_card.dart';

import 'all_wash_screen.dart';
import 'notification_screen.dart';
import 'category_wash_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> washCenters = [
      {
        "image": "https://images.unsplash.com/photo-1492144534655-ae79c964c9d7",
        "title": "Shine Auto Wash",
        "rating": "4.8",
        "distance": "1.2 km",
        "offer": "20% OFF",
        "basicPrice": "299",
        "premiumPrice": "499",
      },

      {
        "image": "https://images.unsplash.com/photo-1503376780353-7e6692767b70",
        "title": "Crystal Clean",
        "rating": "4.9",
        "distance": "2.3 km",
        "offer": "15% OFF",
        "basicPrice": "299",
        "premiumPrice": "499",
      },

      {
        "image": "https://images.unsplash.com/photo-1558981806-ec527fa84c39",
        "title": "Bike Shine Hub",
        "rating": "4.7",
        "distance": "1.5 km",
        "offer": "10% OFF",
        "basicPrice": "149",
        "premiumPrice": "249",
      },

      {
        "image": "https://images.unsplash.com/photo-1517846693594-1567da72af75",
        "title": "Rapid Bike Spa",
        "rating": "4.8",
        "distance": "2.1 km",
        "offer": "15% OFF",
        "basicPrice": "149",
        "premiumPrice": "249",
      },

      {
        "image": "https://images.unsplash.com/photo-1502877338535-766e1452684a",
        "title": "Elite Detailing",
        "rating": "4.9",
        "distance": "5.2 km",
        "offer": "30% OFF",
        "basicPrice": "899",
        "premiumPrice": "1299",
      },

      {
        "image": "https://images.unsplash.com/photo-1544636331-e26879cd4d9b",
        "title": "Royal Detail Studio",
        "rating": "4.8",
        "distance": "4.8 km",
        "offer": "25% OFF",
        "basicPrice": "899",
        "premiumPrice": "1299",
      },
    ];

    return Scaffold(
      backgroundColor: Colors.black,

      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                const SizedBox(height: 10),

                /// TOP SECTION
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,

                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    /// LEFT TEXT
                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [
                        Text(
                          "WELCOME",

                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 38,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        SizedBox(height: 10),

                        Text(
                          "Find the best wash for your ride",

                          style: TextStyle(color: Colors.white70, fontSize: 17),
                        ),
                      ],
                    ),

                    /// NOTIFICATION ICON
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,

                          MaterialPageRoute(
                            builder: (_) => const NotificationScreen(),
                          ),
                        );
                      },

                      child: Container(
                        height: 60,
                        width: 60,

                        decoration: BoxDecoration(
                          color: const Color(0xFF111111),

                          borderRadius: BorderRadius.circular(18),

                          border: Border.all(color: Colors.white10),

                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.4),

                              blurRadius: 10,

                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),

                        child: const Icon(
                          Icons.notifications_none_rounded,
                          color: Colors.amber,
                          size: 30,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 35),

                /// SEARCH BAR
                Container(
                  height: 65,

                  decoration: BoxDecoration(
                    color: const Color(0xFF101010),

                    borderRadius: BorderRadius.circular(18),

                    border: Border.all(color: Colors.white10),
                  ),

                  child: const TextField(
                    style: TextStyle(color: Colors.white),

                    decoration: InputDecoration(
                      border: InputBorder.none,

                      prefixIcon: Icon(
                        Icons.search,
                        color: Colors.amber,
                        size: 28,
                      ),

                      hintText: "Search wash centers...",

                      hintStyle: TextStyle(color: Colors.white38, fontSize: 16),
                    ),
                  ),
                ),

                const SizedBox(height: 40),

                /// CATEGORIES
                const Text(
                  "Categories",

                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 22),

                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,

                  child: Row(
                    children: [
                      CategoryCard(
                        icon: Icons.local_car_wash,
                        title: "Car Wash",
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const CategoryWashScreen(
                                category: "Car Wash",
                              ),
                            ),
                          );
                        },
                      ),

                      const SizedBox(width: 18),

                      CategoryCard(
                        icon: Icons.two_wheeler,
                        title: "Bike Wash",
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const CategoryWashScreen(
                                category: "Bike Wash",
                              ),
                            ),
                          );
                        },
                      ),

                      const SizedBox(width: 18),

                      CategoryCard(
                        icon: Icons.cleaning_services,
                        title: "Interior",
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const CategoryWashScreen(
                                category: "Car Wash",
                              ),
                            ),
                          );
                        },
                      ),

                      const SizedBox(width: 18),

                      CategoryCard(
                        icon: Icons.auto_fix_high,
                        title: "Detailing",
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const CategoryWashScreen(
                                category: "Detailing",
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 45),

                /// WASH CENTERS TITLE
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,

                  children: [
                    const Text(
                      "Nearby Wash Centers",

                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,

                          MaterialPageRoute(
                            builder: (_) => const AllWashCentersScreen(),
                          ),
                        );
                      },

                      child: const Text(
                        "See all",

                        style: TextStyle(
                          color: Colors.amber,
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                /// WASH CENTER CARDS
                SizedBox(
                  height: 380,

                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,

                    itemCount: washCenters.length,

                    itemBuilder: (context, index) {
                      final wash = washCenters[index];

                      return WashCard(
                        image: wash["image"]!,
                        title: wash["title"]!,
                        rating: wash["rating"]!,
                        distance: wash["distance"]!,
                        offer: wash["offer"]!,
                        basicPrice: wash["basicPrice"]!,
                        premiumPrice: wash["premiumPrice"]!,
                      );
                    },
                  ),
                ),

                const SizedBox(height: 40),

                /// POPULAR SERVICES
                const Text(
                  "Popular Services",

                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 20),

                serviceTile(
                  title: "Premium Foam Wash",

                  price: "₹499",

                  icon: Icons.local_car_wash,
                ),

                serviceTile(
                  title: "Interior Cleaning",

                  price: "₹799",

                  icon: Icons.cleaning_services,
                ),

                const SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget serviceTile({
    required String title,

    required String price,

    required IconData icon,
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
              color: Colors.amber.withOpacity(0.12),

              borderRadius: BorderRadius.circular(16),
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
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                const SizedBox(height: 6),

                Text(
                  price,

                  style: const TextStyle(
                    color: Colors.amber,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),

          const Icon(Icons.arrow_forward_ios, color: Colors.white54, size: 18),
        ],
      ),
    );
  }
}
