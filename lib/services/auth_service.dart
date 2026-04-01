import 'package:dio/dio.dart';
import 'package:home_decore_app/core/base_service.dart';
import 'package:home_decore_app/model/user_model.dart';
import 'package:home_decore_app/core/service_locator.dart';
import 'package:home_decore_app/core/user_session_service.dart';

class AuthService extends BaseService<UserModel> {
  @override
  Future<List<UserModel>> getAll() async {
    // Auth service might not need getAll
    return [];
  }

  @override
  Future<UserModel> getById({required int id}) async {
    // Auth service might not need getById
    throw UnimplementedError();
  }

  Future<String?> login(String email, String password) async {
    try {
      response = await dio.post(
        "$baseUrl/login",
        data: {
          "email": email,
          "password": password,
        },
      );
      if (response.statusCode == 200) {
        return response.data['token'];
      }
    } catch (e) {
      print("Login Error: $e");
    }
    return null;
  }

  Future<UserModel?> getProfile() async {
    final token = getIt<UserSessionService>().getToken();
    if (token == null) return null;

    try {
      response = await dio.get(
        "$baseUrl/profile",
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );
      if (response.statusCode == 200) {
        return UserModel.fromJson(response.data);
      }
    } catch (e) {
      print("Get Profile Error: $e");
    }
    return null;
  }

  Future<bool> logout() async {
    final token = getIt<UserSessionService>().getToken();
    if (token == null) return false;

    try {
      response = await dio.post(
        "$baseUrl/logout",
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );
      return response.statusCode == 200;
    } catch (e) {
      print("Logout Error: $e");
    }
    return false;
  }
}
