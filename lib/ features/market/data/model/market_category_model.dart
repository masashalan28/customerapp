class MarketCategoryModel {
  final int id;
  final String name;
  final String image;

  final List<MarketCategoryModel> children;

  const MarketCategoryModel({
    required this.id,
    required this.name,
    required this.image,
    required this.children,
  });

  factory MarketCategoryModel.fromJson(
    Map<String, dynamic> json,
  ) {
    return MarketCategoryModel(
      id: json['id'] ?? 0,

      name: json['name'] ?? '',

      //  image: json['image'] ?? '',

      image: (json["image"] ?? "")
          .toString()
         // .replaceAll(r'\', '/')
          //.replaceAll("127.0.0.1", "10.0.2.2")
          .replaceAll("/storage", ""),

      children: (json['children'] as List? ?? [])
          .map(
            (e) => MarketCategoryModel.fromJson(e),
          )
          .toList(),
    );
  }
}
