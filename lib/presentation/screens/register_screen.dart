import 'package:flutter/material.dart';
import 'package:shuttle_car/presentation/widgets/all_ready_account_check.dart';
import 'package:shuttle_car/presentation/widgets/button/primary_button.dart';
import 'package:shuttle_car/routes/app_routes.dart';

import '../widgets/textField/custom_text_field.dart';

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
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Daftar',
                    style: TextStyle(
                      fontSize: 32.0,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 2.0),
                  const Text(
                    'Silakan daftar untuk melanjutkan menggunakan aplikasi kami',
                    style: TextStyle(fontSize: 14.0),
                  ),
                  const SizedBox(height: 70.0),
                  const CustomTextField(
                    hintText: 'Nama',
                    icon: Icons.person_2_outlined,
                  ),
                  const CustomTextField(
                    hintText: 'Email',
                    icon: Icons.email_outlined,
                  ),
                  const CustomTextField(
                    hintText: 'Kata Sandi',
                    icon: Icons.lock,
                    isPassword: true,
                  ),
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () {
                        Navigator.pushReplacementNamed(
                            context, AppRoutes.forgotPassword);
                      },
                      child: const Text('Lupa Kata Sandi?',
                          style: TextStyle(color: Colors.blue)),
                    ),
                  ),
                  PrimaryButton(
                    onPress: () {},
                    text: 'Daftar',
                  ),
                  const SizedBox(height: 20),
                  AccountCheck(
                    isLogin: false,
                    onPress: () {
                      Navigator.pushReplacementNamed(context, AppRoutes.login);
                    },
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
