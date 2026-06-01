import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

class FavoriteScreen extends StatelessWidget {
  const FavoriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final favoritesBox = Hive.box('favorites');

    return Scaffold(
      backgroundColor: Colors.black,

      appBar: AppBar(
        backgroundColor: Colors.black,
        title: const Text(
          "Favorite Wash Centers",
          style: TextStyle(color: Colors.white),
        ),
      ),

      body: ValueListenableBuilder(
        valueListenable: favoritesBox.listenable(),

        builder: (context, box, child) {
          final favorites = box.values.toList();

          if (favorites.isEmpty) {
            return const Center(
              child: Text(
                "No Favorite Wash Centers ❤️",
                style: TextStyle(color: Colors.white, fontSize: 20),
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: favorites.length,

            itemBuilder: (context, index) {
              final wash = favorites[index];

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
                        wash["image"],
                        height: 200,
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
                            wash["name"] ?? wash["title"],

                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 10),

                          Text(
                            "⭐ ${wash["rating"]}",
                            style: const TextStyle(
                              color: Colors.amber,
                              fontSize: 16,
                            ),
                          ),

                          const SizedBox(height: 10),

                          Text(
                            wash["distance"] ?? "",
                            style: const TextStyle(color: Colors.white70),
                          ),

                          const SizedBox(height: 15),

                          Row(
                            children: [
                              ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.amber,
                                ),

                                onPressed: () {},

                                child: const Text(
                                  "Book Now",
                                  style: TextStyle(color: Colors.black),
                                ),
                              ),

                              const Spacer(),

                              IconButton(
                                onPressed: () {
                                  favoritesBox.delete(
                                    wash["name"] ?? wash["title"],
                                  );
                                },

                                icon: const Icon(
                                  Icons.favorite,
                                  color: Colors.red,
                                  size: 30,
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
          );
        },
      ),
    );
  }
}
