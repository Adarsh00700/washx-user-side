import 'package:flutter/material.dart';

import 'transaction_screen.dart';

class WalletScreen extends StatefulWidget {
  const WalletScreen({super.key});

  @override
  State<WalletScreen> createState() => _WalletScreenState();
}

class _WalletScreenState extends State<WalletScreen> {
  double walletBalance = 900;

  List<Map<String, dynamic>> transactions = [
    {
      "title": "Refund from Cancelled Booking",

      "amount": "+₹900",

      "date": "Today",
    },

    {"title": "Premium Wash Payment", "amount": "-₹499", "date": "Yesterday"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      appBar: AppBar(
        backgroundColor: Colors.black,

        elevation: 0,

        title: const Text(
          "My Wallet",

          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            /// WALLET CARD
            Container(
              width: double.infinity,

              padding: const EdgeInsets.all(25),

              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Colors.amber, Color(0xFFFFD54F)],
                ),

                borderRadius: BorderRadius.circular(30),
              ),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  const Text(
                    "Available Balance",

                    style: TextStyle(color: Colors.black54, fontSize: 18),
                  ),

                  const SizedBox(height: 15),

                  Text(
                    "₹${walletBalance.toStringAsFixed(0)}",

                    style: const TextStyle(
                      color: Colors.black,
                      fontSize: 42,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 20),

                  Row(
                    children: [
                      walletButton(icon: Icons.add, title: "Add Money"),

                      const SizedBox(width: 15),

                      walletButton(icon: Icons.history, title: "History"),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 40),

            /// RECENT TRANSACTIONS
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,

              children: [
                const Text(
                  "Recent Transactions",

                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,

                      MaterialPageRoute(
                        builder: (_) =>
                            TransactionScreen(transactions: transactions),
                      ),
                    );
                  },

                  child: const Text(
                    "See All",

                    style: TextStyle(color: Colors.amber),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 15),

            Expanded(
              child: ListView.builder(
                itemCount: transactions.length,

                itemBuilder: (context, index) {
                  final transaction = transactions[index];

                  return transactionCard(
                    title: transaction["title"],

                    amount: transaction["amount"],

                    date: transaction["date"],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget walletButton({required IconData icon, required String title}) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14),

        decoration: BoxDecoration(
          color: Colors.black,

          borderRadius: BorderRadius.circular(18),
        ),

        child: Column(
          children: [
            Icon(icon, color: Colors.amber),

            const SizedBox(height: 5),

            Text(title, style: const TextStyle(color: Colors.white)),
          ],
        ),
      ),
    );
  }

  Widget transactionCard({
    required String title,

    required String amount,

    required String date,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 18),

      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(
        color: const Color(0xFF151515),

        borderRadius: BorderRadius.circular(22),
      ),

      child: Row(
        children: [
          Container(
            height: 55,
            width: 55,

            decoration: BoxDecoration(
              color: Colors.amber.withOpacity(0.15),

              borderRadius: BorderRadius.circular(16),
            ),

            child: const Icon(
              Icons.account_balance_wallet,
              color: Colors.amber,
            ),
          ),

          const SizedBox(width: 16),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Text(
                  title,

                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 5),

                Text(date, style: const TextStyle(color: Colors.white54)),
              ],
            ),
          ),

          Text(
            amount,

            style: TextStyle(
              color: amount.contains("+") ? Colors.green : Colors.red,

              fontSize: 18,

              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
