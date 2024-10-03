import 'dart:async';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shuttle_car/routes/app_routes.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  String? token = '';
  @override
  void initState() {
    super.initState();
    chekToken();
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: Text('Splash Screen')),
    );
  }

  Future<void> chekToken() async {
    final prefs = await SharedPreferences.getInstance();
    var prefToken = prefs.getString('Token');
    token = prefToken;
    if (token == null) {
      Timer(
        const Duration(seconds: 2),
        () => Timer(
          const Duration(seconds: 2),
          () {
            Navigator.pushReplacementNamed(context, AppRoutes.login);
          },
        ),
      );
    } else {
      Timer(
          const Duration(seconds: 2),
          () => Timer(
                const Duration(seconds: 2),
                () {
                  Navigator.pushReplacementNamed(context, AppRoutes.login);
                },
              ));
    }
  }
}
