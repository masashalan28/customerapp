// class ProductModel {
//   final int id;
//   final String name;
//   final String image;
//   final double price;
//   final String unit;
//   final String description;

//   const ProductModel({
//     required this.id,
//     required this.name,
//     required this.image,
//     required this.price,
//     required this.unit,
//     required this.description,
//   });

//   factory ProductModel.fromJson(
//     Map<String, dynamic> json,
//   ) {
//     final imagePath = json["image_url"] ?? "";

//     return ProductModel(
//       id: json["id"] ?? 0,
//       name: json["name"] ?? "",
//       description: json["description"] ?? "",
//       unit: json["unit"] ?? "",
//       price: double.tryParse(
//             json["base_price"].toString(),
//           ) ??
//           0,
//       // image:
//       // "http://127.0.0.1:8000/$imagePath",

//       image: "http://10.0.2.2:8000/$imagePath",
//     );
//   }
// }
class ProductModel {
  final int id;
  final String name;
  final String image;
  final double price;
  final String unit;
  final String description;
  final double incrementQuantity;

  const ProductModel({
    required this.id,
    required this.name,
    required this.image,
    required this.price,
    required this.unit,
    required this.description,
    this.incrementQuantity = 0.5,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    final imagePath = json["image_url"] ?? "";
    return ProductModel(
      id: json["id"] ?? 0,
      name: json["name"] ?? "",
      description: json["description"] ?? "",
      unit: json["unit"] ?? "",
      price: double.tryParse(json["base_price"].toString()) ?? 0,
      //  image: json["image_url"]?.toString() ?? "",
      image: "http://10.0.2.2:8000/$imagePath",
      incrementQuantity:
          double.tryParse(json["increment_quantity"].toString()) ?? 0.5,
    );
  }
}
