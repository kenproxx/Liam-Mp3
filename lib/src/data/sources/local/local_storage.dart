import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class LocalStorage {
  final SharedPreferences _prefs;

  LocalStorage(this._prefs);

  // Keys
  static const String _authTokenKey = 'auth_token';
  static const String _refreshTokenKey = 'refresh_token';
  static const String _userIdKey = 'user_id';
  static const String _userDataKey = 'user_data';
  static const String _favoritesKey = 'favorites';
  static const String _playlistsKey = 'playlists';
  static const String _recentlyPlayedKey = 'recently_played';
  static const String _downloadedTracksKey = 'downloaded_tracks';

  // Auth
  Future<void> saveAuthToken(String token) async {
    await _prefs.setString(_authTokenKey, token);
  }

  String? getAuthToken() {
    return _prefs.getString(_authTokenKey);
  }

  Future<void> saveRefreshToken(String token) async {
    await _prefs.setString(_refreshTokenKey, token);
  }

  String? getRefreshToken() {
    return _prefs.getString(_refreshTokenKey);
  }

  Future<void> saveUserId(String userId) async {
    await _prefs.setString(_userIdKey, userId);
  }

  String? getUserId() {
    return _prefs.getString(_userIdKey);
  }

  Future<void> saveUserData(Map<String, dynamic> userData) async {
    await _prefs.setString(_userDataKey, jsonEncode(userData));
  }

  Map<String, dynamic>? getUserData() {
    final data = _prefs.getString(_userDataKey);
    if (data != null) {
      return jsonDecode(data) as Map<String, dynamic>;
    }
    return null;
  }

  Future<void> clearAuth() async {
    await _prefs.remove(_authTokenKey);
    await _prefs.remove(_refreshTokenKey);
    await _prefs.remove(_userIdKey);
    await _prefs.remove(_userDataKey);
  }

  // Favorites
  Future<void> saveFavorites(List<String> trackIds) async {
    await _prefs.setStringList(_favoritesKey, trackIds);
  }

  List<String> getFavorites() {
    return _prefs.getStringList(_favoritesKey) ?? [];
  }

  Future<void> addFavorite(String trackId) async {
    final favorites = getFavorites();
    if (!favorites.contains(trackId)) {
      favorites.add(trackId);
      await saveFavorites(favorites);
    }
  }

  Future<void> removeFavorite(String trackId) async {
    final favorites = getFavorites();
    favorites.remove(trackId);
    await saveFavorites(favorites);
  }

  // Recently Played
  Future<void> addToRecentlyPlayed(Map<String, dynamic> trackData) async {
    final recentlyPlayed = getRecentlyPlayed();
    
    // Remove if already exists
    recentlyPlayed.removeWhere((item) => item['id'] == trackData['id']);
    
    // Add to beginning
    recentlyPlayed.insert(0, trackData);
    
    // Keep only last 50
    if (recentlyPlayed.length > 50) {
      recentlyPlayed.removeRange(50, recentlyPlayed.length);
    }
    
    await _prefs.setString(_recentlyPlayedKey, jsonEncode(recentlyPlayed));
  }

  List<Map<String, dynamic>> getRecentlyPlayed() {
    final data = _prefs.getString(_recentlyPlayedKey);
    if (data != null) {
      final List<dynamic> list = jsonDecode(data) as List<dynamic>;
      return list.map((item) => item as Map<String, dynamic>).toList();
    }
    return [];
  }

  // Downloaded Tracks
  Future<void> saveDownloadedTrack(String trackId, String localPath) async {
    final downloaded = getDownloadedTracks();
    downloaded[trackId] = localPath;
    await _prefs.setString(_downloadedTracksKey, jsonEncode(downloaded));
  }

  Map<String, String> getDownloadedTracks() {
    final data = _prefs.getString(_downloadedTracksKey);
    if (data != null) {
      final Map<String, dynamic> map = jsonDecode(data) as Map<String, dynamic>;
      return map.map((key, value) => MapEntry(key, value as String));
    }
    return {};
  }

  Future<void> removeDownloadedTrack(String trackId) async {
    final downloaded = getDownloadedTracks();
    downloaded.remove(trackId);
    await _prefs.setString(_downloadedTracksKey, jsonEncode(downloaded));
  }

  String? getDownloadedTrackPath(String trackId) {
    return getDownloadedTracks()[trackId];
  }

  // Clear all data
  Future<void> clearAll() async {
    await _prefs.clear();
  }
}
