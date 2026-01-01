import 'package:get/get.dart';
import '../apiManager/vedio_api_manager.dart';
import '../models/video_model.dart';

class VideoController extends GetxController {
  var isLoading = true.obs;
  Rxn<VideoResponse> videoData = Rxn();

  @override
  void onInit() {
    super.onInit();
    fetchVideos();
  }

  Future<void> fetchVideos() async {
    try {
      isLoading(true);
      videoData.value = await VideoApiManager.getVideoDetails();
    } catch (e) {
      print("Video Controller Error: $e");
    } finally {
      isLoading(false);
    }
  }
}
