// // models/user_model.dart (New File: Create this)
// import 'dart:convert';
//
// class UserModel {
//   final String username;
//   final String fullName;
//   final String dob;
//   final String? profilePicPath;
//
//   // Add more fields if needed (e.g., id from your original)
//
//   UserModel({
//     required this.username,
//     required this.fullName,
//     required this.dob,
//     this.profilePicPath,
//   });
//
//   factory UserModel.fromMap(Map<String, dynamic> map) {
//     return UserModel(
//       username: map['username'] ?? '',
//       fullName: map['fullName'] ?? '',
//       dob: map['dob'] ?? '',
//       profilePicPath: map['profilePicPath'],
//     );
//   }
//
//   factory UserModel.fromJson(String source) =>
//       UserModel.fromMap(json.decode(source));
//
//   Map<String, dynamic> toMap() {
//     return {
//       'username': username,
//       'fullName': fullName,
//       'dob': dob,
//       'profilePicPath': profilePicPath,
//     };
//   }
//
//   String toJson() => json.encode(toMap());
//
// }

// models/user_model.dart
class UserModel {
  final String username;
  final String fullName;
  final String password;
  final String dob;
  final String profilePicPath;

  UserModel({
    required this.username,
    required this.fullName,
    required this.password,
    required this.dob,
    required this.profilePicPath,
  });

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      username: map['username'],
      fullName: map['fullName'],
      password: map['password'],
      dob: map['dob'],
      profilePicPath: map['profilePicPath'],
    );
  }

  Map<String, dynamic> toMap() => {
    'username': username,
    'fullName': fullName,
    'password': password,
    'dob': dob,
    'profilePicPath': profilePicPath,
  };
}
