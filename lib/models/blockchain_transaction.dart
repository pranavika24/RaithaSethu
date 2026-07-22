/// Blockchain transaction representation for audit and verification.
class BlockchainTransaction {
  final String id;
  final String hash;
  final String relatedOrderId;
  final String description;
  final DateTime timestamp;
  final bool verified;

  BlockchainTransaction({required this.id, required this.hash, required this.relatedOrderId, required this.description, required this.timestamp, required this.verified});

  factory BlockchainTransaction.fromJson(Map<String, dynamic> json) {
    return BlockchainTransaction(
      id: json['id'] as String,
      hash: json['hash'] as String,
      relatedOrderId: json['relatedOrderId'] as String,
      description: json['description'] as String,
      timestamp: DateTime.parse(json['timestamp'] as String),
      verified: json['verified'] as bool,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'hash': hash,
      'relatedOrderId': relatedOrderId,
      'description': description,
      'timestamp': timestamp.toIso8601String(),
      'verified': verified,
    };
  }
}
