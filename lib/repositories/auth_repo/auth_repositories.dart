import 'dart:convert';
import 'package:flutter/cupertino.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:task/models/user_model.dart'; // Assume your model

class AuthRepositories {
  Future<UserModel?> userLogin({
    required String username,
    required String password,
  }) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final userJson = prefs.getString('user_data');
      if (userJson == null) return null;
      final userMap = jsonDecode(userJson);
      if (userMap['username'] == username && userMap['password'] == password) { // In real: hash password
        return UserModel.fromMap(userMap); // Update your model if needed
      }
      return null;
    } catch (e) {
      debugPrint("Local login error: $e");
      return null;
    }
  }

  Future<bool> checkUserExist() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool('isLoggedIn') ?? false;
  }

  Future<void> clearUserData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }
}