class VideoResponse {
  final String title;
  final List<VideoItem> videos;

  VideoResponse({
    required this.title,
    required this.videos,
  });

  factory VideoResponse.fromJson(Map<String, dynamic> json) {
    final data = json['videos'];
    return VideoResponse(
      title: data['title'],
      videos: (data['videos'] as List)
          .map((e) => VideoItem.fromJson(e))
          .toList(),
    );
  }
}

class VideoItem {
  final int id;
  final String title;
  final String description;
  final String status;
  final String videoUrl;
  final bool hasPlayButton;

  VideoItem({
    required this.id,
    required this.title,
    required this.description,
    required this.status,
    required this.videoUrl,
    required this.hasPlayButton,
  });

  factory VideoItem.fromJson(Map<String, dynamic> json) {
    return VideoItem(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      status: json['status'],
      videoUrl: json['video_url'],
      hasPlayButton: json['has_play_button'],
    );
  }
}
