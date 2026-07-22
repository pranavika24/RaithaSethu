import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/repositories/marketplace_repository.dart';
import '../models/crop.dart';
import 'auth_provider.dart';

/// Provider for marketplace browsing and crop inventory.
final marketplaceRepositoryProvider = Provider<MarketplaceRepository>((ref) => MarketplaceRepository(apiService: ref.watch(apiServiceProvider)));
final marketplaceProvider = FutureProvider<List<Crop>>((ref) async {
  final repository = ref.watch(marketplaceRepositoryProvider);
  return repository.fetchCrops();
});
