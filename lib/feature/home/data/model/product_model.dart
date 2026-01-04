class ProductModel {
  final int id;
  final String name;
  final num price;
  final int quantity;
  final String detail;
  final String category;
  final String size;
  final int review;
  final DateTime createdAt;
  final String image;
  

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
