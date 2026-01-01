import '../core/service/api_service.dart';
import '../core/service/networkHepler/api_network_helper.dart';
import '../models/streak_model.dart';

class StreakApiManager {
  static Future<StreakResponse> getStreakData() async {
    final response = await NetworkHelper().getWithoutAuth(
        url: ApiService.streakUrl,
    );

    if (response.statusCode == 200) {
      return StreakResponse.fromJson(response.data);
    } else {
      throw Exception("Failed to load streak");
    }
  }
}
