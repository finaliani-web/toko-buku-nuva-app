import 'package:dio/dio.dart';

final Dio dio = Dio(
  BaseOptions(
    baseUrl: 'https://6a2a78efb687a7d5cbc3ced9.mockapi.io/',
    connectTimeout: 50000,
    receiveTimeout: 30000,
    contentType: 'application/json',
  ),
);

class ApiClient {
  Future<Response> get(String path) async {
    try {
      print("BASE URL = ${dio.options.baseUrl}");
      print("PATH = $path");

      final response = await dio.get('/$path');

      print("STATUS = ${response.statusCode}");
      print("DATA = ${response.data}");

      return response;
    } on DioError catch (e) {
      print("ERROR = ${e.message}");
      print("RESPONSE = ${e.response}");
      throw Exception(e.message);
    }
  }

  Future<Response> post(String path, dynamic data) async {
    try {
      final response = await dio.post(
        Uri.encodeFull(path),
        data: data,
      );
      return response;
    } on DioError catch (e) {
      throw Exception(e.message);
    }
  }

  Future<Response> put(String path, dynamic data) async {
    try {
      final response = await dio.put(
        Uri.encodeFull(path),
        data: data,
      );
      return response;
    } on DioError catch (e) {
      throw Exception(e.message);
    }
  }

  Future<Response> delete(String path) async {
    try {
      final response = await dio.delete(
        Uri.encodeFull(path),
      );
      return response;
    } on DioError catch (e) {
      throw Exception(e.message);
    }
  }
}
