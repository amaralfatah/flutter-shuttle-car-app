import 'package:flutter/material.dart';
import 'package:shuttle_car/core/constants/colors.dart';
import 'dart:async';
import 'package:shuttle_car/data/datastores/onboarding_local_datastore.dart'; // Import untuk menyimpan status onboarding
import 'package:shuttle_car/presentation/auth/screens/login_screen.dart';
import 'package:shuttle_car/presentation/driver/map/screens/map_driver_screen.dart';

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

  void navigate() async {
    // Simpan bahwa splash screen sudah ditampilkan
    await OnboardingLocalDatastore().setOnboardingSeen();

    // Tunggu selama 2 detik sebelum berpindah ke layar berikutnya
    Timer(const Duration(seconds: 3), () {
      if (mounted) {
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
      backgroundColor: AppColors.primary,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'ShuttleCar',
              style: TextStyle(
                  fontSize: 36,
                  fontWeight: FontWeight.bold,
                  color: Colors.white),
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
