import 'package:flutter/material.dart';
import 'package:shuttle_car/core/components/primary_button.dart';
import 'package:shuttle_car/presentation/auth/widgets/showMessageAlertDialog.dart';
import '../../../core/components/custom_text_field.dart';

class ChangePasswordScreen extends StatefulWidget {
  const ChangePasswordScreen({super.key});

  @override
  State<ChangePasswordScreen> createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends State<ChangePasswordScreen> {
  TextEditingController oldPasswordController = TextEditingController();
  TextEditingController newPasswordController = TextEditingController();
  TextEditingController confirmNewPasswordController = TextEditingController();

  @override
  void dispose() {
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
                'Ubah Kata Password Baru',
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
              CustomTextField(
                controller: oldPasswordController,
                hintText: 'Kata Sandi Lama',
                icon: Icons.lock_outline,
                isPassword: true,
              ),
              // CustomTextField(
              //   controller: newPasswordController,
              //   hintText: 'Kata Sandi Baru',
              //   icon: Icons.lock_outline,
              //   isPassword: true,
              // ),
              CustomTextField(
                controller: confirmNewPasswordController,
                hintText: 'Konfirmasi Kata Sandi Baru',
                icon: Icons.lock_outline,
                isPassword: true,
              ),
              const SizedBox(height: 20.0),
              PrimaryButton(
                text: 'Ubah Password',
                onPress: () {
                  showAlertDialogMessage(context, 'Password Berhasil Diubah!');
                  // Navigator.pushReplacementNamed(
                  //   context,
                  //   AppRoutes.login,
                  // );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
