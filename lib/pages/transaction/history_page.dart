import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../../services/transaction_service.dart';

class HistoryPage extends StatelessWidget {
  HistoryPage({super.key});

  final transactionService = TransactionService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Riwayat Transaksi")),

      body: StreamBuilder<QuerySnapshot>(
        stream: transactionService.getTransactions(),

        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final docs = snapshot.data!.docs;

          if (docs.isEmpty) {
            return const Center(child: Text("Belum ada transaksi"));
          }

          return ListView.builder(
            itemCount: docs.length,

            itemBuilder: (context, index) {
              final data = docs[index];

              return Card(
                margin: const EdgeInsets.all(10),

                child: ListTile(
                  leading: const Icon(Icons.receipt),

                  title: Text("Rp ${data['total']}"),

                  subtitle: Text(data['createdAt'].toDate().toString()),

                  trailing: IconButton(
                    icon: const Icon(Icons.delete),

                    onPressed: () {
                      transactionService.deleteTransaction(data.id);
                    },
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
