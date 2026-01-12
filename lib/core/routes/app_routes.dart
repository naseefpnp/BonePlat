import 'package:flutter/material.dart';
import 'package:what_if/presentation/image_generation/image_generation.dart';
import 'package:what_if/presentation/splash/splash.dart';

class AppRoutes {
  static const String splashScreen = '/splash_screen';
  static const String homeScreen = '/home_screen';

  static Map<String, WidgetBuilder> routes = {
    splashScreen: (context) => const SplashScreen(),
    homeScreen: (context) => const HomeScreen(),
  };
}
