import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'app/routes/app_pages.dart';
import 'app/routes/app_routes.dart';
import 'app/services/auth_service.dart';
import 'app/services/betting_service.dart';
import 'app/services/theme_service.dart';
import 'app/controllers/auth_controller.dart';
import 'app/controllers/betting_controller.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize GetStorage
  await GetStorage.init();
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Sales Bets',
      debugShowCheckedModeBanner: false,
      theme: ThemeService().lightTheme,
      darkTheme: ThemeService().darkTheme,
      themeMode: ThemeService().getThemeMode(),
      initialRoute: AppRoutes.splash,
      getPages: AppPages.pages,
      
      // Initialize services and controllers
      initialBinding: InitialBinding(),
      
      // Default transition
      defaultTransition: Transition.fade,
      transitionDuration: const Duration(milliseconds: 300),
    );
  }
}

class InitialBinding implements Bindings {
  @override
  void dependencies() {
    // Initialize services
    Get.lazyPut(() => AuthService());
    Get.lazyPut(() => BettingService());
    Get.lazyPut(() => ThemeService());
    
    // Initialize controllers
    Get.lazyPut(() => AuthController());
    Get.lazyPut(() => BettingController());
  }
}
