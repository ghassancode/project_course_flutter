import 'package:flutter/material.dart';
import 'package:home_decore_app/core/service_locator.dart';
import 'package:home_decore_app/core/user_session_service.dart';
import 'package:home_decore_app/services/auth_service.dart';
import 'package:home_decore_app/model/user_model.dart';

class AuthProvider extends ChangeNotifier {
  bool _isLoading = false;
  UserModel? _user;

  bool get isLoading => _isLoading;
  UserModel? get user => _user;
  bool get isAuthenticated => getIt<UserSessionService>().isAuthenticated();

  final AuthService _authService = getIt<AuthService>();
  final UserSessionService _sessionService = getIt<UserSessionService>();

  Future<bool> login(String email, String password) async {
    _isLoading = true;
    notifyListeners();

    final token = await _authService.login(email, password);

    if (token != null) {
      await _sessionService.saveToken(token: token);
      _user = await _authService.getProfile();
      _isLoading = false;
      notifyListeners();
      return true;
    } else {
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<void> tryAutoLogin() async {
    if (_sessionService.isAuthenticated()) {
      _user = await _authService.getProfile();
      notifyListeners();
    }
  }

  Future<bool> logout() async {
    final success = await _authService.logout();
    if (success) {
      await _sessionService.clearToken();
      _user = null;
      notifyListeners();
    }
    return success;
  }
}
