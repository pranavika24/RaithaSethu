/// Placeholder API service for future Flask backend integration.
class ApiService {
  final String baseUrl;

  ApiService({
    required this.baseUrl,
  });

  Future<Map<String, dynamic>> login(
    String email,
    String password,
  ) async {
    await Future.delayed(const Duration(seconds: 1));

    return {
      'success': true,
      'token': 'placeholder-jwt-token',
      'user': {
        'id': 'user-123',
        'name': 'Priya Farmowner',
        'email': email,
        'role': 'farmer',
        'avatarUrl': 'https://via.placeholder.com/150',
      },
    };
  }

  Future<List<Map<String, dynamic>>> fetchMarketplace() async {
    await Future.delayed(const Duration(milliseconds: 600));

    return [
      {
        'id': 'crop-001',
        'name': 'Organic Tomatoes',
        'variety': 'Roma',
        'pricePerKg': 84.5,
        'farmerId': 'farmer-1',
        'imageUrl': 'https://via.placeholder.com/240',
      },
    ];
  }

  Future<Map<String, dynamic>> uploadCrop(
    Map<String, dynamic> payload,
  ) async {
    await Future.delayed(const Duration(seconds: 1));

    return {
      'success': true,
      'crop': payload,
    };
  }

  Future<List<Map<String, dynamic>>> fetchBlockchainHistory() async {
    await Future.delayed(const Duration(milliseconds: 500));

    return [
      {
        'id': 'txn-001',
        'hash': 'abc123hash',
        'relatedOrderId': 'order-001',
        'description': 'Escrow release',
        'timestamp': DateTime.now().toIso8601String(),
        'verified': true,
      },
    ];
  }
}