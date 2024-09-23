import 'package:flutter/material.dart';
import 'package:shuttle_car/core/components/primary_button.dart';

import '../../../core/components/custom_text_field.dart';
import '../../../routes/app_routes.dart';

class ChangePasswordScreen extends StatelessWidget {
  const ChangePasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Ubah Kata Sandi',
                style: TextStyle(
                  fontSize: 28.0,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 2.0),
              const Text(
                'Silakan mengisi kata sandi lama dan kata sandi baru',
                style: TextStyle(fontSize: 14.0),
              ),
              const SizedBox(height: 20.0),
              const CustomTextField(
                hintText: 'Kata Sandi Lama',
                icon: Icons.lock_outline,
                isPassword: true,
              ),
              const CustomTextField(
                hintText: 'Kata Sandi Baru',
                icon: Icons.lock_outline,
                isPassword: true,
              ),
              const CustomTextField(
                hintText: 'Konfirmasi Kata Sandi Baru',
                icon: Icons.lock_outline,
                isPassword: true,
              ),
              const SizedBox(height: 20.0),
              PrimaryButton(
                text: 'Ubah Password',
                onPress: () {
                  Navigator.pushReplacementNamed(
                    context,
                    AppRoutes.login,
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
