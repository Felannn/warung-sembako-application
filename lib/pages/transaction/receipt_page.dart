import 'package:flutter/material.dart';

import '../../config/app_color.dart';

class ReceiptPage extends StatelessWidget {
  final List<Map<String, dynamic>> items;
  final int total;
  final String transactionId;
  final DateTime date;

  const ReceiptPage({
    super.key,
    required this.items,
    required this.total,
    required this.transactionId,
    required this.date,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        title: const Text("Struk Transaksi"),
        backgroundColor: AppColor.primary,
      ),

      body: Center(
        child: Container(
          margin: const EdgeInsets.all(20),
          padding: const EdgeInsets.all(20),
          width: double.infinity,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
          ),

          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                "WARUNG SEMBAKO",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 5),

              Text("ID: $transactionId", style: const TextStyle(fontSize: 12)),

              const SizedBox(height: 5),

              Text(
                "${date.day}-${date.month}-${date.year} ${date.hour}:${date.minute}",
                style: const TextStyle(fontSize: 12),
              ),

              const Divider(height: 30),

              // ITEMS
              Column(
                children: items.map((item) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 5),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            item['name'],
                            style: const TextStyle(fontSize: 14),
                          ),
                        ),

                        Text("${item['qty']}x"),

                        const SizedBox(width: 10),

                        Text(
                          "Rp ${(item['price'] * item['qty'])}",
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),

              const Divider(height: 30),

              // TOTAL
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "TOTAL",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    "Rp $total",
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.green,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 30),

              const Text(
                "Terima kasih sudah belanja 🙏",
                style: TextStyle(fontSize: 12),
              ),

              const SizedBox(height: 20),

              ElevatedButton(
                onPressed: () {
                  Navigator.popUntil(context, (route) => route.isFirst);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColor.primary,
                  minimumSize: const Size(double.infinity, 50),
                ),
                child: const Text("Selesai"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
