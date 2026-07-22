/// Escrow transaction entity for payment hold and release workflows.
class EscrowTransaction {
  final String id;
  final String orderId;
  final double amount;
  final String status;
  final DateTime createdAt;

  EscrowTransaction({required this.id, required this.orderId, required this.amount, required this.status, required this.createdAt});

  factory EscrowTransaction.fromJson(Map<String, dynamic> json) {
    return EscrowTransaction(
      id: json['id'] as String,
      orderId: json['orderId'] as String,
      amount: (json['amount'] as num).toDouble(),
      status: json['status'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'orderId': orderId,
      'amount': amount,
      'status': status,
      'createdAt': createdAt.toIso8601String(),
    };
  }
}
