import '../models/user.dart';

class AuthService {
  final dynamic _localStorage;
  User? _currentUser;

  AuthService(this._localStorage);

  User? get currentUser => _currentUser;

  bool get isAuthenticated => _currentUser != null;

  void setCurrentUser(User user) {
    _currentUser = user;
  }

  void clearCurrentUser() {
    _currentUser = null;
  }

  String? getUserId() {
    return _currentUser?.id;
  }
}
