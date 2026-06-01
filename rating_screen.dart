import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

class RatingScreen extends StatefulWidget {
  final String centerName;

  const RatingScreen({super.key, required this.centerName});

  @override
  State<RatingScreen> createState() => _RatingScreenState();
}

class _RatingScreenState extends State<RatingScreen> {
  int selectedRating = 0;

  final TextEditingController reviewController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,

        title: const Text(
          "Rate Your Experience",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [
            const SizedBox(height: 20),

            const Icon(Icons.star, color: Colors.amber, size: 80),

            const SizedBox(height: 20),

            Text(
              widget.centerName,
              textAlign: TextAlign.center,

              style: const TextStyle(
                color: Colors.white,
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            const Text(
              "How was your wash experience?",
              textAlign: TextAlign.center,

              style: TextStyle(color: Colors.white70, fontSize: 16),
            ),

            const SizedBox(height: 35),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,

              children: List.generate(5, (index) {
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedRating = index + 1;
                    });
                  },

                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),

                    child: Icon(
                      Icons.star,

                      size: 45,

                      color: index < selectedRating
                          ? Colors.amber
                          : Colors.grey,
                    ),
                  ),
                );
              }),
            ),

            const SizedBox(height: 35),

            TextField(
              controller: reviewController,
              maxLines: 5,

              style: const TextStyle(color: Colors.white),

              decoration: InputDecoration(
                hintText: "Write your review here...",

                hintStyle: const TextStyle(color: Colors.white54),

                filled: true,
                fillColor: const Color(0xFF111111),

                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18),

                  borderSide: BorderSide.none,
                ),
              ),
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              height: 55,

              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.amber,

                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                ),

                onPressed: () async {
                  if (selectedRating == 0) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Please select rating")),
                    );

                    return;
                  }

                  final reviewsBox = Hive.box('reviews');

                  String currentUser = Hive.box('users')
                      .get('currentUser', defaultValue: 'adarsh@gmail.com')
                      .toString();

                  await reviewsBox.add({
                    "center": widget.centerName,
                    "user": currentUser,
                    "rating": selectedRating,
                    "review": reviewController.text.trim(),
                    "date": DateTime.now().toString(),
                  });

                  if (mounted) {
                    showDialog(
                      context: context,

                      builder: (_) => AlertDialog(
                        backgroundColor: Colors.black,

                        title: const Text(
                          "Thank You ⭐",
                          style: TextStyle(color: Colors.white),
                        ),

                        content: const Text(
                          "Your review has been submitted successfully.",
                          style: TextStyle(color: Colors.white70),
                        ),

                        actions: [
                          TextButton(
                            onPressed: () {
                              Navigator.pop(context);

                              Navigator.pop(context);
                            },

                            child: const Text("OK"),
                          ),
                        ],
                      ),
                    );
                  }
                },

                child: const Text(
                  "Submit Review",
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
    );
  }
}
