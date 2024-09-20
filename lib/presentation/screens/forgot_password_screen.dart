import 'package:flutter/material.dart';
import 'package:shuttle_car/presentation/widgets/button/button_style.01.dart';
import 'package:shuttle_car/presentation/widgets/textField/input_text_style_01.dart';
import 'package:shuttle_car/routes/app_routes.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(
              height: 50,
            ),
            Container(
              margin: const EdgeInsets.only(left: 15),
              child: const Text(
                'Lupa Password',
                style: TextStyle(
                  fontSize: 30.0,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Container(
              margin: const EdgeInsets.only(
                top: 15,
                left: 15,
                right: 15,
              ),
              child: const InputTextStyle1(
                hintText: 'Email',
                icons: Icons.email_outlined,
              ),
            ),
            Container(
              margin: const EdgeInsets.only(left: 50, right: 50),
              child: ButtonStyle01(
                onPress: () {
                  Navigator.pushReplacementNamed(
                      context, AppRoutes.verifikasiOtp);
                },
                text: 'verifikasi email',
              ),
            )
          ],
        ),
      ),
    );
  }
}
