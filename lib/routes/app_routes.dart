import 'package:flutter/material.dart';
import 'package:shuttle_car/presentation/auth/screens/change_password_screen.dart';
import 'package:shuttle_car/presentation/auth/screens/forgot_password_screen.dart';
import 'package:shuttle_car/presentation/auth/screens/login_screen.dart';
import 'package:shuttle_car/presentation/driver/home/screens/home_screen.dart';
import 'package:shuttle_car/presentation/driver/home/screens/main_screen.dart';
import 'package:shuttle_car/presentation/auth/screens/register_screen.dart';
import 'package:shuttle_car/presentation/driver/map/screens/map_driver_screen.dart';
import 'package:shuttle_car/presentation/onboarding/screens/splash_screen.dart';
import 'package:shuttle_car/presentation/driver/home/screens/ticket_screen.dart';
import 'package:shuttle_car/presentation/auth/screens/verifikasi_otp_screen.dart';

class AppRoutes {
  static const splash = '/splash';
  static const login = '/login';
  static const register = '/register';
  static const main = '/main';
  static const ticket = '/ticket';
  static const forgotPassword = '/forgotPassword';
  static const verifikasiOtp = '/verifikasiOtp';
  static const changePassword = '/changePassword';
  static const map = '/mapScreenDriver';
  static const home = '/home';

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
      map: (context) => const MapScreenDrivers(
            uuidTrips: '',
          ),
      home: (context) => const HomeScreen(),
    };
  }
}
