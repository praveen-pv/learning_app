import 'dart:developer';
import 'package:dio/dio.dart';

import '../core/service/api_service.dart';
import '../core/service/networkHepler/api_network_helper.dart';
import '../models/homepage_model.dart';


class HomeApiManager {
  static Future<HomeResponse> getHomeData() async {
    try {
      final response = await NetworkHelper().getWithoutAuth(
        url: ApiService.homePageUrl,
      );

      if (response.statusCode == 200) {
        return HomeResponse.fromJson(response.data);
      } else {
        throw Exception("Failed to load home data");
      }
    } on DioException catch (e) {
      log("Home API Error: ${e.message}");
      rethrow;
    }
  }
}
