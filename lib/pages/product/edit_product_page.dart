import 'package:flutter/material.dart';

import '../../config/app_color.dart';
import '../../services/firestore_service.dart';

class EditProductPage extends StatefulWidget {
  final String id;
  final String name;
  final String price;
  final String stock;
  final String image;

  const EditProductPage({
    super.key,
    required this.id,
    required this.name,
    required this.price,
    required this.stock,
    required this.image,
  });

  @override
  State<EditProductPage> createState() => _EditProductPageState();
}

class _EditProductPageState extends State<EditProductPage> {
  late TextEditingController nameC;
  late TextEditingController priceC;
  late TextEditingController stockC;

  final firestore = FirestoreService();

  bool loading = false;

  @override
  void initState() {
    super.initState();

    nameC = TextEditingController(text: widget.name);
    priceC = TextEditingController(text: widget.price);
    stockC = TextEditingController(text: widget.stock);
  }

  Future<void> updateProduct() async {
    if (nameC.text.isEmpty || priceC.text.isEmpty || stockC.text.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Semua field wajib diisi")));
      return;
    }

    setState(() {
      loading = true;
    });

    try {
      await firestore.updateProduct(
        id: widget.id,
        name: nameC.text,
        price: priceC.text,
        stock: stockC.text,
        image: widget.image,
      );

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Produk berhasil diupdate")),
        );

        Navigator.pop(context);
      }
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Error: $e")));
    }

    if (mounted) {
      setState(() {
        loading = false;
      });
    }
  }

  @override
  void dispose() {
    nameC.dispose();
    priceC.dispose();
    stockC.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.background,

      appBar: AppBar(
        backgroundColor: AppColor.primary,
        title: const Text("Edit Produk", style: TextStyle(color: Colors.white)),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [
            TextField(
              controller: nameC,
              decoration: const InputDecoration(
                labelText: "Nama Produk",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: priceC,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Harga",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: stockC,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Stok",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: loading ? null : updateProduct,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColor.primary,
                ),
                child: loading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text(
                        "Update Produk",
                        style: TextStyle(color: Colors.white, fontSize: 16),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
