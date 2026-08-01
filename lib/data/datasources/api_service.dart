import 'dart:convert';

import 'package:http/http.dart' as http;

/// HTTP-backed API service for the Flask backend.
class ApiService {
  final String baseUrl;

  ApiService({required this.baseUrl});

  Future<Map<String, dynamic>> login(String email, String password) async {
    final response = await http.post(
      Uri.parse('$baseUrl/api/auth/login'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'email': email, 'password': password}),
    );

    if (response.statusCode != 200) {
      throw Exception('Login failed: ${response.body}');
    }

    return jsonDecode(response.body) as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> getProfile(String token) async {
    final response = await http.get(
      Uri.parse('$baseUrl/api/auth/me'),
      headers: {'Authorization': 'Bearer $token'},
    );
    if (response.statusCode != 200) {
      throw Exception('Profile load failed');
    }
    return jsonDecode(response.body) as Map<String, dynamic>;
  }

  Future<List<Map<String, dynamic>>> fetchMarketplace() async {
    final response = await http.get(Uri.parse('$baseUrl/api/customer/marketplace'));
    if (response.statusCode != 200) {
      throw Exception('Marketplace request failed');
    }

    final body = jsonDecode(response.body) as Map<String, dynamic>;
    final crops = body['crops'] as List<dynamic>;
    return crops.map((item) => Map<String, dynamic>.from(item as Map)).toList();
  }

  Future<Map<String, dynamic>> uploadCrop(Map<String, dynamic> payload) async {
    final response = await http.post(
      Uri.parse('$baseUrl/api/farmer/upload-crop'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(payload),
    );

    if (response.statusCode != 201) {
      throw Exception('Crop upload failed');
    }

    return jsonDecode(response.body) as Map<String, dynamic>;
  }

  Future<List<Map<String, dynamic>>> fetchOrders() async {
    final response = await http.get(Uri.parse('$baseUrl/api/orders/list'));
    if (response.statusCode != 200) {
      throw Exception('Orders request failed');
    }

    final body = jsonDecode(response.body) as Map<String, dynamic>;
    final orders = body['orders'] as List<dynamic>;
    return orders.map((item) => Map<String, dynamic>.from(item as Map)).toList();
  }

  Future<List<Map<String, dynamic>>> fetchAuctions() async {
    final response = await http.get(Uri.parse('$baseUrl/api/auction/live'));
    if (response.statusCode != 200) {
      throw Exception('Auctions request failed');
    }

    final body = jsonDecode(response.body) as Map<String, dynamic>;
    final auctions = body['auctions'] as List<dynamic>;
    return auctions.map((item) => Map<String, dynamic>.from(item as Map)).toList();
  }

  Future<List<Map<String, dynamic>>> fetchNotifications() async {
    final response = await http.get(Uri.parse('$baseUrl/api/notifications/list'));
    if (response.statusCode != 200) {
      throw Exception('Notifications request failed');
    }

    final body = jsonDecode(response.body) as Map<String, dynamic>;
    final notifications = body['notifications'] as List<dynamic>;
    return notifications.map((item) => Map<String, dynamic>.from(item as Map)).toList();
  }

  Future<List<Map<String, dynamic>>> fetchBlockchainHistory() async {
    final response = await http.get(Uri.parse('$baseUrl/api/blockchain/history'));
    if (response.statusCode != 200) {
      throw Exception('Blockchain history request failed');
    }

    final body = jsonDecode(response.body) as Map<String, dynamic>;
    final transactions = body['transactions'] as List<dynamic>;
    return transactions.map((item) => Map<String, dynamic>.from(item as Map)).toList();
  }

  Future<Map<String, dynamic>> submitBid(Map<String, dynamic> payload) async {
    final response = await http.post(
      Uri.parse('$baseUrl/api/customer/bid'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(payload),
    );

    if (response.statusCode != 201) {
      throw Exception('Bid submission failed');
    }

    return jsonDecode(response.body) as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> submitEscrowAction(String action, Map<String, dynamic> payload) async {
    final response = await http.post(
      Uri.parse('$baseUrl/api/escrow/$action'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(payload),
    );

    if (response.statusCode != 200) {
      throw Exception('Escrow action failed');
    }

    return jsonDecode(response.body) as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> sendChatMessage(String message) async {
    final response = await http.post(
      Uri.parse('$baseUrl/api/chat/message'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'message': message}),
    );

    if (response.statusCode != 200) {
      throw Exception('Chat request failed');
    }

    return jsonDecode(response.body) as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> verifyHash(String hash) async {
    final response = await http.post(
      Uri.parse('$baseUrl/api/blockchain/verify'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'hash': hash}),
    );

    if (response.statusCode != 200) {
      throw Exception('Hash verification failed');
    }

    return jsonDecode(response.body) as Map<String, dynamic>;
  }
}