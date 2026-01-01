import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:task/views/onboarding_screen/onbaording_screen1.dart';
import 'package:get/get.dart';
import 'package:task/views/onboarding_screen/onboarding_screen2.dart';
import 'controller/home_controller.dart';
import 'controller/navigation_controller.dart';
import 'controller/onboarding_controller.dart';
import 'controller/vedio_controller.dart';
import 'core/common/routes.dart';

import 'views/HomeScreen/home_screen.dart';


Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  Get.put(OnboardingController());
  Get.put(BottomNavController(), permanent: true);
   Get.put(HomeController());
   Get.put(VideoController());

  runApp(

      const MyApp(),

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
      child: GetMaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Flutter Demo',


        theme: ThemeData.light(),
        darkTheme: ThemeData.dark(),
        initialRoute: AppRoutes.onboarding1,
        getPages: [
          GetPage(name: AppRoutes.onboarding1, page: () => OnboardingScreen()),
         // GetPage(name: AppRoutes.onboarding2, page: () => OnboardingPage2()),
         GetPage(name: AppRoutes.home, page: () =>  HomeScreen()),
        ],

      ),
    );
  }

}
