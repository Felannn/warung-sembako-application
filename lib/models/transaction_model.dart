class TransactionModel {
  final String id;
  final List<Map<String, dynamic>> items;
  final int total;
  final DateTime createdAt;

  TransactionModel({
    required this.id,
    required this.items,
    required this.total,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {'items': items, 'total': total, 'createdAt': createdAt};
  }
}
