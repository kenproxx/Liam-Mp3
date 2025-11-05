import '../sources/remote/api_client.dart';
import '../sources/local/local_storage.dart';
import '../../services/auth/auth_service.dart';
import '../models/user.dart';
import '../dtos/user_dto.dart';

class AuthRepository {
  final ApiClient _apiClient;
  final LocalStorage _localStorage;
  final AuthService _authService;

  AuthRepository({
    required ApiClient apiClient,
    required LocalStorage localStorage,
    required AuthService authService,
  })  : _apiClient = apiClient,
        _localStorage = localStorage,
        _authService = authService;

  Future<User> login(String email, String password) async {
    try {
      final response = await _apiClient.login(email, password);
      
      final token = response['token'] as String;
      final refreshToken = response['refreshToken'] as String?;
      final userData = response['user'] as Map<String, dynamic>;
      
      await _localStorage.saveAuthToken(token);
      if (refreshToken != null) {
        await _localStorage.saveRefreshToken(refreshToken);
      }
      
      final userDto = UserDto.fromJson(userData);
      final user = userDto.toModel();
      
      await _localStorage.saveUserId(user.id);
      await _localStorage.saveUserData(userData);
      
      _authService.setCurrentUser(user);
      
      return user;
    } catch (e) {
      rethrow;
    }
  }

  Future<User> register(String email, String password, String displayName) async {
    try {
      final response = await _apiClient.register(email, password, displayName);
      
      final token = response['token'] as String;
      final refreshToken = response['refreshToken'] as String?;
      final userData = response['user'] as Map<String, dynamic>;
      
      await _localStorage.saveAuthToken(token);
      if (refreshToken != null) {
        await _localStorage.saveRefreshToken(refreshToken);
      }
      
      final userDto = UserDto.fromJson(userData);
      final user = userDto.toModel();
      
      await _localStorage.saveUserId(user.id);
      await _localStorage.saveUserData(userData);
      
      _authService.setCurrentUser(user);
      
      return user;
    } catch (e) {
      rethrow;
    }
  }

  Future<void> logout() async {
    await _localStorage.clearAuth();
    _authService.clearCurrentUser();
  }

  Future<User?> getCurrentUser() async {
    final userData = _localStorage.getUserData();
    if (userData != null) {
      final userDto = UserDto.fromJson(userData);
      return userDto.toModel();
    }
    return null;
  }

  bool isLoggedIn() {
    return _localStorage.getAuthToken() != null;
  }

  String? getAuthToken() {
    return _localStorage.getAuthToken();
  }
}
