import 'package:flutter/material.dart';
import 'payment_page.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  List<Map<String, dynamic>> cart = [];

  void addToCart(String name, int price) {
    setState(() {
      int index = cart.indexWhere((item) => item['name'] == name);

      if (index != -1) {
        cart[index]['qty'] += 1;
      } else {
        cart.add({'name': name, 'price': price, 'qty': 1});
      }
    });
  }

  void increaseQty(int index) {
    setState(() {
      cart[index]['qty']++;
    });
  }

  void decreaseQty(int index) {
    setState(() {
      if (cart[index]['qty'] > 1) {
        cart[index]['qty']--;
      } else {
        cart.removeAt(index);
      }
    });
  }

  int get total {
    return cart.fold(
      0,
      (sum, item) => sum + ((item['price'] as int) * (item['qty'] as int)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Keranjang")),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              children: [
                ListTile(
                  title: const Text("Beras"),
                  subtitle: const Text("Rp 15.000"),
                  trailing: IconButton(
                    icon: const Icon(Icons.add),
                    onPressed: () {
                      addToCart("Beras", 15000);
                    },
                  ),
                ),
                ListTile(
                  title: const Text("Gula"),
                  subtitle: const Text("Rp 12.000"),
                  trailing: IconButton(
                    icon: const Icon(Icons.add),
                    onPressed: () {
                      addToCart("Gula", 12000);
                    },
                  ),
                ),

                const Divider(),

                ...cart.asMap().entries.map((entry) {
                  int index = entry.key;
                  var item = entry.value;

                  return Card(
                    margin: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    child: ListTile(
                      title: Text(item['name']),
                      subtitle: Text("Rp ${item['price']} x ${item['qty']}"),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            onPressed: () {
                              decreaseQty(index);
                            },
                            icon: const Icon(Icons.remove),
                          ),
                          Text("${item['qty']}"),
                          IconButton(
                            onPressed: () {
                              increaseQty(index);
                            },
                            icon: const Icon(Icons.add),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
              ],
            ),
          ),

          Container(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                Text(
                  "Total: Rp $total",
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 15),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: cart.isEmpty
                        ? null
                        : () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                    PaymentPage(items: cart, total: total),
                              ),
                            );
                          },
                    child: const Text("Bayar"),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
