class ProductModel {
  final String id;
  final String sellerId;
  final String name;
  final String price;
  final String imageAsset;
  final bool active;

  ProductModel({
    required this.id,
    required this.sellerId,
    required this.name,
    required this.price,
    required this.imageAsset,
    required this.active,
  });

  factory ProductModel.fromFirestore(
    String id,
    Map<String, dynamic> data,
  ) {
    return ProductModel(
      id: id,
      sellerId: data['sellerId'] ?? '',
      name: data['name'] ?? '',
      price: data['price'] ?? '',
      imageAsset: data['imageAsset'] ?? '',
      active: data['active'] ?? false,
    );
  }
}