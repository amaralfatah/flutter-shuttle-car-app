import 'package:flutter/material.dart';
import 'dart:async';
import 'package:shuttle_car/presentation/auth/screens/login_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    navigate();
  }

  void navigate() {
    Timer(const Duration(seconds: 2), () {
      if (mounted) {
        // Memeriksa apakah widget masih terpasang
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const LoginScreen()),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Shuttle Car',
              style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue),
            ),
            // Jika ingin menambahkan gambar logo, aktifkan kode berikut
            // Image.asset(
            //   'assets/images/logo.jpeg',
            //   width: 200,
            //   height: 200,
            // ),
          ],
        ),
      ),
    );
  }
}
