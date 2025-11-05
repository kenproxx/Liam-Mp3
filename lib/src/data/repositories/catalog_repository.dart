import '../sources/remote/api_client.dart';
import '../models/track.dart';
import '../models/album.dart';
import '../models/artist.dart';
import '../models/playlist.dart';

class CatalogRepository {
  final ApiClient _apiClient;

  CatalogRepository({
    required ApiClient apiClient,
  }) : _apiClient = apiClient;

  Future<List<Track>> getTracks({int page = 1, int limit = 20}) async {
    try {
      final trackDtos = await _apiClient.getTracks(page: page, limit: limit);
      return trackDtos.map((dto) => dto.toModel()).toList();
    } catch (e) {
      rethrow;
    }
  }

  Future<Track> getTrack(String trackId) async {
    try {
      final trackDto = await _apiClient.getTrack(trackId);
      return trackDto.toModel();
    } catch (e) {
      rethrow;
    }
  }

  Future<List<Track>> searchTracks(String query) async {
    try {
      final trackDtos = await _apiClient.searchTracks(query);
      return trackDtos.map((dto) => dto.toModel()).toList();
    } catch (e) {
      rethrow;
    }
  }

  Future<List<Track>> getRecommendedTracks() async {
    try {
      final trackDtos = await _apiClient.getRecommendedTracks();
      return trackDtos.map((dto) => dto.toModel()).toList();
    } catch (e) {
      rethrow;
    }
  }

  Future<List<Track>> getTopCharts() async {
    try {
      final trackDtos = await _apiClient.getTopCharts();
      return trackDtos.map((dto) => dto.toModel()).toList();
    } catch (e) {
      rethrow;
    }
  }

  Future<List<Track>> getFavorites(String userId) async {
    try {
      final trackDtos = await _apiClient.getFavorites(userId);
      return trackDtos.map((dto) => dto.toModel()).toList();
    } catch (e) {
      rethrow;
    }
  }

  Future<void> addToFavorites(String userId, String trackId) async {
    try {
      await _apiClient.addToFavorites(userId, trackId);
    } catch (e) {
      rethrow;
    }
  }

  Future<void> removeFromFavorites(String userId, String trackId) async {
    try {
      await _apiClient.removeFromFavorites(userId, trackId);
    } catch (e) {
      rethrow;
    }
  }
}
