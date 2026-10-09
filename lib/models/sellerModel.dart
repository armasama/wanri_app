class SellerModel {
  final String id;
  final String name;
  final String whatsapp;
  final bool active;

  SellerModel({
    required this.id,
    required this.name,
    required this.whatsapp,
    required this.active,
  });

  factory SellerModel.fromFirestore(
    String id,
    Map<String, dynamic> data,
  ) {
    return SellerModel(
      id: id,
      name: data['name'] ?? '',
      whatsapp: data['whatsapp'] ?? '',
      active: data['active'] ?? false,
    );
  }
}