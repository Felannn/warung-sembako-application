class ProductModel {
  final String? id;

  final String name;
  final String price;
  final String stock;
  final String image;

  final List<String> images;

  ProductModel({
    this.id,
    required this.name,
    required this.price,
    required this.stock,
    required this.image,
    required this.images,
  });
}
