import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../data/repositories/catalog_repository.dart';
import '../../../data/models/track.dart';
import '../../../core/di/injection.dart';

final searchQueryProvider = StateProvider<String>((ref) => '');

final searchResultsProvider = FutureProvider<List<Track>>((ref) async {
  final query = ref.watch(searchQueryProvider);
  if (query.isEmpty) {
    return [];
  }
  
  final repository = ref.watch(catalogRepositoryProvider);
  return await repository.searchTracks(query);
});
