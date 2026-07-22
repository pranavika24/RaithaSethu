/// Crop entity representing a listed agricultural product.
class Crop {
  final String id;
  final String name;
  final String variety;
  final double pricePerKg;
  final String farmerId;
  final String imageUrl;

  Crop({required this.id, required this.name, required this.variety, required this.pricePerKg, required this.farmerId, required this.imageUrl});

  factory Crop.fromJson(Map<String, dynamic> json) {
    return Crop(
      id: json['id'] as String,
      name: json['name'] as String,
      variety: json['variety'] as String,
      pricePerKg: (json['pricePerKg'] as num).toDouble(),
      farmerId: json['farmerId'] as String,
      imageUrl: json['imageUrl'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'variety': variety,
      'pricePerKg': pricePerKg,
      'farmerId': farmerId,
      'imageUrl': imageUrl,
    };
  }
}
