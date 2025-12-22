// import 'dart:convert';
// import 'package:flutter/foundation.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:task/repositories/auth_repo/auth_repositories.dart';
// import '../../models/user_model.dart';
//
// class AuthProvider extends ChangeNotifier {
//   final _authRepo = AuthRepositories();
//   bool _isLoading = false;
//   UserModel? _user;
//   String? _error;
//
//   bool get isLoading => _isLoading;
//   UserModel? get user => _user;
//   String? get error => _error;
//
//   Future<UserModel?> userLogin({
//     required String username,
//     required String password,
//   }) async {
//     _isLoading = true;
//     _error = null;
//     notifyListeners();
//     try {
//       final user = await _authRepo.userLogin(username: username, password: password);
//       _isLoading = false;
//       if (user != null) {
//         _user = user;
//         final prefs = await SharedPreferences.getInstance();
//         await prefs.setString('user_data', jsonEncode(user.toMap())); // Save/overwrite
//         notifyListeners();
//         return user;
//       } else {
//         _error = 'Invalid credentials';
//         notifyListeners();
//         return null;
//       }
//     } catch (e) {
//       _isLoading = false;
//       _error = 'Login failed';
//       notifyListeners();
//       return null;
//     }
//   }
//
//   Future<void> getUserData() async {
//     try {
//       final prefs = await SharedPreferences.getInstance();
//       final userString = prefs.getString('user_data');
//       if (userString != null) {
//         _user = UserModel.fromMap(jsonDecode(userString));
//         notifyListeners();
//       }
//     } catch (e) {
//       debugPrint("Get user error: $e");
//     }
//   }
//
//   Future<void> clearUserData() async {
//     await _authRepo.clearUserData();
//     _user = null;
//     _error = null;
//     notifyListeners();
//   }
// }
// // providers/auth_provider/auth_provider.dart
// import 'dart:convert';
//
// import 'package:flutter/foundation.dart';
// import 'package:shared_preferences/shared_preferences.dart';
//
// import '../../models/user_model.dart';
//
// class AuthProvider extends ChangeNotifier {
//   bool isLoading = false;
//   UserModel? currentUser;
//
//   Future<void> loadSession() async {
//     final prefs = await SharedPreferences.getInstance();
//     final userJson = prefs.getString('current_user');
//     if (userJson != null) {
//       currentUser = UserModel.fromMap(jsonDecode(userJson));
//       notifyListeners();
//     }
//   }
//
//   Future<bool> login(String username, String password) async {
//     final prefs = await SharedPreferences.getInstance();
//     final usersJson = prefs.getString('local_users');
//     if (usersJson == null) return false;
//
//     final users = List<Map<String, dynamic>>.from(jsonDecode(usersJson));
//     final user = users.firstWhere(
//           (u) => u['username'] == username && u['password'] == password,
//       orElse: () => {},
//     );
//
//     if (user.isEmpty) return false;
//
//     currentUser = UserModel.fromMap(user);
//     await prefs.setString('current_user', jsonEncode(user));
//     await prefs.setBool('is_logged_in', true);
//     notifyListeners();
//     return true;
//   }
//
//   Future<void> logout() async {
//     final prefs = await SharedPreferences.getInstance();
//     await prefs.clear();
//     currentUser = null;
//     notifyListeners();
//   }
// }
import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../models/user_model.dart';

class AuthProvider extends ChangeNotifier {
  bool isLoading = false;
  UserModel? currentUser;

  /// Load logged-in session (used by Splash & Profile)
  Future<void> loadSession() async {
    final prefs = await SharedPreferences.getInstance();
    final userJson = prefs.getString('current_user');
    if (userJson != null) {
      currentUser = UserModel.fromMap(jsonDecode(userJson));
      notifyListeners();
    }
  }

  /// LOGIN (used by LoginScreen)
  Future<bool> login(String username, String password) async {
    isLoading = true;
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    final usersJson = prefs.getString('local_users');

    if (usersJson == null) {
      isLoading = false;
      notifyListeners();
      return false;
    }

    final List users = jsonDecode(usersJson);
    final user = users.firstWhere(
          (u) => u['username'] == username && u['password'] == password,
      orElse: () => null,
    );

    if (user == null) {
      isLoading = false;
      notifyListeners();
      return false;
    }

    currentUser = UserModel.fromMap(user);
    await prefs.setString('current_user', jsonEncode(user));
    await prefs.setBool('is_logged_in', true);

    isLoading = false;
    notifyListeners();
    return true;
  }

  /// REGISTER (used by RegisterScreen)
  Future<bool> register(UserModel newUser) async {
    isLoading = true;
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    final usersJson = prefs.getString('local_users');

    List users = usersJson != null ? jsonDecode(usersJson) : [];

    // Username must be unique
    final exists = users.any((u) => u['username'] == newUser.username);
    if (exists) {
      isLoading = false;
      notifyListeners();
      return false;
    }

    users.add(newUser.toMap());
    await prefs.setString('local_users', jsonEncode(users));

    // Auto login after register
    await prefs.setString('current_user', jsonEncode(newUser.toMap()));
    await prefs.setBool('is_logged_in', true);
    currentUser = newUser;

    isLoading = false;
    notifyListeners();
    return true;
  }

  /// LOGOUT (used by Drawer / Settings)
  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    currentUser = null;
    notifyListeners();
  }
}
