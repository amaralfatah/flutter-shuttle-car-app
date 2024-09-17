import 'package:flutter/material.dart';
import 'package:shuttle_car/presentation/screens/login_screen.dart';
import 'package:shuttle_car/presentation/screens/main_screen.dart';
import 'package:shuttle_car/presentation/screens/register_screen.dart';
import 'package:shuttle_car/presentation/screens/splash_screen.dart';
class AppRoutes {
  static const splash = '/splash';
  static const login = '/login';
  static const register = '/register';
  static const main = '/main';

  static Map<String, WidgetBuilder> get routes {
    return {
      splash: (context) => SplashScreen(),
      login: (context) => LoginScreen(),
      register: (context) => RegisterScreen(),
      main: (context) => MainScreen(),
    };
  }
}
