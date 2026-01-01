import 'package:dio/dio.dart';
import '../core/service/api_service.dart';
import '../core/service/networkHepler/api_network_helper.dart';
import '../models/video_model.dart';

class VideoApiManager {
  static Future<VideoResponse> getVideoDetails() async {
    final response = await NetworkHelper().getWithoutAuth(
      url: ApiService.vedioUrl,
    );

    if (response.statusCode == 200) {
      return VideoResponse.fromJson(response.data);
    } else {
      throw Exception("Failed to load videos");
    }
  }
}
