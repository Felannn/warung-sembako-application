import 'package:cloud_firestore/cloud_firestore.dart';

class TransactionService {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  Future<void> createTransaction({
    required List<Map<String, dynamic>> items,
    required int total,
  }) async {
    await firestore.collection('transactions').add({
      'items': items,

      'total': total,

      'createdAt': Timestamp.now(),
    });
  }

  Stream<QuerySnapshot> getTransactions() {
    return firestore
        .collection('transactions')
        .orderBy('createdAt', descending: true)
        .snapshots();
  }

  Future<void> deleteTransaction(String id) async {
    await firestore.collection('transactions').doc(id).delete();
  }
}
