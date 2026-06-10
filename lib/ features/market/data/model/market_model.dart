class MarketModel {
  final int id;
  final String name;
  final String address;
  final String image;

  final bool isOpen;

  final String openingTime;
  final String closingTime;

  const MarketModel({
    required this.id,
    required this.name,
    required this.address,
    required this.image,
    required this.isOpen,
    required this.openingTime,
    required this.closingTime,
  });

  factory MarketModel.fromJson(Map<String, dynamic> json) {
    return MarketModel(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      address: json['address'] ?? '',
      image: (json["logo_url"] ?? "")
          .toString()
         
          //   .replaceAll("127.0.0.1", "10.0.2.2")
          .replaceAll("/storage", ""),
      isOpen: json['is_open'] ?? false,
      openingTime: json['opening_time'] ?? '',
      closingTime: json['closing_time'] ?? '',
    );
  }
}
