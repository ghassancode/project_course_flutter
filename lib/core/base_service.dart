import 'package:dio/dio.dart';

abstract class BaseService<T> {
  Dio dio = Dio();
  String baseUrl = "http://127.0.0.1:8000";
  late Response response;

  Future<List<T>> getAll();

  Future<T> getById({required int id});
}
