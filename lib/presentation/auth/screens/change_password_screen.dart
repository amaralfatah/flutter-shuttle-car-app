import 'package:flutter/material.dart';
import 'package:shuttle_car/core/components/primary_button.dart';
import '../../../core/components/custom_text_field.dart';
import '../../../routes/app_routes.dart';

class ChangePasswordScreen extends StatefulWidget {
  const ChangePasswordScreen({super.key});

  @override
  State<ChangePasswordScreen> createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends State<ChangePasswordScreen> {
  // Controllers for each password field
  TextEditingController oldPasswordController = TextEditingController();
  TextEditingController newPasswordController = TextEditingController();
  TextEditingController confirmNewPasswordController = TextEditingController();

  @override
  void dispose() {
    // Dispose of the controllers when the screen is no longer in use
    oldPasswordController.dispose();
    newPasswordController.dispose();
    confirmNewPasswordController.dispose();
    super.dispose();
  }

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

              // CustomTextField for old password with controller
              CustomTextField(
                controller:
                    oldPasswordController, // Controller for old password
                hintText: 'Kata Sandi Lama',
                icon: Icons.lock_outline,
                isPassword: true,
              ),

              // CustomTextField for new password with controller
              CustomTextField(
                controller:
                    newPasswordController, // Controller for new password
                hintText: 'Kata Sandi Baru',
                icon: Icons.lock_outline,
                isPassword: true,
              ),

              // CustomTextField for confirm new password with controller
              CustomTextField(
                controller:
                    confirmNewPasswordController, // Controller for confirm password
                hintText: 'Konfirmasi Kata Sandi Baru',
                icon: Icons.lock_outline,
                isPassword: true,
              ),

              const SizedBox(height: 20.0),

              PrimaryButton(
                text: 'Ubah Password',
                onPress: () {
                  // Access the values of each field
                  String oldPassword = oldPasswordController.text;
                  String newPassword = newPasswordController.text;
                  String confirmNewPassword = confirmNewPasswordController.text;

                  // Perform validation or password change logic here
                  // Example: validate and submit the password change request

                  // For now, navigate back to the login screen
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
