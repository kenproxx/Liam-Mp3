import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../data/repositories/catalog_repository.dart';
import '../../../data/models/track.dart';
import '../../../core/di/injection.dart';

final catalogRepositoryProvider = Provider<CatalogRepository>((ref) {
  return getIt<CatalogRepository>();
});

final recommendedTracksProvider = FutureProvider<List<Track>>((ref) async {
  final repository = ref.watch(catalogRepositoryProvider);
  return await repository.getRecommendedTracks();
});

final topChartsProvider = FutureProvider<List<Track>>((ref) async {
  final repository = ref.watch(catalogRepositoryProvider);
  return await repository.getTopCharts();
});

final tracksProvider = FutureProvider.family<List<Track>, int>((ref, page) async {
  final repository = ref.watch(catalogRepositoryProvider);
  return await repository.getTracks(page: page);
});
