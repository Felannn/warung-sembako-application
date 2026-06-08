import 'package:flutter/material.dart';

import '../../models/product_model.dart';
import '../../services/firestore_service.dart';
import '../../services/transaction_service.dart';
import '../transaction/receipt_page.dart';
import '../../services/auth_service.dart';
import '../auth/login_page.dart';

class CashierPage extends StatefulWidget {
  const CashierPage({super.key});

  @override
  State<CashierPage> createState() => _CashierPageState();
}

class _CashierPageState extends State<CashierPage> {
  final List<Map<String, dynamic>> cart = [];

  final transactionService = TransactionService();

  void addToCart(ProductModel product) {
    setState(() {
      final index = cart.indexWhere((item) => item['name'] == product.name);

      if (index != -1) {
        cart[index]['qty'] += 1;
      } else {
        cart.add({
          'id': product.id,
          'name': product.name,
          'price': int.parse(product.price.replaceAll(RegExp(r'[^0-9]'), '')),
          'qty': 1,
        });
      }
    });
  }

  void increase(int index) {
    setState(() {
      cart[index]['qty']++;
    });
  }

  void decrease(int index) {
    setState(() {
      if (cart[index]['qty'] > 1) {
        cart[index]['qty']--;
      } else {
        cart.removeAt(index);
      }
    });
  }

  int get total {
    return cart.fold<int>(
      0,
      (sum, item) => sum + ((item['price'] as int) * (item['qty'] as int)),
    );
  }

  Future<void> checkout() async {
    if (cart.isEmpty) return;

    final transactionId = DateTime.now().millisecondsSinceEpoch.toString();

    await transactionService.createTransaction(items: cart, total: total);

    final firestore = FirestoreService();

    for (var item in cart) {
      await firestore.reduceStock(productId: item['id'], qty: item['qty']);
    }

    if (!mounted) return;

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ReceiptPage(
          items: List.from(cart),
          total: total,
          transactionId: transactionId,
          date: DateTime.now(),
        ),
      ),
    );

    setState(() {
      cart.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    final productsStream = FirestoreService().getProducts();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Cashier"),

        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await AuthService().logout();

              if (!context.mounted) return;

              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => const LoginPage()),
                (route) => false,
              );
            },
          ),
        ],
      ),

      body: Column(
        children: [
          // ================= PRODUCT LIST =================
          Expanded(
            child: StreamBuilder(
              stream: productsStream,
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return const Center(child: CircularProgressIndicator());
                }

                final docs = snapshot.data!.docs;

                return ListView.builder(
                  itemCount: docs.length,
                  itemBuilder: (context, index) {
                    final data = docs[index];

                    return ListTile(
                      title: Text(data['name']),
                      subtitle: Text(data['price']),
                      trailing: IconButton(
                        icon: const Icon(Icons.add),
                        onPressed: () {
                          addToCart(
                            ProductModel(
                              name: data['name'],
                              price: data['price'],
                              stock: data['stock'],
                              image: data['image'],
                              images: [data['image']],
                            ),
                          );
                        },
                      ),
                    );
                  },
                );
              },
            ),
          ),

          // ================= CART =================
          Container(
            padding: const EdgeInsets.all(15),
            decoration: const BoxDecoration(
              color: Colors.white,
              boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10)],
            ),
            child: Column(
              children: [
                ...cart.asMap().entries.map((entry) {
                  final i = entry.key;
                  final item = entry.value;

                  return Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(item['name']),
                      Row(
                        children: [
                          IconButton(
                            onPressed: () => decrease(i),
                            icon: const Icon(Icons.remove),
                          ),
                          Text(item['qty'].toString()),
                          IconButton(
                            onPressed: () => increase(i),
                            icon: const Icon(Icons.add),
                          ),
                        ],
                      ),
                      Text("Rp ${item['price'] * item['qty']}"),
                    ],
                  );
                }),

                const Divider(),

                Text(
                  "TOTAL: Rp $total",
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 10),

                ElevatedButton(
                  onPressed: checkout,
                  child: const Text("Checkout"),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
