// models/todo_model.dart (Complete ToDoModel Class)
class ToDoModel {
  final int id;
  final int userId; // Added from API JSON for completeness
  final String title;
  bool completed;
  bool favorite; // Local field for app functionality

  ToDoModel({
    required this.id,
    required this.userId,
    required this.title,
    this.completed = false,
    this.favorite = false,
  });

  // Factory for JSON deserialization (matches API response)
  factory ToDoModel.fromJson(Map<String, dynamic> json) => ToDoModel(
    id: json['id'] as int,
    userId: json['userId'] as int,
    title: json['title'] as String,
    completed: json['completed'] as bool? ?? false,
  );

  // Serialization for caching/local storage
  Map<String, dynamic> toJson() => {
    'id': id,
    'userId': userId,
    'title': title,
    'completed': completed,
    'favorite': favorite, // Include local field
  };

  // CopyWith for immutability (recommended for state management)
  ToDoModel copyWith({
    int? id,
    int? userId,
    String? title,
    bool? completed,
    bool? favorite,
  }) {
    return ToDoModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      title: title ?? this.title,
      completed: completed ?? this.completed,
      favorite: favorite ?? this.favorite,
    );
  }

  // String representation for debugging
  @override
  String toString() => 'ToDoModel(id: $id, userId: $userId, title: $title, completed: $completed, favorite: $favorite)';

  // Equality override
  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is ToDoModel &&
        other.id == id &&
        other.userId == userId &&
        other.title == title &&
        other.completed == completed &&
        other.favorite == favorite;
  }

  // Hash code override
  @override
  int get hashCode => id.hashCode ^ userId.hashCode ^ title.hashCode ^ completed.hashCode ^ favorite.hashCode;
}