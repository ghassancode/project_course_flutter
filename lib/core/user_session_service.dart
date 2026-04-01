import 'package:shared_preferences/shared_preferences.dart';

class UserSessionService {
  final String _firstTimeOpenKey = "first_time";
  final String _tokenKey = "token";
  final SharedPreferences sharedPreferences;

  UserSessionService({required this.sharedPreferences});

  bool isFirstTimeOpen() =>
      sharedPreferences.getBool(_firstTimeOpenKey) ?? true;

  bool isAuthenticated() {
    return sharedPreferences.getString(_tokenKey) != null;
  }

  void completeOnboarding() {
    sharedPreferences.setBool(_firstTimeOpenKey, false);
  }

  Future<void> saveToken({required String token}) async {
    await sharedPreferences.setString(_tokenKey, token);
  }

  String? getToken() {
    return sharedPreferences.getString(_tokenKey);
  }

  Future<void> clearToken() async {
    await sharedPreferences.remove(_tokenKey);
  }
}
