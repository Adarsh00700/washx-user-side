import 'package:flutter/material.dart';

class OfferScreen extends StatelessWidget {
  const OfferScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(18),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                /// TOP BAR
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,

                  children: [
                    GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                      },

                      child: Container(
                        height: 52,
                        width: 52,

                        decoration: BoxDecoration(
                          color: const Color(0xFF111111),

                          borderRadius: BorderRadius.circular(18),
                        ),

                        child: const Icon(
                          Icons.arrow_back_ios_new,
                          color: Colors.white,
                        ),
                      ),
                    ),

                    const Text(
                      "OFFERS",

                      style: TextStyle(
                        color: Colors.amber,
                        fontSize: 34,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const Icon(
                      Icons.local_offer,
                      color: Colors.amber,
                      size: 30,
                    ),
                  ],
                ),

                const SizedBox(height: 28),

                /// MAIN BANNER
                Container(
                  height: 290,
                  width: double.infinity,

                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(30),

                    image: const DecorationImage(
                      image: NetworkImage(
                        "https://images.unsplash.com/photo-1492144534655-ae79c964c9d7",
                      ),

                      fit: BoxFit.cover,
                    ),
                  ),

                  child: Container(
                    padding: const EdgeInsets.all(22),

                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),

                      gradient: LinearGradient(
                        colors: [
                          Colors.black.withOpacity(0.88),

                          Colors.black.withOpacity(0.25),
                        ],

                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight,
                      ),
                    ),

                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [
                        /// LIMITED TIME
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 7,
                          ),

                          decoration: BoxDecoration(
                            color: Colors.amber.withOpacity(0.22),

                            borderRadius: BorderRadius.circular(30),
                          ),

                          child: const Text(
                            "LIMITED TIME",

                            style: TextStyle(
                              color: Colors.amber,
                              fontWeight: FontWeight.bold,
                              fontSize: 13,
                            ),
                          ),
                        ),

                        const SizedBox(height: 18),

                        /// TITLE
                        const Text(
                          "MEGA WASH",

                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 38,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 12),

                        /// SUBTITLE
                        const Text(
                          "Get up to 50% OFF\non Premium Services",

                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 18,
                            height: 1.5,
                          ),
                        ),

                        const Spacer(),

                        /// BUTTON
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.amber,

                            padding: const EdgeInsets.symmetric(
                              horizontal: 28,
                              vertical: 15,
                            ),

                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(28),
                            ),
                          ),

                          onPressed: () {},

                          child: const Row(
                            mainAxisSize: MainAxisSize.min,

                            children: [
                              Text(
                                "Book Now",

                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),

                              SizedBox(width: 8),

                              Icon(Icons.arrow_forward, color: Colors.black),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 38),

                /// TITLE
                const Text(
                  "Best Offers",

                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 24),

                /// OFFER CARD 1
                offerCard(
                  title: "Premium Wash",

                  subtitle: "Complete interior & exterior cleaning",

                  discount: "50%",

                  validTill: "30 Apr",

                  icon: Icons.local_car_wash,
                ),

                /// OFFER CARD 2
                offerCard(
                  title: "Bike Wash",

                  subtitle: "Deep cleaning & polishing for bikes",

                  discount: "30%",

                  validTill: "25 Apr",

                  icon: Icons.two_wheeler,
                ),

                /// OFFER CARD 3
                offerCard(
                  title: "Ceramic Coating",

                  subtitle: "Long lasting paint protection",

                  discount: "40%",

                  validTill: "10 May",

                  icon: Icons.auto_fix_high,
                ),

                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget offerCard({
    required String title,

    required String subtitle,

    required String discount,

    required String validTill,

    required IconData icon,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 22),

      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(
        color: const Color(0xFF151515),

        borderRadius: BorderRadius.circular(24),

        border: Border.all(color: Colors.white10),
      ),

      child: Row(
        children: [
          /// ICON BOX
          Container(
            height: 75,
            width: 75,

            decoration: BoxDecoration(
              color: Colors.amber.withOpacity(0.15),

              borderRadius: BorderRadius.circular(22),
            ),

            child: Icon(icon, color: Colors.amber, size: 36),
          ),

          const SizedBox(width: 18),

          /// TEXT SECTION
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Text(
                  title,

                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 8),

                Text(
                  subtitle,

                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 14,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 10),

          /// DISCOUNT
          Column(
            children: [
              Text(
                discount,

                style: const TextStyle(
                  color: Colors.amber,
                  fontSize: 38,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const Text(
                "OFF",

                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 8),

              Text(
                "Valid till\n$validTill",

                textAlign: TextAlign.center,

                style: const TextStyle(color: Colors.white54, fontSize: 12),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
