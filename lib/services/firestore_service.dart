import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  Future<void> reduceStock({
    required String productId,
    required int qty,
  }) async {
    final doc = await firestore.collection("products").doc(productId).get();

    final currentStock = int.parse(doc["stock"]);

    final newStock = currentStock - qty;

    await firestore.collection("products").doc(productId).update({
      "stock": newStock.toString(),
    });
  }

  Future<void> addProduct({
    required String name,
    required String price,
    required String stock,
    required String image,
  }) async {
    await firestore.collection('products').add({
      'name': name,
      'price': price,
      'stock': stock,
      'image': image,
      'createdAt': Timestamp.now(),
    });
  }

  Future<void> updateProduct({
    required String id,
    required String name,
    required String price,
    required String stock,
    required String image,
  }) async {
    await firestore.collection("products").doc(id).update({
      "name": name,
      "price": price,
      "stock": stock,
      "image": image,
    });
  }

  Future<DocumentSnapshot> getProduct(String id) async {
    return await firestore.collection("products").doc(id).get();
  }

  Stream<QuerySnapshot> getProducts() {
    return firestore
        .collection('products')
        .orderBy('createdAt', descending: true)
        .snapshots();
  }

  Future<void> deleteProduct(String id) async {
    await firestore.collection('products').doc(id).delete();
  }
}
