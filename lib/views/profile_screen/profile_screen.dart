import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../models/user_model.dart';
import '../../providers/auth_provider/auth_provider.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _formKey = GlobalKey<FormState>();

  final _usernameCtrl = TextEditingController();
  final _fullNameCtrl = TextEditingController();
  final _dobCtrl = TextEditingController();

  File? _profileImage;
  bool _hasChanges = false;

  late UserModel _originalUser;
  final ImagePicker _picker = ImagePicker();

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  /// 🔹 Load existing user data
  Future<void> _loadProfile() async {
    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    await authProvider.loadSession();

    if (authProvider.currentUser != null) {
      _originalUser = authProvider.currentUser!;

      _usernameCtrl.text = _originalUser.username;
      _fullNameCtrl.text = _originalUser.fullName;
      _dobCtrl.text = _originalUser.dob;

      if (_originalUser.profilePicPath.isNotEmpty) {
        _profileImage = File(_originalUser.profilePicPath);
      }
      setState(() {});
    }
  }

  /// 🔹 Pick profile image
  Future<void> _pickImage() async {
    final picked = await _picker.pickImage(source: ImageSource.gallery);
    if (picked != null) {
      setState(() {
        _profileImage = File(picked.path);
        _hasChanges = true;
      });
    }
  }

  /// 🔹 Pick DOB
  Future<void> _pickDob() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() {
        _dobCtrl.text = DateFormat('yyyy-MM-dd').format(picked);
        _hasChanges = true;
      });
    }
  }

  /// 🔹 Profile completeness
  double _profileCompletion() {
    int filled = 0;
    if (_usernameCtrl.text.isNotEmpty) filled++;
    if (_fullNameCtrl.text.isNotEmpty) filled++;
    if (_dobCtrl.text.isNotEmpty) filled++;
    if (_profileImage != null) filled++;
    return filled / 4;
  }

  /// 🔹 Save profile
  Future<void> _saveProfile() async {
    if (!_formKey.currentState!.validate()) return;

    final updatedUser = UserModel(
      username: _usernameCtrl.text.trim(),
      fullName: _fullNameCtrl.text.trim(),
      password: _originalUser.password,
      dob: _dobCtrl.text.trim(),
      profilePicPath: _profileImage?.path ?? '',
    );

    final prefs = await SharedPreferences.getInstance();
    final usersJson = prefs.getString('local_users');

    if (usersJson != null) {
      final List users = jsonDecode(usersJson);
      final index =
      users.indexWhere((u) => u['username'] == _originalUser.username);

      if (index != -1) {
        users[index] = updatedUser.toMap();
        await prefs.setString('local_users', jsonEncode(users));
        await prefs.setString(
            'current_user', jsonEncode(updatedUser.toMap()));
      }
    }

    Provider.of<AuthProvider>(context, listen: false).loadSession();

    setState(() => _hasChanges = false);

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text(
            'Profile updated successfully',
            style: TextStyle(color: Colors.white),
          ),
          backgroundColor: Colors.green.shade600,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          duration: const Duration(seconds: 2),
        ),
      );
      Navigator.pop(context);
    }
  }

  /// 🔹 Unsaved changes dialog
  Future<bool> _onWillPop() async {
    if (!_hasChanges) return true;

    final result = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Unsaved Changes'),
        content:
        const Text('You have unsaved changes. Discard them and leave?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Stay'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Discard'),
          ),
        ],
      ),
    );
    return result ?? false;
  }

  /// 🔹 Common InputDecoration (same as Register)
  InputDecoration _inputDecoration(String hint, IconData icon) {
    return InputDecoration(
      hintText: hint,
      prefixIcon: Icon(icon),
      filled: true,
      fillColor: const Color(0xffF2F4F8),
      contentPadding:
      const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide.none,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: _onWillPop,
      child: Scaffold(
        backgroundColor: const Color(0xffEEF3F8),
        body: Stack(
          children: [
            /// 🔹 CURVED HEADER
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

            /// 🔹 BACK ARROW
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.only(left: 8, top: 8),
                child: IconButton(
                  icon: const Icon(Icons.arrow_back, color: Colors.white),
                  onPressed: () async {
                    final canPop = await _onWillPop();
                    if (canPop && mounted) {
                      Navigator.pop(context);
                    }
                  },
                ),
              ),
            ),

            /// 🔹 CARD CONTENT
            Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Form(
                  key: _formKey,
                  onChanged: () => setState(() => _hasChanges = true),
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
                        const Text(
                          "Edit Profile",
                          style: TextStyle(
                              fontSize: 26, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 30),

                        /// 🔹 PROFILE IMAGE
                        GestureDetector(
                          onTap: _pickImage,
                          child: CircleAvatar(
                            radius: 50,
                            backgroundImage: _profileImage != null
                                ? FileImage(_profileImage!)
                                : null,
                            child: _profileImage == null
                                ? const Icon(Icons.add_photo_alternate,
                                size: 50, color: Colors.grey)
                                : null,
                          ),
                        ),

                        const SizedBox(height: 24),

                        TextFormField(
                          controller: _usernameCtrl,
                          decoration:
                          _inputDecoration("Username", Icons.person_outline),
                          validator: (v) =>
                          v == null || v.isEmpty ? 'Required' : null,
                        ),

                        const SizedBox(height: 18),

                        TextFormField(
                          controller: _fullNameCtrl,
                          decoration: _inputDecoration(
                              "Full Name", Icons.account_circle_outlined),
                          validator: (v) =>
                          v == null || v.isEmpty ? 'Required' : null,
                        ),

                        const SizedBox(height: 18),

                        TextFormField(
                          controller: _dobCtrl,
                          readOnly: true,
                          onTap: _pickDob,
                          decoration: _inputDecoration(
                              "Date of Birth", Icons.calendar_today_outlined),
                          validator: (v) =>
                          v == null || v.isEmpty ? 'Required' : null,
                        ),

                        const SizedBox(height: 24),

                        LinearProgressIndicator(value: _profileCompletion()),
                        const SizedBox(height: 8),
                        Text(
                          'Profile Completion: ${(_profileCompletion() * 100).toInt()}%',
                          style: const TextStyle(fontWeight: FontWeight.w500),
                        ),

                        const SizedBox(height: 30),

                        if (_hasChanges)
                          SizedBox(
                            width: double.infinity,
                            height: 52,
                            child: ElevatedButton(
                              onPressed: _saveProfile,
                              style: ElevatedButton.styleFrom(
                                backgroundColor:
                                const Color(0xff5B86E5),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(14),
                                ),
                              ),
                              child: const Text(
                                "SAVE CHANGES",
                                style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _usernameCtrl.dispose();
    _fullNameCtrl.dispose();
    _dobCtrl.dispose();
    super.dispose();
  }
}
