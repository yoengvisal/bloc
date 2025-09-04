import 'package:bloctest/ui/splash/screen/splash_screen.dart';
import 'package:get/get.dart';

import '../ui/auth/screen/login_screen.dart';

class RouteName {
  static const String login = '/login';
  static const String splash = '/splash';
}

class AppRoutes {
  static final pages = [
    GetPage(name: RouteName.login, page: () => const LoginScreen()),
    GetPage(name: RouteName.splash, page: () => const SplashScreen()),
  ];
}