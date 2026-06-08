import '../models/product_model.dart';

class ProductService {
  static final List<ProductModel> products = [
    ProductModel(
      name: "Beras Premium",
      price: "Rp 75.000",
      stock: "100",
      image: "assets/images/b1.jpg",
      images: [
        "assets/images/b1.jpg",
        "assets/images/b2.jpg",
        "assets/images/b3.jpg",
      ],
    ),
    ProductModel(
      name: "Minyak Goreng",
      price: "Rp 20.000",
      stock: "50",
      image: "assets/images/m1.jpg",
      images: [
        "assets/images/m1.jpg",
        "assets/images/m2.jpg",
        "assets/images/m3.jpg",
      ],
    ),
  ];

  static List<ProductModel> getProducts() {
    return products;
  }

  static void addProduct(ProductModel product) {
    products.add(product);
  }
}
