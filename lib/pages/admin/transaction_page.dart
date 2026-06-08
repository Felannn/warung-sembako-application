import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class TransactionPage extends StatelessWidget {
  const TransactionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Data Transaksi")),

      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection("transactions")
            .orderBy("createdAt", descending: true)
            .snapshots(),

        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final transactions = snapshot.data!.docs;

          if (transactions.isEmpty) {
            return const Center(child: Text("Belum ada transaksi"));
          }

          return ListView.builder(
            itemCount: transactions.length,

            itemBuilder: (context, index) {
              final trx = transactions[index];

              final items = trx["items"] as List<dynamic>;

              final total = trx["total"] ?? 0;

              return Card(
                margin: const EdgeInsets.all(10),

                child: ExpansionTile(
                  leading: const Icon(Icons.receipt_long),

                  title: Text(
                    "Rp $total",
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),

                  subtitle: Text(
                    trx.id,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),

                  children: [
                    ...items.map((item) {
                      return ListTile(
                        title: Text(item["name"]),

                        subtitle: Text("Qty : ${item["qty"]}"),

                        trailing: Text("Rp ${item["price"]}"),
                      );
                    }),

                    const Divider(),

                    Padding(
                      padding: const EdgeInsets.all(12),

                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,

                        children: [
                          const Text(
                            "TOTAL",
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),

                          Text(
                            "Rp $total",
                            style: const TextStyle(
                              color: Colors.green,
                              fontWeight: FontWeight.bold,
                            ),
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
