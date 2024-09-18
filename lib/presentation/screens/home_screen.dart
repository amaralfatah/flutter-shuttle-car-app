import 'package:flutter/material.dart';
import 'package:shuttle_car/core/config/colors.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home Screen'),
        backgroundColor: Colors.red,
      ),
      body: Container(
        color: AppColors.white,
        child: const Center(
          child: Text('Home Screen'),
        ),
      ),
    );
  }
}
