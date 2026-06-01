import 'package:flutter/material.dart';

import 'wash_details_screen.dart';
import 'bike_wash_details_screen.dart';

class CategoryWashScreen extends StatelessWidget {
  final String category;

  const CategoryWashScreen({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> washCenters = [
      // CAR WASH
      {
        "category": "Car Wash",
        "name": "Shine Auto Wash",
        "image": "https://images.unsplash.com/photo-1492144534655-ae79c964c9d7",
        "rating": "4.8",
        "distance": "1.2 km",
        "service": "Premium Foam Wash",
        "price": "₹499",
        "basicPrice": "299",
        "premiumPrice": "499",
      },

      {
        "category": "Car Wash",
        "name": "Crystal Clean",
        "image": "https://images.unsplash.com/photo-1503376780353-7e6692767b70",
        "rating": "4.9",
        "distance": "2.3 km",
        "service": "Interior Cleaning",
        "price": "₹699",
        "basicPrice": "299",
        "premiumPrice": "499",
      },
      //bike
      {
        "category": "Bike Wash",
        "name": "Bike Shine Hub",
        "image": "https://images.unsplash.com/photo-1558981806-ec527fa84c39",
        "rating": "4.7",
        "distance": "1.5 km",
        "service": "Bike Foam Wash",
        "price": "₹149",
        "basicPrice": "149",
        "premiumPrice": "249",
      },

      {
        "category": "Bike Wash",
        "name": "Rapid Bike Spa",
        "image": "https://images.unsplash.com/photo-1517846693594-1567da72af75",
        "rating": "4.8",
        "distance": "2.1 km",
        "service": "Bike Premium Wash",
        "price": "₹149",
        "basicPrice": "149",
        "premiumPrice": "249",
      },

      // DETAILING
      {
        "category": "Detailing",
        "name": "Elite Detailing",
        "image": "https://images.unsplash.com/photo-1502877338535-766e1452684a",
        "rating": "4.9",
        "distance": "5.2 km",
        "service": "Ceramic Coating",
        "price": "₹999",
        "basicPrice": "899",
        "premiumPrice": "1299",
      },

      {
        "category": "Detailing",
        "name": "Royal Detail Studio",
        "image": "https://images.unsplash.com/photo-1544636331-e26879cd4d9b",
        "rating": "4.8",
        "distance": "4.8 km",
        "service": "Premium Detailing",
        "price": "₹899",
        "basicPrice": "899",
        "premiumPrice": "1299",
      },
    ];

    final filteredCenters = washCenters
        .where((center) => center["category"] == category)
        .toList();

    return Scaffold(
      backgroundColor: Colors.black,

      appBar: AppBar(
        backgroundColor: Colors.black,
        title: Text(category, style: const TextStyle(color: Colors.white)),
      ),

      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: filteredCenters.length,

        itemBuilder: (context, index) {
          final wash = filteredCenters[index];

          return Container(
            margin: const EdgeInsets.only(bottom: 20),

            decoration: BoxDecoration(
              color: const Color(0xFF151515),
              borderRadius: BorderRadius.circular(20),
            ),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20),
                  ),

                  child: Image.network(
                    wash["image"]!,
                    height: 220,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.all(16),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      Text(
                        wash["name"]!,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 10),

                      Text(
                        wash["service"]!,
                        style: const TextStyle(color: Colors.white70),
                      ),

                      const SizedBox(height: 10),

                      Row(
                        children: [
                          const Icon(Icons.star, color: Colors.amber),

                          const SizedBox(width: 5),

                          Text(
                            wash["rating"]!,
                            style: const TextStyle(color: Colors.white),
                          ),

                          const Spacer(),

                          Text(
                            wash["price"]!,
                            style: const TextStyle(
                              color: Colors.amber,
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 15),

                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.amber,
                          ),

                          onPressed: () {
                            if (wash["category"] == "Bike Wash") {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => BikeWashDetailsScreen(
                                    centerName: wash["name"]!,
                                    image: wash["image"]!,
                                    rating: wash["rating"]!,
                                    distance: wash["distance"]!,
                                  ),
                                ),
                              );
                            } else {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => WashDetailsScreen(
                                    centerName: wash["name"]!,
                                    image: wash["image"]!,
                                    rating: wash["rating"]!,
                                    distance: wash["distance"]!,
                                    basicPrice: wash["basicPrice"]!,
                                    premiumPrice: wash["premiumPrice"]!,
                                  ),
                                ),
                              );
                            }
                          },

                          child: const Text(
                            "Book Now",
                            style: TextStyle(color: Colors.black),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
