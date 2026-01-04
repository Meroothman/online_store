class CartItemModel {
  final String id;
  final int productId;
  final String name;
  final num price;
  final String image;
  final int avaibleQuantity;
  final int cartQuantity;

  CartItemModel({
    required this.id,
    required this.productId,
    required this.name,
    required this.price,
    required this.image,
    required this.avaibleQuantity,
    required this.cartQuantity,
  });

  factory CartItemModel.fromJson(Map<String, dynamic> json) {
    final product = json["products"];
    return CartItemModel(
      id: json["id"],
      productId: product["id"],
      name: product["name"],
      price: product["price"].toDouble(),
      cartQuantity: json["quanity"],
      image: product["image"],
      avaibleQuantity: product["quantity"],
    );
  }

  CartItemModel copyWith({int? cartQuantity}) {
    return CartItemModel(
      id: id,
      productId: productId,
      name: name,
      price: price,
      image: image,
      avaibleQuantity: avaibleQuantity,
      cartQuantity: cartQuantity ?? this.cartQuantity,
    );
  }
}
