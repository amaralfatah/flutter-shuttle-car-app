import 'package:flutter/material.dart';
import 'package:shuttle_car/core/config/colors.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('History Screen'),
        backgroundColor: Colors.green,
      ),
      body: Container(
        color: AppColors.white,
        child: const Center(
          child: Text('History Screen'),
        ),
      ),
    );
  }
}
