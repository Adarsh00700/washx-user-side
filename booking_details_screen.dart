import 'package:flutter/material.dart';
import 'booking_payment_screen.dart';

class BookingDetailsScreen extends StatefulWidget {
  final String centerName;
  final String image;
  final String packageName;
  final String price;

  const BookingDetailsScreen({
    super.key,
    required this.centerName,
    required this.image,
    required this.packageName,
    required this.price,
  });

  @override
  State<BookingDetailsScreen> createState() => _BookingDetailsScreenState();
}

class _BookingDetailsScreenState extends State<BookingDetailsScreen> {
  int selectedDate = 0;
  int selectedTime = 0;

  final List<Map<String, String>> dates = [
    {"day": "Mon", "date": "20"},
    {"day": "Tue", "date": "21"},
    {"day": "Wed", "date": "22"},
    {"day": "Thu", "date": "23"},
    {"day": "Fri", "date": "24"},
  ];

  final List<String> times = [
    "09:00 AM",
    "11:00 AM",
    "01:00 PM",
    "03:00 PM",
    "05:00 PM",
    "07:00 PM",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        title: const Text(
          "Booking Details",
          style: TextStyle(color: Colors.white),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            Container(
              height: 220,
              width: double.infinity,

              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),

                image: DecorationImage(
                  image: NetworkImage(widget.image),
                  fit: BoxFit.cover,
                ),
              ),
            ),

            const SizedBox(height: 20),

            Text(
              widget.centerName,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Text(
              widget.packageName,
              style: const TextStyle(color: Colors.amber, fontSize: 18),
            ),

            const SizedBox(height: 30),

            const Text(
              "Select Date",
              style: TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            SizedBox(
              height: 90,

              child: ListView.builder(
                scrollDirection: Axis.horizontal,

                itemCount: dates.length,

                itemBuilder: (context, index) {
                  bool selected = selectedDate == index;

                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedDate = index;
                      });
                    },

                    child: Container(
                      width: 70,

                      margin: const EdgeInsets.only(right: 10),

                      decoration: BoxDecoration(
                        color: selected
                            ? Colors.amber
                            : const Color(0xFF111111),

                        borderRadius: BorderRadius.circular(16),
                      ),

                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,

                        children: [
                          Text(
                            dates[index]["day"]!,
                            style: TextStyle(
                              color: selected ? Colors.black : Colors.white70,
                            ),
                          ),

                          const SizedBox(height: 5),

                          Text(
                            dates[index]["date"]!,

                            style: TextStyle(
                              color: selected ? Colors.black : Colors.white,

                              fontSize: 24,

                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 30),

            const Text(
              "Select Time",
              style: TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            GridView.builder(
              shrinkWrap: true,

              physics: const NeverScrollableScrollPhysics(),

              itemCount: times.length,

              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                childAspectRatio: 2.3,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
              ),

              itemBuilder: (context, index) {
                bool selected = selectedTime == index;

                return GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedTime = index;
                    });
                  },

                  child: Container(
                    decoration: BoxDecoration(
                      color: selected ? Colors.amber : const Color(0xFF111111),

                      borderRadius: BorderRadius.circular(14),
                    ),

                    child: Center(
                      child: Text(
                        times[index],

                        style: TextStyle(
                          color: selected ? Colors.black : Colors.white,

                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),

            const SizedBox(height: 40),

            SizedBox(
              width: double.infinity,
              height: 60,

              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.amber),

                onPressed: () {
                  Navigator.push(
                    context,

                    MaterialPageRoute(
                      builder: (_) => BookingPaymentScreen(
                        centerName: widget.centerName,

                        packageName: widget.packageName,

                        price: widget.price,

                        date:
                            "${dates[selectedDate]["day"]} ${dates[selectedDate]["date"]}",

                        time: times[selectedTime],

                        vehicle:
                            widget.packageName.toLowerCase().contains("bike")
                            ? "Bike"
                            : "Car",
                      ),
                    ),
                  );
                },

                child: const Text(
                  "Continue To Payment",
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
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
