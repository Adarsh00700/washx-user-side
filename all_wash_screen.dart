import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'wash_details_screen.dart';

class AllWashCentersScreen extends StatelessWidget {
  const AllWashCentersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final favoriteBox = Hive.box('favorites');

    final washCenters = [
      {
        "name": "Shine Auto Wash",
        "image": "https://images.unsplash.com/photo-1492144534655-ae79c964c9d7",
        "rating": "4.8",
        "distance": "1.2 km",
        "service": "Premium Foam Wash",
        "price": "₹499",
      },
      {
        "name": "Crystal Clean",
        "image": "https://images.unsplash.com/photo-1503376780353-7e6692767b70",
        "rating": "4.9",
        "distance": "2.3 km",
        "service": "Interior Cleaning",
        "price": "₹699",
      },
      {
        "name": "Royal Wash",
        "image": "https://images.unsplash.com/photo-1544636331-e26879cd4d9b",
        "rating": "4.7",
        "distance": "3.1 km",
        "service": "Exterior Wash",
        "price": "₹399",
      },
      {
        "name": "Speed Car Spa",
        "image": "https://images.unsplash.com/photo-1552519507-da3b142c6e3d",
        "rating": "4.6",
        "distance": "1.8 km",
        "service": "Full Detailing",
        "price": "₹799",
      },
      {
        "name": "Elite Detailing",
        "image": "https://images.unsplash.com/photo-1502877338535-766e1452684a",
        "rating": "4.9",
        "distance": "5.2 km",
        "service": "Ceramic Coating",
        "price": "₹999",
      },
    ];

    return Scaffold(
      backgroundColor: Colors.black,

      appBar: AppBar(
        backgroundColor: Colors.black,
        centerTitle: true,
        title: const Text(
          "All Wash Centers",
          style: TextStyle(color: Colors.white),
        ),
      ),

      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: washCenters.length,

        itemBuilder: (context, index) {
          final wash = washCenters[index];

          bool isFavorite = favoriteBox.containsKey(wash["name"]);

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

                  child: Stack(
                    children: [
                      Image.network(
                        wash["image"]!,
                        height: 220,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),

                      Positioned(
                        top: 12,
                        right: 12,

                        child: CircleAvatar(
                          backgroundColor: Colors.black54,

                          child: IconButton(
                            icon: Icon(
                              isFavorite
                                  ? Icons.favorite
                                  : Icons.favorite_border,

                              color: Colors.red,
                            ),

                            onPressed: () {
                              if (isFavorite) {
                                favoriteBox.delete(wash["name"]);

                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    backgroundColor: Colors.red,
                                    content: Text(
                                      "${wash["name"]} removed from favorites",
                                    ),
                                  ),
                                );
                              } else {
                                favoriteBox.put(wash["name"], wash);

                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    backgroundColor: Colors.green,
                                    content: Text(
                                      "${wash["name"]} added to favorites",
                                    ),
                                  ),
                                );
                              }

                              (context as Element).markNeedsBuild();
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.all(16),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              wash["name"]!,

                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),

                          const Icon(Icons.star, color: Colors.amber),

                          const SizedBox(width: 4),

                          Text(
                            wash["rating"]!,

                            style: const TextStyle(color: Colors.white),
                          ),
                        ],
                      ),

                      const SizedBox(height: 10),

                      Row(
                        children: [
                          const Icon(
                            Icons.location_on,
                            color: Colors.amber,
                            size: 18,
                          ),

                          const SizedBox(width: 5),

                          Text(
                            wash["distance"]!,

                            style: const TextStyle(color: Colors.white70),
                          ),
                        ],
                      ),

                      const SizedBox(height: 10),

                      Row(
                        children: [
                          const Icon(
                            Icons.local_car_wash,
                            color: Colors.amber,
                            size: 18,
                          ),

                          const SizedBox(width: 5),

                          Text(
                            wash["service"]!,

                            style: const TextStyle(color: Colors.white70),
                          ),
                        ],
                      ),

                      const SizedBox(height: 15),

                      Row(
                        children: [
                          Text(
                            wash["price"]!,

                            style: const TextStyle(
                              color: Colors.amber,
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const Spacer(),

                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.amber,
                            ),

                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => WashDetailsScreen(
                                    centerName: wash["name"]!,
                                    image: wash["image"]!,
                                    rating: wash["rating"]!,
                                    distance: wash["distance"]!,
                                    basicPrice: "299",
                                    premiumPrice: "499",
                                  ),
                                ),
                              );
                            },

                            child: const Text(
                              "Book Now",
                              style: TextStyle(
                                color: Colors.black,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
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
