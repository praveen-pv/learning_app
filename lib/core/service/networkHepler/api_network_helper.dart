import 'dart:async';
import 'dart:convert';

import 'package:dio/dio.dart';


class NetworkHelper {
  Dio? dio;


  NetworkHelper() {
    if (dio == null) {
      final BaseOptions options = BaseOptions(
        baseUrl: "",
        receiveDataWhenStatusError: true,
        connectTimeout: const Duration(seconds: 180),
        receiveTimeout: const Duration(seconds: 180),
      );

      dio = Dio(options);
    }
  }


  Future<Response> getWithoutAuth({
    required String url,
    Map<String, dynamic>? params,
  }) async {
    print('GET URL: $url');
    print('Params: $params');

    try {
      final response = await dio!.get(
        url,
        queryParameters: params,
        options: Options(
          headers: {
            "Content-Type": "application/json",
          },
        ),
      );

      print('Response: ${response.data}');
      return response;
    } on DioException catch (e) {
      print('GET Error: ${e.message}');
      rethrow;
    }
  }

}

  class MockResponse {
  final int statusCode;
  final String data;

  const MockResponse(this.statusCode, this.data);
  }
