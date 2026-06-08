import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

import '../../config/app_color.dart';
import '../../widgets/report_card.dart';

class DailyReportPage extends StatelessWidget {
  const DailyReportPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.background,

      appBar: AppBar(
        backgroundColor: AppColor.primary,
        title: const Text(
          "Laporan Harian",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),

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

          int totalPendapatan = 0;

          for (var trx in transactions) {
            totalPendapatan += (trx["total"] ?? 0) as int;
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(20),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                // HEADER
                Container(
                  padding: const EdgeInsets.all(18),

                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),

                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),

                        decoration: BoxDecoration(
                          color: AppColor.primary.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(14),
                        ),

                        child: const Icon(
                          Icons.calendar_month,
                          color: AppColor.primary,
                        ),
                      ),

                      const SizedBox(width: 15),

                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,

                          children: [
                            const Text(
                              "Laporan Hari Ini",
                              style: TextStyle(color: Colors.grey),
                            ),

                            const SizedBox(height: 5),

                            Text(
                              DateTime.now().toString().substring(0, 10),

                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 25),

                // REPORT CARD
                Row(
                  children: [
                    Expanded(
                      child: ReportCard(
                        title: "Pendapatan",
                        total: "Rp $totalPendapatan",
                        icon: Icons.attach_money,
                      ),
                    ),

                    const SizedBox(width: 15),

                    Expanded(
                      child: ReportCard(
                        title: "Transaksi",
                        total: transactions.length.toString(),
                        icon: Icons.receipt_long,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 15),

                Row(
                  children: [
                    Expanded(
                      child: ReportCard(
                        title: "Produk Terjual",
                        total: transactions.length.toString(),
                        icon: Icons.inventory_2,
                      ),
                    ),

                    const SizedBox(width: 15),

                    const Expanded(
                      child: ReportCard(
                        title: "Pelanggan",
                        total: "-",
                        icon: Icons.people,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 30),

                const Text(
                  "Riwayat Transaksi",
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 20),

                ListView.builder(
                  itemCount: transactions.length,

                  shrinkWrap: true,

                  physics: const NeverScrollableScrollPhysics(),

                  itemBuilder: (context, index) {
                    final trx = transactions[index];

                    final total = trx["total"];

                    return Container(
                      margin: const EdgeInsets.only(bottom: 15),

                      padding: const EdgeInsets.all(18),

                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                      ),

                      child: Row(
                        children: [
                          Container(
                            height: 55,
                            width: 55,

                            decoration: BoxDecoration(
                              color: AppColor.primary.withOpacity(0.1),

                              borderRadius: BorderRadius.circular(14),
                            ),

                            child: const Icon(
                              Icons.receipt_long,
                              color: AppColor.primary,
                            ),
                          ),

                          const SizedBox(width: 15),

                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,

                              children: [
                                Text(
                                  "Transaksi #${index + 1}",

                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),

                                const SizedBox(height: 5),

                                Text(
                                  trx.id,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,

                                  style: const TextStyle(color: Colors.grey),
                                ),
                              ],
                            ),
                          ),

                          Text(
                            "Rp $total",

                            style: const TextStyle(
                              color: Colors.green,
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),

                const SizedBox(height: 100),
              ],
            ),
          );
        },
      ),
    );
  }
}
