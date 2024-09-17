import 'package:flutter/material.dart';
import 'package:shuttle_car/presentation/screens/LoginScreen.dart';
import 'package:shuttle_car/presentation/screens/MainScreen.dart';
import 'package:shuttle_car/presentation/screens/RegisterScreen.dart';
import 'package:shuttle_car/presentation/screens/SplashScreen.dart';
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
