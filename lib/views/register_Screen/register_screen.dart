//register screen
import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../core/common/routes.dart';
import '../../core/common/utils.dart'; // Assume your SnackBar util
import '../../models/user_model.dart';
import '../../providers/auth_provider/auth_provider.dart';
import 'package:intl/intl.dart'; // For DOB

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _usernameCtrl = TextEditingController();
  final _fullNameCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  final _dobCtrl = TextEditingController();
  File? _profilePic;
  bool _isLoading = false;
  bool _isPasswordHidden = true; // Added for password visibility toggle
  DateTime? _selectedDob;
  final ImagePicker _picker = ImagePicker();

  @override
  void dispose() {
    _usernameCtrl.dispose();
    _fullNameCtrl.dispose();
    _passwordCtrl.dispose();
    _dobCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    final picked = await _picker.pickImage(source: ImageSource.gallery); // Or camera
    if (picked != null) {
      setState(() => _profilePic = File(picked.path));
    }
  }

  Future<void> _pickDob() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() {
        _selectedDob = picked;
        _dobCtrl.text = DateFormat('yyyy-MM-dd').format(picked);
      });
    }
  }

  String? _validateUsername(String? value) {
    if (value == null || value.isEmpty) return 'Username required';
    if (value.length < 3) return 'Min 3 chars';
    // Unique check: Load existing from SharedPrefs
    return null; // Implement full check in submit
  }

  String? _validatePassword(String? value) {
    if (value == null || value.isEmpty) return 'Password required';
    if (value.length < 8 || !RegExp(r'[!@#$%^&*]').hasMatch(value)) return 'Min 8 chars + special char';
    return null;
  }
  Future<void> _register() async {
    if (!_formKey.currentState!.validate()) return;

    final authProvider = Provider.of<AuthProvider>(context, listen: false);

    final user = UserModel(
      username: _usernameCtrl.text.trim(),
      fullName: _fullNameCtrl.text.trim(),
      password: _passwordCtrl.text.trim(),
      dob: _dobCtrl.text.trim(),
      profilePicPath: _profilePic?.path ?? '',
    );

    final success = await authProvider.register(user);

    if (!success) {
      showSnackBarMsg(context, 'Username already exists', Colors.red);
      return;
    }

    showSnackBarMsg(context, 'Registered successfully', Colors.green);
    Navigator.pushNamedAndRemoveUntil(
      context,
      CustomRoutes.dashboard,
          (_) => false,
    );
  }

  // Future<void> _register() async {
  //   if (!_formKey.currentState!.validate()) return;
  //   // Unique username check
  //   final prefs = await SharedPreferences.getInstance();
  //   final existingUserJson = prefs.getString('user_data');
  //   if (existingUserJson != null) {
  //     final existing = jsonDecode(existingUserJson);
  //     if (existing['username'] == _usernameCtrl.text) {
  //       showSnackBarMsg(context, 'Username already exists', Colors.red);
  //       return;
  //     }
  //   }
  //   setState(() => _isLoading = true);
  //   // Simulate save (local)
  //   final userData = {
  //     'username': _usernameCtrl.text,
  //     'fullName': _fullNameCtrl.text,
  //     'dob': _dobCtrl.text,
  //     'profilePicPath': _profilePic?.path ?? '',
  //   };
  //   await prefs.setString('user_data', jsonEncode(userData));
  //   await prefs.setBool('isLoggedIn', true); // Set session
  //   final authProvider = Provider.of<AuthProvider>(context, listen: false);
  //   await authProvider.getUserData(); // Refresh Provider
  //   setState(() => _isLoading = false);
  //   showSnackBarMsg(context, 'Registered successfully! Logging in...', Colors.green);
  //   Navigator.pushNamedAndRemoveUntil(context, CustomRoutes.dashboard, (route) => false);
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffEEF3F8),
      body: Stack(
        children: [
          // Curved background matching login
          Container(
            width: double.infinity,
            height: MediaQuery.of(context).size.height * 0.38,
            decoration: const BoxDecoration(
              color: Color(0xff5B86E5),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(40),
                bottomRight: Radius.circular(40),
              ),
            ),
          ),
          Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Form(
                key: _formKey,
                child: Container(
                  padding: const EdgeInsets.all(28),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.15),
                        blurRadius: 25,
                        offset: const Offset(0, 15),
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Title matching login style
                      const Text(
                        "Task App",
                        style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 35),


                      // Profile Pic
                      GestureDetector(
                        onTap: _pickImage,
                        child: CircleAvatar(
                          radius: 50,
                          backgroundImage: _profilePic != null ? FileImage(_profilePic!) : null,
                          child: _profilePic == null
                              ? const Icon(Icons.add_photo_alternate, size: 50, color: Colors.grey)
                              : null,
                        ),
                      ),
                      const SizedBox(height: 18),
                      // Username field
                      TextFormField(
                        controller: _usernameCtrl,
                        validator: _validateUsername,
                        decoration:  InputDecoration(
                          hintText: "Username ",
                          prefixIcon: Icon(Icons.person_outline),
                          filled: true,
                          fillColor: Color(0xffF2F4F8),
                          contentPadding: EdgeInsets.symmetric(vertical: 16, horizontal: 20),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(14),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                      const SizedBox(height: 18),
                      // Full Name field
                      TextFormField(
                        controller: _fullNameCtrl,
                        validator: (v) => v?.isEmpty ?? true ? 'Required' : null,
                        decoration: InputDecoration(
                          hintText: "Full Name",
                          prefixIcon: Icon(Icons.account_circle_outlined),
                          filled: true,
                          fillColor: Color(0xffF2F4F8),
                          contentPadding: EdgeInsets.symmetric(vertical: 16, horizontal: 20),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(14),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                      const SizedBox(height: 18),
                      // Password field with toggle matching login
                      TextFormField(
                        controller: _passwordCtrl,
                        obscureText: _isPasswordHidden,
                        validator: _validatePassword,
                        decoration: InputDecoration(
                          hintText: "Password",
                          prefixIcon: Icon(Icons.lock_outline),
                          suffixIcon: IconButton(
                            icon: Icon(
                              _isPasswordHidden ? Icons.visibility_off : Icons.visibility,
                              color: Colors.grey,
                            ),
                            onPressed: () {
                              setState(() {
                                _isPasswordHidden = !_isPasswordHidden;
                              });
                            },
                          ),
                          filled: true,
                          fillColor: Color(0xffF2F4F8),
                          contentPadding: EdgeInsets.symmetric(vertical: 16, horizontal: 20),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(14),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                      const SizedBox(height: 18),
                      // DOB field (readOnly with tap)
                      TextFormField(
                        controller: _dobCtrl,
                        readOnly: true,
                        validator: (v) => v?.isEmpty ?? true ? 'Required' : null,
                        decoration: InputDecoration(
                          hintText: "Date of Birth",
                          prefixIcon: Icon(Icons.calendar_today_outlined),
                          filled: true,
                          fillColor: Color(0xffF2F4F8),
                          contentPadding: EdgeInsets.symmetric(vertical: 16, horizontal: 20),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(14),
                            borderSide: BorderSide.none,
                          ),
                        ),
                        onTap: _pickDob,
                      ),

                      const SizedBox(height: 35),
                      // Button matching login style
                      SizedBox(
                        width: double.infinity,
                        height: 52,
                        child: ElevatedButton(
                          onPressed: _isLoading ? null : _register,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xff5B86E5),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                            elevation: 0,
                          ),
                          child: _isLoading
                              ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                            ),
                          )
                              : const Text(
                            "REGISTER",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 1,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      // Bottom link matching login
                      TextButton(
                        onPressed: () => Navigator.pushNamed(context, CustomRoutes.login),
                        child: const Text('Already have account? Login'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}