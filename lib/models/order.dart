/// Order entity for tracking customer purchases and escrow.
class Order {
  final String id;
  final String cropId;
  final String customerId;
  final String farmerId;
  final double totalAmount;
  final String status;
  final DateTime createdAt;

  Order({required this.id, required this.cropId, required this.customerId, required this.farmerId, required this.totalAmount, required this.status, required this.createdAt});

  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      id: json['id'] as String,
      cropId: json['cropId'] as String,
      customerId: json['customerId'] as String,
      farmerId: json['farmerId'] as String,
      totalAmount: (json['totalAmount'] as num).toDouble(),
      status: json['status'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'cropId': cropId,
      'customerId': customerId,
      'farmerId': farmerId,
      'totalAmount': totalAmount,
      'status': status,
      'createdAt': createdAt.toIso8601String(),
    };
  }
}
