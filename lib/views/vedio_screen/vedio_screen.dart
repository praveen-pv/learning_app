import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controller/navigation_controller.dart';
import '../../controller/vedio_controller.dart';
import '../../models/video_model.dart';

class VideoScreen extends StatelessWidget {
  VideoScreen({super.key});

  final VideoController controller = Get.put(VideoController());

  @override
  Widget build(BuildContext context) {
    Get.find<BottomNavController>().currentIndex.value = 1;
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: const BackButton(color: Colors.black),
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        final data = controller.videoData.value!;
        final currentVideo = data.videos.first;

        return SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _videoPlayer(),
              _videoInfo(currentVideo),
              _journeyTitle(data.title),
              _videoTimeline(data.videos),
            ],
          ),
        );
      }),
    );
  }

  // 🔹 VIDEO PLAYER (UI only, like design)
  Widget _videoPlayer() {
    return AspectRatio(
      aspectRatio: 16 / 9,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Image.network(
            "https://images.unsplash.com/photo-1522202176988-66273c2fd55f",
            fit: BoxFit.cover,
            width: double.infinity,
          ),
          const Icon(Icons.play_circle_fill,
              size: 64, color: Colors.white),
          Positioned(
            bottom: 10,
            left: 10,
            child: Text(
              "4:10",
              style: TextStyle(color: Colors.white.withOpacity(0.8)),
            ),
          )
        ],
      ),
    );
  }

  // 🔹 VIDEO TITLE + DESCRIPTION
  Widget _videoInfo(VideoItem v) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(v.title,
                    style: const TextStyle(
                        fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Text(v.description,
                    style: const TextStyle(color: Colors.grey)),
              ],
            ),
          ),
          const CircleAvatar(
            backgroundColor: Color(0xFFEFF7FF),
            child: Icon(Icons.download, color: Colors.black),
          )
        ],
      ),
    );
  }

  // 🔹 SECTION TITLE
  Widget _journeyTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Text(
        title,
        style: const TextStyle(
            fontSize: 18, fontWeight: FontWeight.bold),
      ),
    );
  }

  // 🔹 TIMELINE LIST
  Widget _videoTimeline(List<VideoItem> videos) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: List.generate(videos.length, (index) {
          final v = videos[index];
          final isCompleted = v.status == "completed";
          final isLocked = v.status == "locked";

          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                children: [
                  CircleAvatar(
                    radius: 14,
                    backgroundColor:
                    isCompleted ? Colors.green : Colors.grey.shade300,
                    child: Icon(
                      isCompleted ? Icons.check : Icons.lock,
                      size: 16,
                      color: Colors.white,
                    ),
                  ),
                  if (index != videos.length - 1)
                    Container(
                      height: 60,
                      width: 2,
                      color: Colors.teal.shade200,
                    ),
                ],
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Opacity(
                  opacity: isLocked ? 0.5 : 1,
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 16),
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(14),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 6,
                          offset: const Offset(0, 4),
                        )
                      ],
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(v.title,
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold)),
                              const SizedBox(height: 4),
                              Text(v.description,
                                  style: const TextStyle(
                                      color: Colors.grey)),
                            ],
                          ),
                        ),
                        if (v.hasPlayButton)
                          CircleAvatar(
                            backgroundColor: Colors.grey.shade200,
                            child: const Icon(Icons.play_arrow),
                          )
                      ],
                    ),
                  ),
                ),
              )
            ],
          );
        }),
      ),
    );
  }
}
