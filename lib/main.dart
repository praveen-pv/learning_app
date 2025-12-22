import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'core/common/routes.dart';
import 'providers/auth_provider/auth_provider.dart';
import 'providers/theme_provider/theme_provider.dart';
import 'providers/totdo_provider/todo_provider.dart';

import 'views/HomeScreen/home_screen.dart';
import 'views/loginScreen/login_screen.dart';
import 'views/profile_screen/profile_screen.dart';
import 'views/register_Screen/register_screen.dart';
import 'views/setting_screen/settings_screen.dart';
import 'views/splashscreen/splash_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SharedPreferences.getInstance();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => ToDoProvider()),
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(412, 917),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, __) {
        return Consumer<ThemeProvider>(
          builder: (context, themeProvider, _) {
            return MaterialApp(
              debugShowCheckedModeBanner: false,
              title: 'Task App',

              /// 🌞 LIGHT THEME
              theme: ThemeData(
                brightness: Brightness.light,
                scaffoldBackgroundColor: const Color(0xffEEF3F8),
                cardColor: Colors.white,
                textTheme: const TextTheme(
                  bodyMedium: TextStyle(color: Colors.black),
                  bodyLarge: TextStyle(color: Colors.black),
                  titleMedium: TextStyle(color: Colors.black),
                ),
                appBarTheme: const AppBarTheme(
                  backgroundColor: Color(0xff5B86E5),
                  foregroundColor: Colors.white,
                  elevation: 0,
                ),
              ),

              /// 🌙 DARK THEME
              darkTheme: ThemeData(
                brightness: Brightness.dark,
                scaffoldBackgroundColor: const Color(0xff121212),
                cardColor: const Color(0xff1E1E1E),
                textTheme: const TextTheme(
                  bodyMedium: TextStyle(color: Colors.white),
                  bodyLarge: TextStyle(color: Colors.white),
                  titleMedium: TextStyle(color: Colors.white),
                ),
                appBarTheme: const AppBarTheme(
                  backgroundColor: Colors.black,
                  foregroundColor: Colors.white,
                  elevation: 0,
                ),
              ),


              themeMode: themeProvider.isDarkMode
                  ? ThemeMode.dark
                  : ThemeMode.light,

              initialRoute: CustomRoutes.splash,
              routes: {
                CustomRoutes.splash: (_) => const SplashScreen(),
                CustomRoutes.login: (_) => const LoginScreen(),
                CustomRoutes.register: (_) => const RegisterScreen(),
                CustomRoutes.dashboard: (_) => const HomeScreen(),
                CustomRoutes.profile: (_) => const ProfileScreen(),
                CustomRoutes.settings: (_) => const SettingsScreen(),
              },
            );
          },
        );
      },
    );
  }
}
