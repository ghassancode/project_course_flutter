import 'package:flutter/material.dart';
import 'package:dio/dio.dart';

class AuthProvider extends ChangeNotifier {
  String? _token;
  bool _isLoading = false;

  String? get token => _token;
  bool get isLoading => _isLoading;
  bool get isAuthenticated => _token != null;

  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: 'http://127.0.0.1:8000/',
      connectTimeout: Duration(seconds: 5),
      receiveTimeout: Duration(seconds: 3),
    ),
  );

  Future<bool> login(String email, String password) async {
    _isLoading = true;
    notifyListeners();

    try {
      Response response = await _dio.post(
        'login',
        data: {'email': email, 'password': password},
      );

      if (response.data['status'] == 'success') {
        _token = response.data['token'];
        _isLoading = false;
        notifyListeners();
        return true;
      } else {
        _isLoading = false;
        notifyListeners();
        return false;
      }
    } catch (e) {
      _isLoading = false;
      notifyListeners();
      print('Login error: $e');
      return false;
    }
  }

  Future<bool> logout() async {
    try {
      await _dio.post(
        'logout',
        options: Options(headers: {'Authorization': 'Bearer $_token'}),
      );
      _token = null;
      notifyListeners();
      return true;
    } catch (e) {
      print('Logout error: $e');
      _token = null;
      notifyListeners();
      return false;
    }
  }
}
