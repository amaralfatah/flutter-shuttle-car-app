import 'package:flutter/material.dart';
import 'package:shuttle_car/presentation/widgets/all_ready_account_check.dart';
import 'package:shuttle_car/presentation/widgets/button/button_style.01.dart';
import 'package:shuttle_car/presentation/widgets/textField/input_text_style_01.dart';
import 'package:shuttle_car/presentation/widgets/textField/input_text_style_02.dart';
import 'package:shuttle_car/routes/app_routes.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool isObscure = true;
  TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 40.0),
              const Text('Masuk',
                  style:
                      TextStyle(fontSize: 32.0, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8.0),
              const Text(
                'Please login to continue using our app',
                style: TextStyle(fontSize: 16.0),
              ),
              const SizedBox(height: 130.0),
              const InputTextStyle1(
                hintText: 'Email',
                icons: Icons.email_outlined,
              ),
              const SizedBox(height: 20.0),
              InputTextStyle2(
                hintText: 'Password',
                validator: (value) =>
                    value == null || value.isEmpty ? 'Masukkan Password' : null,
                iconButton: IconButton(
                  onPressed: () => setState(() => isObscure = !isObscure),
                  icon:
                      Icon(isObscure ? Icons.visibility : Icons.visibility_off),
                ),
                isObsecure: isObscure,
                passwordController: passwordController,
                icons: Icons.lock_outline,
              ),
              const SizedBox(height: 10.0),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {
                    Navigator.pushReplacementNamed(
                        context, AppRoutes.forgotPassword);
                  },
                  child: const Text('Lupa password?',
                      style: TextStyle(color: Colors.blue)),
                ),
              ),
              ButtonStyle01(
                onPress: () {
                  Navigator.pushReplacementNamed(context, AppRoutes.main);
                },
                text: 'login',
              ),
              AllReadyAccountChek(press: () {
                Navigator.pushReplacementNamed(context, AppRoutes.register);
              })
            ],
          ),
        ),
      ),
    );
  }
}
