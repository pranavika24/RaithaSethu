import '../datasources/api_service.dart';
import '../../models/crop.dart';

/// Marketplace repository retrieving crop inventory and bidding details.
class MarketplaceRepository {
  final ApiService apiService;

  MarketplaceRepository({required this.apiService});

  Future<List<Crop>> fetchCrops() async {
    final items = await apiService.fetchMarketplace();
    return items.map((json) => Crop.fromJson(json)).toList();
  }
}
