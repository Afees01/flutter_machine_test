import 'package:dio/dio.dart';

class Apiclient {
  late Dio dio;
  static const String baseUrl =
      'https://fakestoreapi.com'; 

  Apiclient() {
    dio = Dio(
      BaseOptions(
        baseUrl: baseUrl,
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
        contentType: 'application/json',
      ),
    );
  }

  Future<Response> get({
    required String endpoint,
  }) async {
    try {
      final headers = <String, dynamic>{};
      final response = await dio.get(
        endpoint,
        options: Options(headers: headers),
      );
      return response;
    } catch (e) {
      rethrow;
    }
  }
}
