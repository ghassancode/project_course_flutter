import 'package:dio/dio.dart';
import 'package:home_decore_app/core/base_service.dart';
import 'package:home_decore_app/model/furniture_model.dart';
import 'package:home_decore_app/core/service_locator.dart';
import 'package:home_decore_app/core/user_session_service.dart';

class FurnitureService extends BaseService<FurnitureModel> {
  @override
  Future<List<FurnitureModel>> getAll() async {
    final token = getIt<UserSessionService>().getToken();
    try {
      response = await dio.get(
        "$baseUrl/furniture",
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );
      if (response.statusCode == 200) {
        return (response.data as List)
            .map((i) => FurnitureModel.fromJson(i))
            .toList();
      }
    } catch (e) {
      print("Get All Furniture Error: $e");
    }
    return [];
  }

  @override
  Future<FurnitureModel> getById({required int id}) async {
    // There is no specific getById in Postman, 
    // but the pattern requires it. 
    // Usually it would be something like "/furniture/$id".
    throw UnimplementedError();
  }

  Future<List<FurnitureModel>> getBestSelling() async {
    final token = getIt<UserSessionService>().getToken();
    try {
      response = await dio.get(
        "$baseUrl/furniture/best-selling",
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );
      if (response.statusCode == 200) {
        return (response.data as List)
            .map((i) => FurnitureModel.fromJson(i))
            .toList();
      }
    } catch (e) {
      print("Get Best Selling Furniture Error: $e");
    }
    return [];
  }
}
