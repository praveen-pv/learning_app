// providers/todo_provider.dart (Updated: Uses Repository pattern, debouncing with Timer, offline handling, full states)
import 'dart:async';
import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import '../../models/todo_model.dart';
import '../../repositories/todo_repo/todo_repository.dart';


class ToDoProvider extends ChangeNotifier {
  final ToDoRepository _todoRepo = ToDoRepository(); // Inject repo
  List<ToDoModel> _todos = [];
  List<ToDoModel> _filteredTodos = []; // For search
  bool _isLoading = false;
  bool _isLoadingMore = false;
  String? _error;
  int _page = 1; // Start from 1 for JSONPlaceholder
  final int _limit = 20;
  String _searchQuery = '';
  Timer? _debounceTimer; // For debouncing search

  List<ToDoModel> get todos => _searchQuery.isEmpty ? _todos : _filteredTodos;
  bool get isLoading => _isLoading;
  bool get isLoadingMore => _isLoadingMore;
  String? get error => _error;
  bool get hasMoreData => true; // JSONPlaceholder has 200 items; assume infinite for test
  bool get isEmpty => _todos.isEmpty;

  bool _isOnline = true;

  ToDoProvider() {
    _checkConnectivity();
    _loadCachedTodos(); // Load cache on init
  }

  @override
  void dispose() {
    _debounceTimer?.cancel();
    super.dispose();
  }

  // Check network connectivity
  Future<void> _checkConnectivity() async {
    try {
      final connectivityResult = await Connectivity().checkConnectivity();
      _isOnline = connectivityResult != ConnectivityResult.none;
      if (_isOnline && _todos.isEmpty) {
        await fetchTodos(isRefresh: true); // Auto-fetch if online and empty
      }
      notifyListeners();
    } catch (e) {
      debugPrint('Connectivity check error: $e');
    }
  }

  // Fetch To-Dos via repo (handles pagination)
  Future<void> fetchTodos({bool isRefresh = false}) async {
    if (!_isOnline && !isRefresh) {
      _error = 'Offline: Showing cached data';
      notifyListeners();
      return; // Don't fetch if offline unless refresh (which could sync)
    }

    if (!isRefresh) {
      _isLoading = true;
      _error = null;
      notifyListeners();
    }

    try {
      final newTodos = await _todoRepo.fetchTodos(page: _page, limit: _limit);
      if (isRefresh) {
        _todos = newTodos;
        _page = 2; // Reset for next page
      } else {
        _todos.addAll(newTodos);
        _page++;
      }
      _saveToCache(); // Persist locally
      _error = null;
    } catch (e) {
      _error = 'Failed to fetch To-Dos: $e';
      if (_todos.isEmpty) {
        await _loadCachedTodos(); // Fallback to cache
      }
    } finally {
      if (!isRefresh) _isLoading = false;
      notifyListeners();
    }
  }

  // Load cached To-Dos (display offline)
  Future<void> _loadCachedTodos() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final cachedJson = prefs.getString('cached_todos');
      if (cachedJson != null && cachedJson.isNotEmpty) {
        final List<dynamic> data = jsonDecode(cachedJson);
        _todos = data.map((json) => ToDoModel.fromJson(json)).toList();
        debugPrint('Loaded ${_todos.length} cached To-Dos');
        notifyListeners();
      }
    } catch (e) {
      debugPrint('Cache load error: $e');
    }
  }

  // Save To-Dos to cache (with favorites/completed updates)
  Future<void> _saveToCache() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final cacheData = _todos.map((t) => t.toJson()).toList();
      await prefs.setString('cached_todos', jsonEncode(cacheData));
      debugPrint('Saved ${_todos.length} To-Dos to cache');
    } catch (e) {
      debugPrint('Cache save error: $e');
    }
  }

  // Search with debouncing (500ms delay)
  void searchTodos(String query) {
    _searchQuery = query;
    _debounceTimer?.cancel();
    _debounceTimer = Timer(const Duration(milliseconds: 500), () {
      if (_searchQuery.isEmpty) {
        _filteredTodos = _todos; // Show all
      } else {
        _filteredTodos = _todos
            .where((todo) => todo.title.toLowerCase().contains(_searchQuery.toLowerCase()))
            .toList();
      }
      notifyListeners();
    });
  }

  // Toggle favorite (local, save to cache)
  void toggleFavorite(ToDoModel todo) {
    final index = _todos.indexOf(todo);
    if (index != -1) {
      _todos[index] = todo.copyWith(favorite: !todo.favorite); // Use copyWith for immutability
      _saveToCache(); // Persist change
      notifyListeners();
    }
  }

  // Toggle completed (local, no cache needed as it's UI-only for test)
  void toggleCompleted(ToDoModel todo) {
    final index = _todos.indexOf(todo);
    if (index != -1) {
      _todos[index] = todo.copyWith(completed: !todo.completed);
      notifyListeners();
    }
  }

  // Load more (lazy loading on scroll end)
  Future<void> loadMore() async {
    if (_isLoadingMore || !_isOnline || !hasMoreData) return;
    _isLoadingMore = true;
    notifyListeners();
    await fetchTodos(); // Appends to list
    _isLoadingMore = false;
    notifyListeners();
  }

  // Pull-to-refresh (full reload)
  Future<void> refresh() async {
    _page = 1; // Reset page
    await fetchTodos(isRefresh: true);
  }

  // Clear cache (for settings)
  Future<void> clearCache() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('cached_todos');
    _todos.clear();
    _filteredTodos.clear();
    notifyListeners();
  }
}