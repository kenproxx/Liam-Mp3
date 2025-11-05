import 'package:dio/dio.dart';
import '../../core/config/app_config.dart';
import '../dtos/user_dto.dart';
import '../dtos/track_dto.dart';

class ApiClient {
  final Dio _dio;

  ApiClient(this._dio);

  // Auth endpoints
  Future<Map<String, dynamic>> login(String email, String password) async {
    final response = await _dio.post(
      '/auth/login',
      data: {
        'email': email,
        'password': password,
      },
    );
    return response.data as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> register(String email, String password, String displayName) async {
    final response = await _dio.post(
      '/auth/register',
      data: {
        'email': email,
        'password': password,
        'displayName': displayName,
      },
    );
    return response.data as Map<String, dynamic>;
  }

  Future<UserDto> getUserProfile(String userId) async {
    final response = await _dio.get('/users/$userId');
    return UserDto.fromJson(response.data as Map<String, dynamic>);
  }

  // Music catalog endpoints
  Future<List<TrackDto>> getTracks({int page = 1, int limit = 20}) async {
    final response = await _dio.get(
      '/tracks',
      queryParameters: {
        'page': page,
        'limit': limit,
      },
    );
    final List<dynamic> data = response.data['data'] as List<dynamic>;
    return data.map((json) => TrackDto.fromJson(json as Map<String, dynamic>)).toList();
  }

  Future<TrackDto> getTrack(String trackId) async {
    final response = await _dio.get('/tracks/$trackId');
    return TrackDto.fromJson(response.data as Map<String, dynamic>);
  }

  Future<List<TrackDto>> searchTracks(String query) async {
    final response = await _dio.get(
      '/tracks/search',
      queryParameters: {'q': query},
    );
    final List<dynamic> data = response.data['data'] as List<dynamic>;
    return data.map((json) => TrackDto.fromJson(json as Map<String, dynamic>)).toList();
  }

  Future<List<TrackDto>> getRecommendedTracks() async {
    final response = await _dio.get('/tracks/recommended');
    final List<dynamic> data = response.data['data'] as List<dynamic>;
    return data.map((json) => TrackDto.fromJson(json as Map<String, dynamic>)).toList();
  }

  Future<List<TrackDto>> getTopCharts() async {
    final response = await _dio.get('/tracks/top-charts');
    final List<dynamic> data = response.data['data'] as List<dynamic>;
    return data.map((json) => TrackDto.fromJson(json as Map<String, dynamic>)).toList();
  }

  // Playlist endpoints
  Future<List<Map<String, dynamic>>> getUserPlaylists(String userId) async {
    final response = await _dio.get('/users/$userId/playlists');
    return List<Map<String, dynamic>>.from(response.data['data'] as List<dynamic>);
  }

  Future<Map<String, dynamic>> createPlaylist(String userId, String name, String? description) async {
    final response = await _dio.post(
      '/playlists',
      data: {
        'userId': userId,
        'name': name,
        'description': description,
      },
    );
    return response.data as Map<String, dynamic>;
  }

  Future<void> addTrackToPlaylist(String playlistId, String trackId) async {
    await _dio.post('/playlists/$playlistId/tracks', data: {'trackId': trackId});
  }

  // Favorites
  Future<void> addToFavorites(String userId, String trackId) async {
    await _dio.post('/users/$userId/favorites', data: {'trackId': trackId});
  }

  Future<void> removeFromFavorites(String userId, String trackId) async {
    await _dio.delete('/users/$userId/favorites/$trackId');
  }

  Future<List<TrackDto>> getFavorites(String userId) async {
    final response = await _dio.get('/users/$userId/favorites');
    final List<dynamic> data = response.data['data'] as List<dynamic>;
    return data.map((json) => TrackDto.fromJson(json as Map<String, dynamic>)).toList();
  }

  // Sync
  Future<void> syncPlayHistory(String userId, List<Map<String, dynamic>> history) async {
    await _dio.post('/users/$userId/sync/history', data: {'history': history});
  }

  Future<List<Map<String, dynamic>>> getPlayHistory(String userId) async {
    final response = await _dio.get('/users/$userId/history');
    return List<Map<String, dynamic>>.from(response.data['data'] as List<dynamic>);
  }
}
