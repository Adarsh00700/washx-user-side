import 'package:flutter/material.dart';

class TransactionScreen extends StatelessWidget {
  final List<Map<String, dynamic>> transactions;

  const TransactionScreen({super.key, required this.transactions});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      appBar: AppBar(
        backgroundColor: Colors.black,

        title: const Text(
          "Transactions",

          style: TextStyle(color: Colors.white),
        ),
      ),

      body: ListView.builder(
        padding: const EdgeInsets.all(20),

        itemCount: transactions.length,

        itemBuilder: (context, index) {
          final transaction = transactions[index];

          return Container(
            margin: const EdgeInsets.only(bottom: 18),

            padding: const EdgeInsets.all(18),

            decoration: BoxDecoration(
              color: const Color(0xFF151515),

              borderRadius: BorderRadius.circular(22),
            ),

            child: Row(
              children: [
                const Icon(Icons.receipt_long, color: Colors.amber, size: 30),

                const SizedBox(width: 15),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      Text(
                        transaction["title"],

                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 5),

                      Text(
                        transaction["date"],

                        style: const TextStyle(color: Colors.white54),
                      ),
                    ],
                  ),
                ),

                Text(
                  transaction["amount"],

                  style: TextStyle(
                    color: transaction["amount"].contains("+")
                        ? Colors.green
                        : Colors.red,

                    fontWeight: FontWeight.bold,

                    fontSize: 18,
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
