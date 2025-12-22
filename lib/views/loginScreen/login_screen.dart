import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/common/routes.dart';
import '../../core/common/utils.dart';
import '../../providers/auth_provider/auth_provider.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _usernameCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();

  bool _isPasswordHidden = true;
  bool _rememberMe = false;

  int _failedAttempts = 0;
  DateTime? _lockUntil;

  @override
  void initState() {
    super.initState();
    _loadFailedAttempts();
  }

  @override
  void dispose() {
    _usernameCtrl.dispose();
    _passwordCtrl.dispose();
    super.dispose();
  }

  /// 🔹 COMMON INPUT DECORATION (SAME AS REGISTER)
  InputDecoration _inputDecoration({
    required String hint,
    required IconData icon,
    Widget? suffixIcon,
  }) {
    return InputDecoration(
      hintText: hint,
      prefixIcon: Icon(icon),
      suffixIcon: suffixIcon,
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

  /// 🔹 LOAD FAILED ATTEMPTS
  Future<void> _loadFailedAttempts() async {
    final prefs = await SharedPreferences.getInstance();
    _failedAttempts = prefs.getInt('failed_attempts') ?? 0;
    final lockTime = prefs.getInt('lock_until');
    if (lockTime != null) {
      _lockUntil = DateTime.fromMillisecondsSinceEpoch(lockTime);
    }
  }

  Future<void> _saveFailedAttempts() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('failed_attempts', _failedAttempts);
    if (_lockUntil != null) {
      await prefs.setInt(
        'lock_until',
        _lockUntil!.millisecondsSinceEpoch,
      );
    }
  }

  bool _isLocked() {
    if (_lockUntil == null) return false;
    return DateTime.now().isBefore(_lockUntil!);
  }

  /// 🔹 LOGIN
  Future<void> _login() async {
    if (_isLocked()) {
      showSnackBarMsg(
        context,
        'Login locked. Try again later',
        Colors.red,
      );
      return;
    }

    final authProvider =
    Provider.of<AuthProvider>(context, listen: false);

    final success = await authProvider.login(
      _usernameCtrl.text.trim(),
      _passwordCtrl.text.trim(),
    );

    if (success) {
      final prefs = await SharedPreferences.getInstance();
      if (_rememberMe) {
        await prefs.setBool('remember_me', true);
      }

      _failedAttempts = 0;
      _lockUntil = null;
      await _saveFailedAttempts();

      showSnackBarMsg(context, 'Login successful', Colors.green);

      Navigator.pushNamedAndRemoveUntil(
        context,
        CustomRoutes.dashboard,
            (_) => false,
      );
    } else {
      _failedAttempts++;
      if (_failedAttempts >= 3) {
        _lockUntil = DateTime.now().add(
          const Duration(minutes: 5),
        );
      }
      await _saveFailedAttempts();
      showSnackBarMsg(context, 'Invalid credentials', Colors.red);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLocked()) {
      return Scaffold(
        body: Center(
          child: Text(
            'Locked until ${_lockUntil!.toLocal()}',
          ),
        ),
      );
    }

    return Scaffold(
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

          /// 🔹 LOGIN CARD
          Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24),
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
                      "Task App",
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 35),

                    /// USERNAME
                    TextField(
                      controller: _usernameCtrl,
                      decoration: _inputDecoration(
                        hint: "Username",
                        icon: Icons.person_outline,
                      ),
                    ),

                    const SizedBox(height: 18),

                    /// PASSWORD
                    TextField(
                      controller: _passwordCtrl,
                      obscureText: _isPasswordHidden,
                      decoration: _inputDecoration(
                        hint: "Password",
                        icon: Icons.lock_outline,
                        suffixIcon: IconButton(
                          icon: Icon(
                            _isPasswordHidden
                                ? Icons.visibility_off
                                : Icons.visibility,
                            color: Colors.grey,
                          ),
                          onPressed: () {
                            setState(() {
                              _isPasswordHidden = !_isPasswordHidden;
                            });
                          },
                        ),
                      ),
                    ),

                    const SizedBox(height: 10),

                    /// REMEMBER ME
                    Row(
                      children: [
                        Checkbox(
                          value: _rememberMe,
                          onChanged: (v) =>
                              setState(() => _rememberMe = v!),
                        ),
                        const Text('Remember Me'),
                      ],
                    ),

                    const SizedBox(height: 35),

                    /// LOGIN BUTTON
                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: ElevatedButton(
                        onPressed: _login,
                        style: ElevatedButton.styleFrom(
                          backgroundColor:
                          const Color(0xff5B86E5),
                          shape: RoundedRectangleBorder(
                            borderRadius:
                            BorderRadius.circular(14),
                          ),
                        ),
                        child: const Text(
                          "LOGIN",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    /// REGISTER LINK
                    TextButton(
                      onPressed: () => Navigator.pushNamed(
                        context,
                        CustomRoutes.register,
                      ),
                      child: const Text(
                        'New? Register',
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
