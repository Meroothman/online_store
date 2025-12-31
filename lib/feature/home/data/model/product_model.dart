class ProductModel {
  final int id;
  final String name;
  final String detail;
  final num price;
  final String image;
  final String category;
  final int review;
  final String size;
  final DateTime createdAt;
  final int quantity;

  ProductModel({
    required this.id,
    required this.name,
    required this.detail,
    required this.price,
    required this.image,
    required this.category,
    required this.review,
    required this.size,
    required this.createdAt,
    required this.quantity,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'],
      name: json['name'],
      detail: json['detail'] ?? "",
      price: (json['price']).toDouble(),
      image: json['image'],
      category: json['category'] ?? "",
      review: json['review'] ?? 0,
      size: json['size'] ?? "",
      createdAt: DateTime.parse(json['created_at']),
      quantity: json['quantity'] ?? 0,
    );
  }
}
