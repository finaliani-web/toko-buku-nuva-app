import 'package:dio/dio.dart';

final Dio dio2 = Dio(
  BaseOptions(
    baseUrl: 'https://6a2aa897b687a7d5cbc429be.mockapi.io/',
    connectTimeout: 50000,
    receiveTimeout: 30000,
    contentType: 'application/json',
  ),
);

class ApiClient2 {
  Future<Response> get(String path) async {
    try {
      print("BASE URL = ${dio2.options.baseUrl}");
      print("PATH = $path");

      final response = await dio2.get('/$path');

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
      return await dio2.post(
        Uri.encodeFull(path),
        data: data,
      );
    } on DioError catch (e) {
      throw Exception(e.message);
    }
  }

  Future<Response> put(String path, dynamic data) async {
    try {
      return await dio2.put(
        Uri.encodeFull(path),
        data: data,
      );
    } on DioError catch (e) {
      throw Exception(e.message);
    }
  }

  Future<Response> delete(String path) async {
    try {
      return await dio2.delete(
        Uri.encodeFull(path),
      );
    } on DioError catch (e) {
      throw Exception(e.message);
    }
  }
}
