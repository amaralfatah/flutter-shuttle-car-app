import 'package:flutter/material.dart';
import 'package:shuttle_car/core/config/colors.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile Screen'),
        backgroundColor: Colors.blue,
      ),
      body: Container(
        color: AppColors.white,
        child: const Center(
          child: Text('Profile Screen'),
        ),
      ),
    );
  }
}
