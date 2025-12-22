// repositories/todo_repo/todo_repository.dart (New File: Create this - Abstract and Implementation)
import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import '../../models/todo_model.dart';

abstract class ToDoRepo {
  // Fetch To-Dos with pagination support
  Future<List<ToDoModel>> fetchTodos({
    required int page,
    required int limit,
  });
}

class ToDoRepository implements ToDoRepo {
  // Base API URL (public JSONPlaceholder - no auth needed)
  static const String baseUrl = 'https://jsonplaceholder.typicode.com/todos';

  @override
  Future<List<ToDoModel>> fetchTodos({
    required int page,
    required int limit,
  }) async {
    try {
      final url = Uri.parse('$baseUrl?_page=$page&_limit=$limit');
      final response = await http.get(
        url,
        headers: {
          'Content-Type': 'application/json',
        },
      );
      debugPrint('ToDo fetch (page $page): ${response.body}'); // Log for debugging

      if (response.statusCode == 200 || response.statusCode == 201) {
        final List<dynamic> data = jsonDecode(response.body);
        return data.map((json) => ToDoModel.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load To-Dos: ${response.statusCode}');
      }
    } catch (e) {
      debugPrint('ToDo fetch error: $e');
      throw Exception('Network error: $e');
    }
  }
}