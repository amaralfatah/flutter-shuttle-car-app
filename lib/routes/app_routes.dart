import 'package:flutter/material.dart';
import 'package:shuttle_car/presentation/screens/change_password_screen.dart';
import 'package:shuttle_car/presentation/screens/forgot_password_screen.dart';
import 'package:shuttle_car/presentation/screens/login_screen.dart';
import 'package:shuttle_car/presentation/screens/main_screen.dart';
import 'package:shuttle_car/presentation/screens/register_screen.dart';
import 'package:shuttle_car/presentation/screens/splash_screen.dart';
import 'package:shuttle_car/presentation/screens/ticket_screen.dart';
import 'package:shuttle_car/presentation/screens/verifikasi_otp_screen.dart';

class AppRoutes {
  static const splash = '/splash';
  static const login = '/login';
  static const register = '/register';
  static const main = '/main';
  static const ticket = '/ticket';
  static const forgotPassword = '/forgotPassword';
  static const verifikasiOtp = '/verifikasiOtp';
  static const changePassword = '/changePassword';

  static Map<String, WidgetBuilder> get routes {
    return {
      splash: (context) => const SplashScreen(),
      login: (context) => const LoginScreen(),
      register: (context) => const RegisterScreen(),
      main: (context) => const MainScreen(),
      ticket: (context) => const TicketScreen(),
      forgotPassword: (context) => const ForgotPasswordScreen(),
      verifikasiOtp: (context) => const VerifikasiOtpScreen(),
      changePassword: (context) => const ChangePasswordScreen(),
    };
  }
}
