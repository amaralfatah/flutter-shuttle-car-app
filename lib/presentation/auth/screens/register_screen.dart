import 'package:flutter/material.dart';
import 'package:shuttle_car/presentation/auth/widgets/all_ready_account_check.dart';
import 'package:shuttle_car/core/components/primary_button.dart';
import 'package:shuttle_car/routes/app_routes.dart';
import '../../../core/constants/colors.dart';
import '../../../core/components/custom_text_field.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  bool isObscure = true;
  TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        Navigator.pushReplacementNamed(context, AppRoutes.login);
        return false;
      },
      child: Scaffold(
        body: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding:
                  const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 40.0),
                  const Text(
                    'Daftar',
                    style: TextStyle(
                      fontSize: 34.0,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primary,
                    ),
                  ),
                  const SizedBox(height: 8.0),
                  Text(
                    'Silakan daftar untuk melanjutkan menggunakan aplikasi kami',
                    style: TextStyle(
                      fontSize: 16.0,
                      color: Colors.grey[600],
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 50.0),
                  const CustomTextField(
                    hintText: 'Nama',
                    icon: Icons.person_outline,
                  ),
                  const SizedBox(height: 20.0),
                  const CustomTextField(
                    hintText: 'Email',
                    icon: Icons.email_outlined,
                  ),
                  const SizedBox(height: 20.0),
                  CustomTextField(
                    hintText: 'Kata Sandi',
                    icon: Icons.lock_outline,
                    isPassword: true,
                  ),
                  const SizedBox(height: 10.0),
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () {
                        Navigator.pushReplacementNamed(
                            context, AppRoutes.forgotPassword);
                      },
                      child: const Text(
                        'Lupa Kata Sandi?',
                        style: TextStyle(
                          color: AppColors.primary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 30.0),
                  PrimaryButton(
                    onPress: () {
                      // Implement registration logic here
                    },
                    text: 'Daftar',
                  ),
                  const SizedBox(height: 25.0),
                  Align(
                    alignment: Alignment.center,
                    child: AccountCheck(
                      isLogin: false,
                      onPress: () {
                        Navigator.pushReplacementNamed(
                            context, AppRoutes.login);
                      },
                    ),
                  ),
                  const SizedBox(height: 20.0),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
