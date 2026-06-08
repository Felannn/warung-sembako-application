import 'package:flutter/material.dart';

import '../transaction/receipt_page.dart';

class PaymentPage extends StatefulWidget {
  final List<Map<String, dynamic>> items;
  final int total;
  const PaymentPage({super.key, required this.items, required this.total});

  @override
  State<PaymentPage> createState() => _PaymentPageState();
}

class _PaymentPageState extends State<PaymentPage> {
  final moneyC = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Pembayaran")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Text(
              "Total : Rp ${widget.total}",
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: moneyC,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Nominal Bayar",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                child: const Text("Bayar"),
                onPressed: () {
                  int money = int.tryParse(moneyC.text) ?? 0;

                  if (money < widget.total) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Uang kurang")),
                    );

                    return;
                  }

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ReceiptPage(
                        items: widget.items,
                        total: widget.total,
                        transactionId: DateTime.now().millisecondsSinceEpoch
                            .toString(),
                        date: DateTime.now(),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
